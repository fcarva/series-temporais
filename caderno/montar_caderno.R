# Monta o caderno de estudo em PDF a partir das notas Markdown do repositório.
#   Volume 1 — revisão, convenções e teoria (módulos 01–03, mais a teoria de 04 e 05)
#   Volume 2 — a lista de exercícios resolvida (Q1–Q16)
#   Volume 3 — o trabalho em dupla do INPC (roteiro e relatório)
#   Volume 4 — Lista 01: guia de estudo, referências do INPC, README e laboratório
#   Guia     — só o guia de estudo da Lista 01, num PDF à parte
#   Volume 5 — prova de 05/11: guia, banco de variações, três simulados e gabaritos
#   Simulados — só os enunciados dos três simulados, para resolver no papel
#   Volume 6 — lista comentada: Q1–Q16 passo a passo na notação dos slides, com o caderno
#   À mão    — Q2 e Q6 demonstradas linha a linha, no formato de caderno, para treinar no papel
#   À mão    — os seis blocos da lista (Q1–Q16) linha a linha, com a folha da Q2/Q6 em apêndice
#   P1 completa — o volume único para imprimir: tudo por bloco (caderno/volume_completo.tsv)
#   Volume 7 — apostila da P1: um capítulo por bloco da lista, com teoria, demonstrações, exemplo,
#              cadeia socrática, diálogo e imagens
#
# Caminho: nota .md -> preparo em R (tira o frontmatter, resolve caminhos de figura,
# troca emoji por símbolo) -> pandoc (commonmark_x + filtros.lua) -> .tex -> LuaLaTeX.
# Requer pandoc e LuaLaTeX (TeX Live ou MiKTeX).
#
# Rodar: Rscript caderno/montar_caderno.R  (Windows: scripts\r.ps1 caderno\montar_caderno.R)
#        argumentos opcionais: teoria, lista, trabalho, lista01, guia, prova, simulados, comentada, amao, amao_blocos, apostila, completo, correcao, basico, naoerrar, simulado02, plano, quadro, auditoria; sem argumento, tudo
# Saída: caderno/pdf/ (fora do git, exceto o volume 4, o guia, o volume 5 e os simulados,
#        que vão ao cofre do Obsidian)

# --- bootstrap: localizar a raiz do repo e carregar helpers ---
.d <- getwd(); while (!file.exists(file.path(.d, ".repo-root")) && dirname(.d) != .d) .d <- dirname(.d)
source(file.path(.d, "R", "raiz.R"))

RAIZ <- normalizePath(raiz(), winslash = "/")
CAD <- file.path(RAIZ, "caderno")
BUILD <- file.path(CAD, "_build")
SAIDA <- file.path(CAD, "pdf")
dir.create(BUILD, showWarnings = FALSE)
dir.create(SAIDA, showWarnings = FALSE)

## ---- ferramentas ----------------------------------------------------------------
primeiro_existente <- function(x) {
  x <- x[nzchar(x)]
  x <- x[file.exists(x)]
  if (length(x)) gsub("\\\\", "/", x[1]) else ""   # sem resolver links: lualatex -> luahbtex perderia o formato
}
PANDOC <- primeiro_existente(c(
  Sys.which("pandoc"),
  file.path(Sys.getenv("RSTUDIO_PANDOC"), "pandoc.exe"),
  "C:/Program Files/RStudio/resources/app/bin/quarto/bin/tools/pandoc.exe",
  "C:/Program Files/Quarto/bin/tools/pandoc.exe",
  file.path(Sys.getenv("LOCALAPPDATA"), "Pandoc", "pandoc.exe"),
  "C:/Program Files/Pandoc/pandoc.exe"
))
LUALATEX <- primeiro_existente(c(
  Sys.which("lualatex"),
  file.path(Sys.getenv("LOCALAPPDATA"), "Programs", "MiKTeX", "miktex", "bin", "x64", "lualatex.exe"),
  "C:/Program Files/MiKTeX/miktex/bin/x64/lualatex.exe"
))
if (!nzchar(PANDOC)) stop("pandoc não encontrado (instale o pandoc ou o RStudio)")
if (!nzchar(LUALATEX)) stop("lualatex não encontrado (instale o MiKTeX ou o TeX Live)")
# a extensão "alerts" só existe a partir do pandoc 3.2; desligá-la deixa o filtro tratar os callouts
EXT <- suppressWarnings(system2(PANDOC, "--list-extensions=commonmark_x", stdout = TRUE))
FORMATO_ENTRADA <- paste0("commonmark_x+implicit_figures+wikilinks_title_after_pipe-subscript",
                          if (any(grepl("alerts", EXT))) "-alerts" else "")

commit <- tryCatch(system2("git", c("-C", shQuote(RAIZ), "rev-parse", "--short", "HEAD"), stdout = TRUE),
                   error = function(e) "?")
hoje <- format(Sys.Date(), "%d/%m/%Y")

## ---- preparo de cada nota --------------------------------------------------------
latex_inline <- function(x) paste0("`", x, "`{=latex}")
SIMBOLOS <- c(
  "\U0001F534" = latex_inline("\\textcolor{fxvermelho}{●}"),
  "\U0001F7E1" = latex_inline("\\textcolor{fxamarelo}{●}"),
  "\u26AA"     = latex_inline("\\textcolor{fxeixo}{○}"),
  "\u2705"     = latex_inline("\\textcolor{fxverde}{✔}"),
  "\u2714"     = latex_inline("\\textcolor{fxverde}{✔}"),
  "\u2713"     = latex_inline("\\textcolor{fxverde}{✓}"),
  "\u274C"     = latex_inline("\\textcolor{fxvermelho}{✘}"),
  "\u2717"     = latex_inline("\\textcolor{fxvermelho}{✘}"),
  "\u26A0"     = latex_inline("\\textcolor{fxlaranja}{⚠}"),
  "\u23F3"     = latex_inline("\\textcolor{fxeixo}{◷}"),
  "\u2796"     = "–",
  "\U0001F3AF" = "", "\U0001F4DA" = "", "\U0001F5FA" = "", "\U0001F4E6" = "", "\U0001F52D" = "",
  "\uFE0F"     = ""
)

