# =====================================================================================
# Lista 02 — ARDL, VAR, VECM e SVAR
# Econometria II, PPGEco/UFES, 2026
#
# 00_configuracao.R — pacotes, caminhos, semente e funções auxiliares.
#
# Os dois scripts da lista começam com source("00_configuracao.R"):
#   parte_a_ardl.R            Questões A.1 a A.5 (ARDL::PSS2001, salários do Reino Unido)
#   parte_b_var_vecm_svar.R   Questões B.1 a B.5 (vars::Canada, mercado de trabalho)
# Cada um grava o que produz em saidas/ (objetos .rds, tabelas .csv, figuras .png).
# O relatório (relatorio_lista02.Rmd) só lê saidas/: nenhum número é digitado à mão.
#
# Para rodar tudo e gerar o PDF:   Rscript rodar_tudo.R
# =====================================================================================

## ---- 0.1 Localizar a pasta da lista (funciona de qualquer diretório) -----------------
.acha_raiz <- function(d = getwd()) {
  repeat {
    if (file.exists(file.path(d, ".raiz_lista02"))) return(normalizePath(d, winslash = "/"))
    if (file.exists(file.path(d, "lista02", ".raiz_lista02")))
      return(normalizePath(file.path(d, "lista02"), winslash = "/"))
    pai <- dirname(d)
    if (identical(pai, d)) stop("Pasta da Lista 02 não encontrada (falta o arquivo .raiz_lista02).")
    d <- pai
  }
}
.inicio <- local({ a <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE))
  if (length(a)) dirname(normalizePath(a)) else getwd() })
RAIZ_L02 <- .acha_raiz(.inicio)
setwd(RAIZ_L02)
DIR_SAIDA <- file.path(RAIZ_L02, "saidas")
DIR_FIG   <- file.path(DIR_SAIDA, "figuras")
DIR_TAB   <- file.path(DIR_SAIDA, "tabelas")
for (d in c(DIR_SAIDA, DIR_FIG, DIR_TAB)) dir.create(d, showWarnings = FALSE, recursive = TRUE)

## ---- 0.2 Pacotes ---------------------------------------------------------------------
#   ARDL        auto_ardl, ardl, uecm, recm, bounds_f_test, bounds_t_test, multipliers; PSS2001
#   vars        VARselect, VAR, roots, serial/normality/arch.test, SVAR, irf, fevd; Canada
#   urca        ur.df (ADF), ur.kpss (KPSS), ur.pp (PP), ca.jo, cajorls, alrtest, blrtest
#   dynlm       regressões com d() e L() (equações marginais da Questão A.5)
#   lmtest      coeftest, bgtest, bptest, resettest
#   sandwich    vcovHC (erros-padrão robustos à heterocedasticidade)
#   strucchange efp (CUSUM), recresid (resíduos recursivos, para o CUSUMSQ)
#   tseries     jarque.bera.test
#   car         linearHypothesis (testes F de causalidade de curto prazo no VECM)
PACOTES <- c("ARDL", "vars", "urca", "dynlm", "lmtest", "sandwich", "strucchange", "tseries", "car")
faltam <- PACOTES[!vapply(PACOTES, requireNamespace, logical(1), quietly = TRUE)]
if (length(faltam)) {
  message("Instalando: ", paste(faltam, collapse = ", "))
  install.packages(faltam, repos = "https://cloud.r-project.org")
}
suppressPackageStartupMessages({
  library(ARDL); library(vars); library(urca); library(dynlm); library(lmtest)
  library(sandwich); library(strucchange); library(tseries)
})

## ---- 0.3 Opções globais --------------------------------------------------------------
SEMENTE <- 20261217            # para o bootstrap das funções impulso-resposta
set.seed(SEMENTE)
options(digits = 6, scipen = 6, warn = 1)

## ---- 0.4 Funções auxiliares ----------------------------------------------------------
salvar <- function(obj, nome) saveRDS(obj, file.path(DIR_SAIDA, paste0(nome, ".rds")))
ler    <- function(nome) readRDS(file.path(DIR_SAIDA, paste0(nome, ".rds")))
salvar_tabela <- function(df, nome) {
  write.csv(df, file.path(DIR_TAB, paste0(nome, ".csv")), row.names = FALSE)
  invisible(df)
}

# Paleta (a mesma do resto do repositório)
COR <- c(texto = "#100F0F", eixo = "#6F6E69", grade = "#E6E4D9",
         azul = "#205EA6", ciano = "#24837B", laranja = "#BC5215", vermelho = "#AF3029",
         verde = "#66800B", roxo = "#5E409D", amarelo = "#D0A215")