# "arquivo.md::Trecho do título": só a seção cujo cabeçalho contém o trecho, até o próximo
# cabeçalho de nível igual ou maior; o cabeçalho escolhido vira o título de nível 1
recortar_secao <- function(l, trecho, rel) {
  fora <- !cumsum(grepl("^\\s*(```|~~~)", l)) %% 2 | grepl("^\\s*(```|~~~)", l)
  cab <- which(grepl("^#{1,6} ", l) & fora)
  achou <- cab[vapply(cab, function(i) grepl(trecho, l[i], fixed = TRUE), logical(1))]
  if (!length(achou)) stop("seção não encontrada: ", rel, " :: ", trecho)
  ini <- achou[1]; nivel <- nchar(sub("^(#+) .*", "\\1", l[ini]))
  depois <- cab[cab > ini & nchar(sub("^(#+) .*", "\\1", l[cab])) <= nivel]
  fim <- if (length(depois)) depois[1] - 1 else length(l)
  sec <- l[ini:fim]
  sub_cab <- grepl("^#{1,6} ", sec) & fora[ini:fim]
  sec[sub_cab] <- sub(paste0("^#{", nivel - 1, "}"), "", sec[sub_cab])
  sec
}

preparar_nota <- function(rel) {
  partes_rel <- strsplit(rel, "::", fixed = TRUE)[[1]]
  caminho <- file.path(RAIZ, partes_rel[1])
  if (!file.exists(caminho)) stop("nota não encontrada: ", rel)
  l <- readLines(caminho, encoding = "UTF-8", warn = FALSE)
  titulo <- NA_character_
  if (length(l) && l[1] == "---") {
    fim <- which(l == "---")[2]
    fm <- l[2:(fim - 1)]
    t <- grep("^title:", fm, value = TRUE)
    if (length(t)) titulo <- gsub('^title:\\s*"?|"\\s*$', "", t[1])
    l <- l[-(1:fim)]
  }
  if (length(partes_rel) > 1) { l <- recortar_secao(l, partes_rel[2], rel); titulo <- NA_character_ }
  dir_nota <- dirname(caminho)
  em_codigo <- FALSE
  for (i in seq_along(l)) {
    if (grepl("^\\s*(```|~~~)", l[i])) { em_codigo <- !em_codigo; next }
    if (em_codigo) next
    # figuras: caminho relativo à nota -> absoluto
    m <- gregexpr("!\\[[^]]*\\]\\(([^)[:space:]]+)\\)", l[i], perl = TRUE)
    if (m[[1]][1] > 0) {
      achados <- regmatches(l[i], m)[[1]]
      for (a in achados) {
        alvo <- sub("^!\\[[^]]*\\]\\(([^)]+)\\)$", "\\1", a)
        if (!grepl("^https?://", alvo)) {
          abs <- normalizePath(file.path(dir_nota, alvo), winslash = "/", mustWork = FALSE)
          l[i] <- sub(a, sub(alvo, abs, a, fixed = TRUE), l[i], fixed = TRUE)
        }
      }
    }
    # emoji -> símbolo desenhável (em título, só some: LaTeX cru não entra em \section)
    # troca caractere a caractere, numa só passada, para não retrocar o que já foi inserido
    titulo_linha <- grepl("^#{1,6} ", l[i])
    ch <- strsplit(l[i], "")[[1]]
    alvo <- ch %in% names(SIMBOLOS)
    if (any(alvo)) {
      ch[alvo] <- if (titulo_linha) "" else unname(SIMBOLOS[ch[alvo]])
      l[i] <- paste0(ch, collapse = "")
      if (titulo_linha) l[i] <- sub("^(#{1,6}) +", "\\1 ", l[i])
    }
  }
  # um capítulo por nota: se a nota tem vários títulos de nível 1 (notas antigas),
  # rebaixa todos um nível e usa o título do frontmatter como capítulo
  fora_codigo <- !cumsum(grepl("^\\s*(```|~~~)", l)) %% 2 | grepl("^\\s*(```|~~~)", l)
  h1 <- grepl("^# ", l) & fora_codigo
  nome_cap <- if (is.na(titulo)) basename(partes_rel[1]) else titulo
  if (sum(h1) > 1) {
    cab <- grepl("^#{1,5} ", l) & fora_codigo
    l[cab] <- paste0("#", l[cab])
    l <- c(paste("#", nome_cap), "", l)
  } else if (!any(h1)) {
    l <- c(paste("#", nome_cap), "", l)
  }
  c(l, "", "")
}

bloco_latex <- function(...) c("", "```{=latex}", ..., "```", "")

## ---- volumes -----------------------------------------------------------------------
capa <- function(volume, subtitulo, arquivo) {
  tex <- c(
    "\\begin{titlepage}",
    "\\newgeometry{margin=2.6cm}",
    "{\\sffamily\\small\\color{fxteal}Econometria II · PPGEco/UFES · 2026\\par}",
    "\\vspace*{4.2cm}",
    "{\\sffamily\\bfseries\\fontsize{34}{38}\\selectfont Séries temporais\\par}",
    "\\vspace{10pt}",
    sprintf("{\\sffamily\\LARGE\\color{fxeixo}%s\\par}", volume),
    "\\vspace{4pt}",
    sprintf("{\\sffamily\\large\\color{fxeixo}%s\\par}", subtitulo),
    "\\vspace{1.4cm}",
    "{\\color{fxteal}\\rule{3cm}{2pt}}\\par\\vspace{8pt}",
    "{\\large Caderno de estudo · parte 1: ARMA, ARIMA e SARIMA\\par}",
    "\\vspace{3pt}",
    "{\\color{fxeixo}Prof. Guilherme Pereira · Econometria II (PPGEco/UFES)\\par}",
    "\\vfill",
    sprintf("{\\footnotesize\\color{fxeixo}Gerado em %s a partir de \\texttt{github.com/fcarva/series-temporais} (commit \\texttt{%s}). Material autoral: enunciados parafraseados, demonstrações próprias, números conferidos em R contra os scripts do repositório.\\par}", hoje, commit),
    "\\restoregeometry",
    "\\end{titlepage}"
  )
  writeLines(enc2utf8(tex), arquivo, useBytes = TRUE)
}

montar_md <- function(partes, arquivo) {
  linhas <- character()
  for (nome in names(partes)) {
    linhas <- c(linhas, bloco_latex(sprintf("\\part{%s}", nome)))
    for (rel in partes[[nome]]) linhas <- c(linhas, preparar_nota(rel))
  }
  writeLines(enc2utf8(linhas), arquivo, useBytes = TRUE)
}

rodar <- function(prog, args, wd, rotulo) {
  velho <- setwd(wd); on.exit(setwd(velho))
  saida <- suppressWarnings(system2(prog, args, stdout = TRUE, stderr = TRUE))
  st <- attr(saida, "status")
  if (!is.null(st) && st != 0) {
    cat(tail(saida, 40), sep = "\n")
    stop(rotulo, " falhou (status ", st, ")")
  }
  invisible(saida)
}

compilar <- function(nome, md, capa_tex, opcoes_extra = character(), passes = 2, impressao = FALSE) {
  # impressão: frente e verso (margem interna maior), preto e branco, sem conferência numérica
  geometria <- if (impressao) "geometry:top=2.3cm,bottom=2.5cm,inner=2.8cm,outer=2.0cm" else
    "geometry:top=2.3cm,bottom=2.3cm,left=2.3cm,right=2.3cm"
  cor_link <- if (impressao) c("-V", "linkcolor=fxtexto", "-V", "urlcolor=fxtexto") else
    c("-V", "linkcolor=fxteal", "-V", "urlcolor=fxazul")
  extra_header <- if (impressao) c("--include-in-header", shQuote(file.path(CAD, "preambulo_impressao.tex")))
  Sys.setenv(CADERNO_IMPRESSAO = if (impressao) "1" else "0")
  on.exit(Sys.setenv(CADERNO_IMPRESSAO = "0"), add = TRUE)
  tex <- file.path(BUILD, paste0(nome, ".tex"))
  args <- c(shQuote(md), "-f", FORMATO_ENTRADA,
            "-t", "latex", "--standalone", "-o", shQuote(tex),
            "--lua-filter", shQuote(file.path(CAD, "filtros.lua")),
            "--include-in-header", shQuote(file.path(CAD, "preambulo.tex")),
            extra_header,
            "-V", "papersize=a4", "-V", geometria,
            "-V", "lang=pt-BR", "-V", "colorlinks=true", cor_link, "-V", "toccolor=fxtexto",
            "-M", shQuote(paste0("title-meta=Séries temporais — ", nome)),
            opcoes_extra)
  if (!is.null(capa_tex)) args <- c(args, "--include-before-body", shQuote(capa_tex))
  rodar(PANDOC, args, BUILD, "pandoc")
  t0 <- proc.time()[["elapsed"]]
  for (p in seq_len(passes)) {
    rodar(LUALATEX, c("-interaction=nonstopmode", "-halt-on-error", shQuote(basename(tex))), BUILD,
          paste("lualatex (passada", p, ")"))
  }
  pdf <- file.path(BUILD, paste0(nome, ".pdf"))
  destino <- file.path(SAIDA, paste0(nome, ".pdf"))
  file.copy(pdf, destino, overwrite = TRUE)
  log <- readLines(file.path(BUILD, paste0(nome, ".log")), warn = FALSE)
  paginas <- sub(".*\\((\\d+) pages?.*", "\\1", grep("Output written on", log, value = TRUE))
  faltando <- unique(grep("Missing character", log, value = TRUE))
  cat(sprintf("  %s.pdf: %s páginas, %.0fs de LaTeX%s\n", nome, paginas,
              proc.time()[["elapsed"]] - t0,
              if (length(faltando)) sprintf(", %d glifos ausentes", length(faltando)) else ""))
  if (length(faltando)) cat(paste0("    ", head(faltando, 8)), sep = "\n")
  invisible(destino)
}

OPC_LIVRO <- c("--top-level-division=chapter", "--toc", "--toc-depth=1", "--number-sections",
               "-V", "secnumdepth=0", "-V", "documentclass=book",
               "-V", "classoption=oneside", "-V", "classoption=openany", "-V", "fontsize=11pt")
# para imprimir frente e verso: capítulos em página nova (qualquer), blocos (\part) em página ímpar
OPC_IMPRESSAO <- sub("oneside", "twoside", OPC_LIVRO)
# simulados: cada simulado começa em página ímpar, para destacar a folha
OPC_SIMULADOS <- sub("openany", "openright", OPC_IMPRESSAO)

volume_teoria <- function() {
  partes <- list(
    "Revisão rápida" = c("formulario/formulario.md", "CONVENCOES.md"),
    "Teoria" = c("01_processos_estacionariedade/01_teoria.md", "02_arma/02_teoria.md",
                 "03_arima_sarima/03_teoria.md"),
    "Regressão com séries temporais (AU06)" = c("07_regressao_dinamica/07_teoria.md",
                                                "07_regressao_dinamica/07_lista.md")
  )
  md <- file.path(BUILD, "volume1.md"); montar_md(partes, md)
  capa("Volume 1", "Revisão, convenções e teoria", file.path(BUILD, "capa1.tex"))
  compilar("caderno_volume1_teoria", md, file.path(BUILD, "capa1.tex"), OPC_LIVRO, passes = 3)
}