transp <- function(cor, a = 0.3) grDevices::adjustcolor(cor, alpha.f = a)

# Abre um PNG com o tema; uso: figura("a1_series", { plot(...) }, largura = 9, altura = 5)
figura <- function(nome, expr, largura = 9, altura = 5, res = 200) {
  arq <- file.path(DIR_FIG, paste0(nome, ".png"))
  grDevices::png(arq, width = largura * res, height = altura * res, res = res, bg = "white")
  op <- graphics::par(family = "sans", col.axis = COR[["eixo"]], col.lab = COR[["texto"]],
                      col.main = COR[["texto"]], fg = COR[["eixo"]], las = 1, cex.axis = 0.85,
                      mgp = c(2.4, 0.7, 0), tcl = -0.3, mar = c(3, 3.6, 2.4, 1))
  on.exit({ graphics::par(op); grDevices::dev.off() })
  force(expr)
  invisible(arq)
}

# Formatação pt-BR
f  <- function(x, d = 3) formatC(x, format = "f", digits = d, decimal.mark = ",", big.mark = ".")
fp <- function(p) ifelse(p < 0.001, "< 0,001", f(p, 3))

## ---- 0.5 Testes de raiz unitária (usados nas Questões A.1 e B.1) ----------------------
# Defasagem máxima do ADF pela regra de Schwert (1989): floor(12 (T/100)^(1/4)).
schwert <- function(n) floor(12 * (n / 100)^(1 / 4))

# ADF (urca::ur.df). H0: raiz unitária. Rejeita se tau < crítico.
#   tipo = "trend" (constante + tendência), "drift" (constante) ou "none".
adf <- function(x, tipo, criterio = "BIC", pmax = schwert(length(x))) {
  r <- ur.df(x, type = tipo, lags = pmax, selectlags = criterio)
  list(stat = unname(r@teststat[1, 1]), cv5 = unname(r@cval[1, "5pct"]),
       k = sum(grepl("z.diff.lag", rownames(r@testreg$coefficients))))
}
# PP (urca::ur.pp, Z-tau). H0: raiz unitária. Corrige a autocorrelação por Newey-West.
pp <- function(x, modelo) {
  r <- ur.pp(x, type = "Z-tau", model = modelo, lags = "short")
  list(stat = unname(r@teststat), cv5 = unname(r@cval[1, "5pct"]), k = r@lag)
}
# KPSS (urca::ur.kpss). H0: ESTACIONÁRIA (hipóteses invertidas). Rejeita se estatística > crítico.
#   tipo = "tau" (em torno de uma tendência) ou "mu" (em torno de uma constante).
kpss <- function(x, tipo) {
  r <- ur.kpss(x, type = tipo, lags = "short")
  list(stat = unname(r@teststat), cv5 = unname(r@cval[1, "5pct"]), k = r@lag)
}

# Bateria completa para uma série: nível (com os termos determinísticos indicados) e
# primeira diferença (sempre com constante). Devolve um data.frame com uma linha por teste.
bateria_raiz <- function(x, nome, tendencia) {
  det <- if (tendencia) "constante + tendência" else "constante"
  dx <- diff(x)
  a0 <- adf(x, if (tendencia) "trend" else "drift"); a1 <- adf(dx, "drift")
  p0 <- pp(x, if (tendencia) "trend" else "constant"); p1 <- pp(dx, "constant")
  k0 <- kpss(x, if (tendencia) "tau" else "mu");       k1 <- kpss(dx, "mu")
  lin <- function(transf, teste, det, r, rejeita)
    data.frame(serie = nome, transf = transf, teste = teste, determ = det,
               estatistica = r$stat, critico_5 = r$cv5, defasagens = r$k,
               decisao = ifelse(rejeita, "rejeita H0", "não rejeita H0"), stringsAsFactors = FALSE)
  rbind(lin("nível", "ADF", det, a0, a0$stat < a0$cv5),
        lin("nível", "PP", det, p0, p0$stat < p0$cv5),
        lin("nível", "KPSS", det, k0, k0$stat > k0$cv5),
        lin("diferença", "ADF", "constante", a1, a1$stat < a1$cv5),
        lin("diferença", "PP", "constante", p1, p1$stat < p1$cv5),
        lin("diferença", "KPSS", "constante", k1, k1$stat > k1$cv5))
}

message("Configuração carregada: ", R.version.string, " | pasta: ", RAIZ_L02)