volume_lista <- function() {
  partes <- list(
    "Processos e ARMA" = c("01_processos_estacionariedade/01_lista.md", "02_arma/02_lista.md"),
    "Integração e sazonalidade" = c("03_arima_sarima/03_lista.md"),
    "Estimação, previsão e aplicação" = c("04_estimacao_selecao/04_lista.md", "05_previsao/05_lista.md",
                                          "06_aplicacao_sarima/06_lista.md")
  )
  md <- file.path(BUILD, "volume2.md"); montar_md(partes, md)
  capa("Volume 2", "Lista ARMA, ARIMA e SARIMA resolvida (Q1–Q16)", file.path(BUILD, "capa2.tex"))
  compilar("caderno_volume2_lista", md, file.path(BUILD, "capa2.tex"), OPC_LIVRO, passes = 3)
}

volume_trabalho <- function() {
  partes <- list(
    "Trabalho em dupla: INPC" = c("trabalho_inpc/README.md", "trabalho_inpc/relatorio.md")
  )
  md <- file.path(BUILD, "volume3.md"); montar_md(partes, md)
  capa("Volume 3", "Trabalho em dupla: modelagem Box-Jenkins do INPC", file.path(BUILD, "capa3.tex"))
  compilar("caderno_volume3_trabalho_inpc", md, file.path(BUILD, "capa3.tex"), OPC_LIVRO, passes = 3)
}

volume_lista01 <- function() {
  # O laboratório é um script R; a nota Markdown é gerada por lista01/renderizar_laboratorio.R
  if (!file.exists(file.path(RAIZ, "lista01", "laboratorio_lista01.md")))
    stop("Rode antes: Rscript lista01/renderizar_laboratorio.R")
  partes <- list(
    "Guia de estudo: o que estou fazendo e por quê" = c("lista01/guia_estudo.md", "lista01/referencias_inpc.md"),
    "Lista 01: o que foi feito" = c("lista01/README.md"),
    "Laboratório Box-Jenkins" = c("lista01/laboratorio_lista01.md")
  )
  md <- file.path(BUILD, "volume4.md"); montar_md(partes, md)
  capa("Volume 4", "Lista 01: guia de estudo e laboratório, o INPC passo a passo", file.path(BUILD, "capa4.tex"))
  compilar("caderno_volume4_lista01_laboratorio", md, file.path(BUILD, "capa4.tex"), OPC_LIVRO, passes = 3)
  # o relatório de entrega e o PDF do laboratório também vão para caderno/pdf/
  for (a in c("relatorio_lista01.pdf", "laboratorio_lista01.pdf")) {
    o <- file.path(RAIZ, "lista01", a)
    if (file.exists(o)) file.copy(o, file.path(SAIDA, paste0("lista01_", a)), overwrite = TRUE)
  }
}

# O guia de estudo da Lista 01 sozinho, para ler e imprimir à parte (também está no volume 4)
volume_guia <- function() {
  partes <- list("Guia de estudo: o que estou fazendo e por quê" = c("lista01/guia_estudo.md"))
  md <- file.path(BUILD, "guia_lista01.md"); montar_md(partes, md)
  capa("Lista 01", "Guia de estudo: o INPC passo a passo, o que cada teste faz e por quê",
       file.path(BUILD, "capa_guia.tex"))
  compilar("caderno_lista01_guia_estudo", md, file.path(BUILD, "capa_guia.tex"), OPC_LIVRO, passes = 3)
}

# A prova de 05/11: guia, banco e simulados; os gabaritos e o log ficam no fim do volume
volume_prova <- function() {
  partes <- list(
    "Guia da prova" = c("prova/README.md"),
    "Banco de variações da lista" = c("prova/banco.md"),
    "Simulados" = c("prova/simulado_01.md", "prova/simulado_02.md", "prova/simulado_03.md", "prova/simulado_04.md",
                    "prova/simulado_05.md"),
    "Gabaritos e log de erros" = c("prova/simulado_01_gabarito.md", "prova/simulado_02_gabarito.md",
                                   "prova/simulado_03_gabarito.md", "prova/simulado_04_gabarito.md",
                                   "prova/simulado_05_gabarito.md",
                                   "prova/log_erros.md"),
    "Formulário" = c("formulario/formulario.md")
  )
  md <- file.path(BUILD, "volume5.md"); montar_md(partes, md)
  capa("Volume 5", "Prova de 05/11: guia, banco de variações, simulados e gabaritos", file.path(BUILD, "capa5.tex"))
  compilar("caderno_volume5_prova", md, file.path(BUILD, "capa5.tex"), OPC_IMPRESSAO, passes = 3, impressao = TRUE)
}

# Só os enunciados, para imprimir e resolver sem ver o gabarito
volume_simulados <- function() {
  partes <- list("Simulados" = c("prova/simulado_01.md", "prova/simulado_02.md", "prova/simulado_03.md",
                                 "prova/simulado_04.md", "prova/simulado_05.md"))
  md <- file.path(BUILD, "simulados.md"); montar_md(partes, md)
  capa("Simulados", "Cinco provas no formato da lista (sem gabarito)", file.path(BUILD, "capa_sim.tex"))
  compilar("caderno_prova_simulados", md, file.path(BUILD, "capa_sim.tex"), OPC_SIMULADOS, passes = 3, impressao = TRUE)
}

# A lista comentada: todas as questões, passo a passo, na notação dos slides
volume_comentada <- function() {
  q <- sprintf("lista_comentada/q%02d.md", 1:16)
  partes <- list(
    "Como usar, notação e caixa de ferramentas" = c("lista_comentada/README.md"),
    "Bloco 1 — Processos e momentos" = q[1:4],
    "Bloco 2 — AR, MA e ARMA" = q[5:8],
    "Bloco 3 — Integrados, ARIMA e SARIMA" = q[9:12],
    "Blocos 4 a 6 — Estimação, previsão e aplicação" = q[13:16]
  )
  md <- file.path(BUILD, "volume6.md"); montar_md(partes, md)
  capa("Volume 6", "Lista comentada: Q1–Q16 passo a passo na notação dos slides", file.path(BUILD, "capa6.tex"))
  compilar("caderno_volume6_lista_comentada", md, file.path(BUILD, "capa6.tex"), OPC_IMPRESSAO, passes = 3, impressao = TRUE)
}

# Q2 e Q6 linha a linha, para refazer à mão
volume_amao <- function() {
  partes <- list("Q2 e Q6 linha a linha" = c("lista_comentada/a_mao_q02_q06.md"))
  md <- file.path(BUILD, "amao.md"); montar_md(partes, md)
  capa("À mão", "Q2 e Q6 demonstradas linha a linha, na notação dos slides e do caderno", file.path(BUILD, "capa_amao.tex"))
  compilar("caderno_a_mao_q02_q06", md, file.path(BUILD, "capa_amao.tex"), OPC_IMPRESSAO, passes = 3, impressao = TRUE)
}

# A apostila da P1: um capítulo por bloco da lista teórica
volume_apostila <- function() {
  partes <- list(
    "Como usar a apostila" = c("apostila/README.md"),
    "Bloco 1 — Processos e momentos" = c("apostila/cap1_processos_momentos.md"),
    "Bloco 2 — AR, MA e ARMA" = c("apostila/cap2_ar_ma_arma.md"),
    "Bloco 3 — Integrados, ARIMA e SARIMA" = c("apostila/cap3_integrados_sarima.md"),
    "Bloco 4 — Estimação e seleção" = c("apostila/cap4_estimacao_selecao.md"),
    "Bloco 5 — Previsão" = c("apostila/cap5_previsao.md"),
    "Bloco 6 — Aplicação" = c("apostila/cap6_aplicacao.md")
  )
  md <- file.path(BUILD, "volume7.md"); montar_md(partes, md)
  capa("Volume 7", "Apostila da P1: teoria, demonstrações, exemplos, perguntas e imagens, bloco a bloco da lista",
       file.path(BUILD, "capa7.tex"))
  compilar("caderno_volume7_apostila", md, file.path(BUILD, "capa7.tex"), OPC_IMPRESSAO, passes = 3, impressao = TRUE)
}

# As folhas de caderno dos seis blocos (Q1–Q16); a Q2 e a Q6 completas vêm no apêndice
volume_amao_blocos <- function() {
  partes <- list("Bloco 1 à mão: Q1 a Q4" = c("apostila/a_mao_cap1.md"),
                 "Bloco 2 à mão: Q5 a Q8" = c("apostila/a_mao_cap2.md"),
                 "Bloco 3 à mão: Q9 a Q12" = c("apostila/a_mao_cap3.md"),
                 "Bloco 4 à mão: Q13 e Q14" = c("apostila/a_mao_cap4.md"),
                 "Bloco 5 à mão: Q15" = c("apostila/a_mao_cap5.md"),
                 "Bloco 6 à mão: Q16" = c("apostila/a_mao_cap6.md"),
                 "Apêndice: Q2 e Q6 completas" = c("lista_comentada/a_mao_q02_q06.md"))
  md <- file.path(BUILD, "amao_blocos.md"); montar_md(partes, md)
  capa("À mão", "Os seis blocos da lista (Q1–Q16) linha a linha, na notação dos slides e do caderno",
       file.path(BUILD, "capa_amao_blocos.tex"))
  compilar("caderno_a_mao_blocos", md, file.path(BUILD, "capa_amao_blocos.tex"), OPC_IMPRESSAO, passes = 3, impressao = TRUE)
}

# O volume único da P1: tudo por bloco da lista, na ordem de caderno/volume_completo.tsv
# (fonte de verdade, lida também por autoestudo/avaliar_volume.R). Fora: INPC, Lista 01 e AU06.
BLOCOS_Q <- list(`1` = 1:4, `2` = 5:8, `3` = 9:12, `4` = 13:14, `5` = 15, `6` = 16)
# questão da lista -> questão-tipo do guia "não posso errar"
GUIA_Q <- c(`1` = 1, `3` = 2, `5` = 3, `6` = 4, `7` = 5, `9` = 6, `13` = 7, `14` = 7, `15` = 8, `16` = 9)
volume_completo <- function() {
  man <- utils::read.delim(file.path(CAD, "volume_completo.tsv"), quote = "", stringsAsFactors = FALSE,
                           encoding = "UTF-8", na.strings = character())
  if (anyDuplicated(man$fonte)) stop("fonte repetida no manifesto: ", man$fonte[duplicated(man$fonte)][1])
  if (any(grepl("^(trabalho_inpc|lista01)/", man$fonte))) stop("o volume não leva o INPC")
  # mapa das questões: página de cada camada, por \pageref nos rótulos do manifesto
  pr <- function(r) if (r %in% man$rotulo) sprintf("\\pageref{vc:%s}", r) else "--"
  linhas_mapa <- vapply(1:16, function(q) {
    b <- names(BLOCOS_Q)[vapply(BLOCOS_Q, function(v) q %in% v, logical(1))]
    folha <- if (q %in% c(2, 6)) sprintf("%s, %s", pr(paste0("am", b)), pr(paste0("amq", q))) else pr(paste0("am", b))
    guia <- if (as.character(q) %in% names(GUIA_Q) && "naoerrar" %in% man$rotulo) sprintf("\\pageref{vc:ng%d}", GUIA_Q[[as.character(q)]]) else "--"
    sprintf("Q%d & %s & %s & %s & %s & %s \\\\", q, guia, pr(paste0("ap", b)), folha, pr(sprintf("lc%02d", q)), pr(paste0("bb", b)))
  }, character(1))
  mapa <- c("# Mapa das questões", "",
            "Cada questão da lista aparece em quatro camadas, nesta ordem dentro do bloco: o capítulo da apostila (teoria, imagens, perguntas), a folha à mão (a demonstração linha a linha), a nota comentada (slide, livro e caderno) e as variações do banco. A tabela dá a página de cada uma. A coluna Guia aponta a questão-tipo do guia \"não posso errar\". Logo depois deste mapa vêm a folha do que cai, com o quadro do professor de 04/11, e o guia: é por eles que se começa.",
            "", "```{=latex}", "\\begin{center}\\small", "\\begin{tabular}{lccccc}", "\\toprule",
            "Questão & Guia & Apostila & Folha à mão & Comentada & Banco \\\\", "\\midrule", linhas_mapa,
            "\\bottomrule", "\\end{tabular}", "\\end{center}", "```", "")
  linhas <- c(bloco_latex("\\part{Mapa}"), mapa)
  for (parte in unique(man$parte)) {
    linhas <- c(linhas, bloco_latex(sprintf("\\part{%s}", parte)))
    for (i in which(man$parte == parte)) {
      nota <- preparar_nota(man$fonte[i])
      if (identical(man$impar[i], "sim")) linhas <- c(linhas, bloco_latex("\\cleardoublepage"))
      h <- which(grepl("^# ", nota))[1]
      nota <- append(nota, bloco_latex(sprintf("\\label{vc:%s}", man$rotulo[i])), after = h)
      if (identical(man$fonte[i], "prova/nao_posso_errar.md")) {
        # um rótulo por questão-tipo, para a coluna Guia do mapa
        for (k in rev(grep("^## [1-9] · ", nota))) {
          n <- sub("^## ([1-9]) · .*", "\\1", nota[k])
          nota <- append(nota, bloco_latex(sprintf("\\label{vc:ng%s}", n)), after = k)
        }
      }
      linhas <- c(linhas, nota)
    }
  }
  md <- file.path(BUILD, "completo.md")
  writeLines(enc2utf8(linhas), md, useBytes = TRUE)
  capa("P1 completa", "Teoria, folhas à mão, lista comentada, banco, simulados e formulário, bloco a bloco da lista",
       file.path(BUILD, "capa_completo.tex"))
  compilar("caderno_p1_completo", md, file.path(BUILD, "capa_completo.tex"), OPC_IMPRESSAO, passes = 3, impressao = TRUE)
}

# A correção do Simulado 01 (curta, para imprimir)
volume_correcao <- function() {
  partes <- list("Correção do Simulado 01" = c("prova/correcao_simulado_01.md"))
  md <- file.path(BUILD, "correcao.md"); montar_md(partes, md)
  capa("Simulado 01", "A correção da tentativa de 01/11: onde os pontos foram e o roteiro do ARMA", file.path(BUILD, "capa_correcao.tex"))
  compilar("caderno_correcao_s1", md, file.path(BUILD, "capa_correcao.tex"), OPC_IMPRESSAO, passes = 2, impressao = TRUE)
}

# O básico da P1: a folha de duas páginas para levar consolidada
volume_basico <- function() {
  # folha curta: sem sumário nem página de parte, só a capa e as duas páginas do texto
  md <- file.path(BUILD, "basico.md")
  writeLines(enc2utf8(preparar_nota("prova/basico.md")), md, useBytes = TRUE)
  capa("O básico da P1", "Definições, contas de uma linha e as três derivações-molde", file.path(BUILD, "capa_basico.tex"))
  compilar("caderno_basico_p1", md, file.path(BUILD, "capa_basico.tex"),
           OPC_IMPRESSAO[!OPC_IMPRESSAO %in% c("--toc", "--toc-depth=1")], passes = 2, impressao = TRUE)
}

# Não posso errar: as nove questões-tipo, linha a linha, com o sentido de cada passo
volume_naoerrar <- function() {
  md <- file.path(BUILD, "naoerrar.md")
  writeLines(enc2utf8(preparar_nota("prova/nao_posso_errar.md")), md, useBytes = TRUE)
  capa("Não posso errar", "As nove questões básicas da P1, linha a linha, com o sentido de cada passo",
       file.path(BUILD, "capa_naoerrar.tex"))
  compilar("caderno_nao_posso_errar", md, file.path(BUILD, "capa_naoerrar.tex"),
           OPC_IMPRESSAO[!OPC_IMPRESSAO %in% c("--toc", "--toc-depth=1")], passes = 2, impressao = TRUE)
}

# Simulado avulso: o enunciado e o gabarito em PDFs separados, para não ver a resposta
volume_simulado_avulso <- function(n, subtitulo, sub_gab = "Rubrica por passo e o caminho de volta ao material") {
  sem_toc <- function(o) o[!o %in% c("--toc", "--toc-depth=1")]
  nn <- sprintf("%02d", n); titulo <- paste("Simulado", nn)
  md <- file.path(BUILD, paste0("simulado", nn, ".md"))
  montar_md(setNames(list(sprintf("prova/simulado_%s.md", nn)), titulo), md)
  capa(titulo, subtitulo, file.path(BUILD, paste0("capa_s", nn, ".tex")))
  compilar(paste0("caderno_simulado_", nn), md, file.path(BUILD, paste0("capa_s", nn, ".tex")),
           sem_toc(OPC_SIMULADOS), passes = 2, impressao = TRUE)
  md <- file.path(BUILD, paste0("simulado", nn, "_gab.md"))
  writeLines(enc2utf8(preparar_nota(sprintf("prova/simulado_%s_gabarito.md", nn))), md, useBytes = TRUE)
  capa(paste0(titulo, ": gabarito"), sub_gab, file.path(BUILD, paste0("capa_s", nn, "g.tex")))
  compilar(paste0("caderno_simulado_", nn, "_gabarito"), md, file.path(BUILD, paste0("capa_s", nn, "g.tex")),
           sem_toc(OPC_IMPRESSAO), passes = 2, impressao = TRUE)
}
volume_simulado02 <- function()
  volume_simulado_avulso(2, "As nove questões-tipo, com números novos: 1h50, sem consulta",
                         "Rubrica por passo e o caminho de volta ao guia")

# O que cai (quadro de 04/11): a folha e o Simulado 05, no formato anunciado de 4 questões de 2,5
volume_quadro <- function() {
  md <- file.path(BUILD, "o_que_cai.md")
  writeLines(enc2utf8(preparar_nota("prova/o_que_cai.md")), md, useBytes = TRUE)
  capa("O que cai na P1", "O quadro do professor (04/11): quatro questões de 2,5 e onde treinar cada uma",
       file.path(BUILD, "capa_quadro.tex"))
  compilar("caderno_o_que_cai", md, file.path(BUILD, "capa_quadro.tex"),
           OPC_IMPRESSAO[!OPC_IMPRESSAO %in% c("--toc", "--toc-depth=1")], passes = 2, impressao = TRUE)
  volume_simulado_avulso(5, "O formato anunciado: 4 questões de 2,5, em 1 hora, sem consulta")
}

# Plano da reta final em uma página: LaTeX próprio (sem pandoc nem capa), que espelha o README da prova
volume_plano <- function() {
  nome <- "caderno_plano_reta_final"
  file.copy(file.path(CAD, "plano_reta_final.tex"), file.path(BUILD, paste0(nome, ".tex")), overwrite = TRUE)
  for (p in 1:2) rodar(LUALATEX, c("-interaction=nonstopmode", "-halt-on-error", shQuote(paste0(nome, ".tex"))),
                       BUILD, paste("lualatex (passada", p, ")"))
  log <- readLines(file.path(BUILD, paste0(nome, ".log")), warn = FALSE)
  paginas <- as.integer(sub(".*\\((\\d+) pages?.*", "\\1", grep("Output written on", log, value = TRUE)))
  if (!identical(paginas, 1L)) stop("o plano precisa caber em uma página; saiu com ", paginas)
  file.copy(file.path(BUILD, paste0(nome, ".pdf")), file.path(SAIDA, paste0(nome, ".pdf")), overwrite = TRUE)
  cat(sprintf("  %s.pdf: 1 página\n", nome))
}

# Auditoria final: o quadro, as quatro questões e a lista, ligados pelo fio
volume_auditoria <- function() {
  md <- file.path(BUILD, "auditoria.md")
  writeLines(enc2utf8(preparar_nota("prova/auditoria_final.md")), md, useBytes = TRUE)
  capa("Auditoria final", "O quadro, as quatro questões e a lista, com o fio de leitura de cada uma",
       file.path(BUILD, "capa_auditoria.tex"))
  compilar("caderno_auditoria_final", md, file.path(BUILD, "capa_auditoria.tex"),
           OPC_IMPRESSAO[!OPC_IMPRESSAO %in% c("--toc", "--toc-depth=1")], passes = 2, impressao = TRUE)
}

# A correção do Simulado 05, com o resgate de SARIMA e Box-Jenkins
volume_correcao5 <- function() {
  partes <- list("Correção do Simulado 05" = c("prova/correcao_simulado_05.md"))
  md <- file.path(BUILD, "correcao5.md"); montar_md(partes, md)
  capa("Simulado 05", "A correção da tentativa de 04/11 e o resgate de SARIMA e Box-Jenkins", file.path(BUILD, "capa_correcao5.tex"))
  compilar("caderno_correcao_s5", md, file.path(BUILD, "capa_correcao5.tex"),
           OPC_IMPRESSAO[!OPC_IMPRESSAO %in% c("--toc", "--toc-depth=1")], passes = 2, impressao = TRUE)
}

# Véspera da prova: a revisão final (pandoc) e o cartão de uma página (LaTeX próprio)
volume_vespera <- function() {
  md <- file.path(BUILD, "revisao_final.md")
  writeLines(enc2utf8(preparar_nota("prova/revisao_final.md")), md, useBytes = TRUE)
  capa("Revisão final", "A manhã da prova, pelo critério do quadro: moldes, erros e conferências",
       file.path(BUILD, "capa_revisao.tex"))
  compilar("caderno_revisao_final", md, file.path(BUILD, "capa_revisao.tex"),
           OPC_IMPRESSAO[!OPC_IMPRESSAO %in% c("--toc", "--toc-depth=1")], passes = 2, impressao = TRUE)
  nome <- "caderno_cartao_prova"
  file.copy(file.path(CAD, "cartao_prova.tex"), file.path(BUILD, paste0(nome, ".tex")), overwrite = TRUE)
  for (p in 1:2) rodar(LUALATEX, c("-interaction=nonstopmode", "-halt-on-error", shQuote(paste0(nome, ".tex"))),
                       BUILD, paste("lualatex (passada", p, ")"))
  log <- readLines(file.path(BUILD, paste0(nome, ".log")), warn = FALSE)
  paginas <- as.integer(sub(".*\\((\\d+) pages?.*", "\\1", grep("Output written on", log, value = TRUE)))
  if (!identical(paginas, 1L)) stop("o cartão precisa caber em uma página; saiu com ", paginas)
  file.copy(file.path(BUILD, paste0(nome, ".pdf")), file.path(SAIDA, paste0(nome, ".pdf")), overwrite = TRUE)
  cat(sprintf("  %s.pdf: 1 página\n", nome))
}

# A P1 de 05/11: a resolução completa, com rubrica para se corrigir
volume_p1 <- function() {
  md <- file.path(BUILD, "p1_resolucao.md")
  writeLines(enc2utf8(preparar_nota("prova/p1_resolucao.md")), md, useBytes = TRUE)
  capa("P1 de 05/11", "A resolução completa, passo a passo, com rubrica para se corrigir",
       file.path(BUILD, "capa_p1.tex"))
  compilar("caderno_p1_resolucao", md, file.path(BUILD, "capa_p1.tex"),
           OPC_IMPRESSAO[!OPC_IMPRESSAO %in% c("--toc", "--toc-depth=1")], passes = 2, impressao = TRUE)
}

# A substitutiva de 09/12: a correção definitiva da P1, a prova gêmea e o gabarito (três PDFs)
volume_substitutiva <- function() {
  itens <- list(
    list("correcao_p1", "caderno_correcao_p1", "P1 de 05/11", "A correção definitiva, pela folha corrigida"),
    list("interpretacao", "caderno_interpretacao", "Entender e dizer", "Definição e interpretação de cada item da P1"),
    list("contas_linha_a_linha", "caderno_contas_linha_a_linha", "As contas, linha por linha", "Uma operação por linha, com o algoritmo e a conferência de cada conta"),
    list("q3_derivacao_completa", "caderno_q3_derivacao_completa", "Questão 3 da P1", "A derivação completa, linha por linha, sem pulo"),
    list("substitutiva", "caderno_substitutiva", "Substitutiva de 09/12", "O plano, os três moldes e a prova gêmea da P1"),
    list("substitutiva_gabarito", "caderno_substitutiva_gabarito", "Prova gêmea", "Gabarito linha a linha, com rubrica"))
  for (it in itens) {
    md <- file.path(BUILD, paste0(it[[1]], ".md"))
    writeLines(enc2utf8(preparar_nota(file.path("prova", paste0(it[[1]], ".md")))), md, useBytes = TRUE)
    cp <- file.path(BUILD, paste0("capa_", it[[1]], ".tex")); capa(it[[3]], it[[4]], cp)
    compilar(it[[2]], md, cp, OPC_IMPRESSAO[!OPC_IMPRESSAO %in% c("--toc", "--toc-depth=1")], passes = 2, impressao = TRUE)
  }
}

# O material completo da P1 (para a substitutiva): um volume só, mais a Q2 e o código à parte
volume_p1final <- function() {
  partes <- list(
    "A prova, a correção e a resposta de cada questão" = c("prova/p1_material_completo.md"),
    "As questões de texto, a resposta completa" = c("prova/q1_q4_resposta_completa.md"),
    "As questões de conta, sem pulo" = c("prova/q2_derivacao_completa.md", "prova/q3_derivacao_completa.md"),
    "As questões de texto, no R" = c("prova/codigo_professor.md"),
    "A correção, item por item" = c("prova/correcao_p1.md"),
    "Treino" = c("prova/substitutiva.md", "prova/substitutiva_gabarito.md"))
  md <- file.path(BUILD, "p1_material_completo.md"); montar_md(partes, md)
  capa("P1: o material completo", "A prova, a correção, a resolução linha por linha e o código do professor",
       file.path(BUILD, "capa_p1final.tex"))
  compilar("caderno_p1_material_completo", md, file.path(BUILD, "capa_p1final.tex"), OPC_IMPRESSAO, passes = 3, impressao = TRUE)
  itens <- list(
    list("q1_q4_resposta_completa", "caderno_q1_q4_resposta_completa", "Questões 1 e 4 da P1", "A resposta completa, para copiar e depois escrever sozinho"),
    list("q2_derivacao_completa", "caderno_q2_derivacao_completa", "Questão 2 da P1", "A derivação completa, linha por linha, sem pulo"),
    list("codigo_professor", "caderno_codigo_professor", "O código do professor", "A aula prática do café, ligada a cada item da P1"))
  for (it in itens) {
    md <- file.path(BUILD, paste0(it[[1]], ".md"))
    writeLines(enc2utf8(preparar_nota(file.path("prova", paste0(it[[1]], ".md")))), md, useBytes = TRUE)
    cp <- file.path(BUILD, paste0("capa_", it[[1]], ".tex")); capa(it[[3]], it[[4]], cp)
    compilar(it[[2]], md, cp, OPC_IMPRESSAO[!OPC_IMPRESSAO %in% c("--toc", "--toc-depth=1")], passes = 2, impressao = TRUE)
  }
}

## ---- execução ------------------------------------------------------------------------
alvos <- commandArgs(trailingOnly = TRUE)
if (!length(alvos)) alvos <- c("teoria", "lista", "trabalho", "lista01", "guia", "prova", "simulados", "comentada", "amao", "amao_blocos", "apostila", "completo", "correcao", "basico", "naoerrar", "simulado02", "plano", "quadro", "auditoria", "correcao5", "vespera", "p1", "substitutiva", "p1final")
cat("pandoc:  ", PANDOC, "\nlualatex:", LUALATEX, "\n")
if ("teoria" %in% alvos) volume_teoria()
if ("lista" %in% alvos) volume_lista()
if ("trabalho" %in% alvos) volume_trabalho()
if ("lista01" %in% alvos) volume_lista01()
if ("guia" %in% alvos) volume_guia()
if ("prova" %in% alvos) volume_prova()
if ("simulados" %in% alvos) volume_simulados()
if ("comentada" %in% alvos) volume_comentada()
if ("amao" %in% alvos) volume_amao()
if ("amao_blocos" %in% alvos) volume_amao_blocos()
if ("apostila" %in% alvos) volume_apostila()
if ("completo" %in% alvos) volume_completo()
if ("correcao" %in% alvos) volume_correcao()
if ("basico" %in% alvos) volume_basico()
if ("naoerrar" %in% alvos) volume_naoerrar()
if ("simulado02" %in% alvos) volume_simulado02()
if ("quadro" %in% alvos) volume_quadro()
if ("auditoria" %in% alvos) volume_auditoria()
if ("correcao5" %in% alvos) volume_correcao5()
if ("vespera" %in% alvos) volume_vespera()
if ("p1" %in% alvos) volume_p1()
if ("substitutiva" %in% alvos) volume_substitutiva()
if ("p1final" %in% alvos) volume_p1final()
if ("plano" %in% alvos) volume_plano()
cat("\nPDFs em caderno/pdf/\n")
