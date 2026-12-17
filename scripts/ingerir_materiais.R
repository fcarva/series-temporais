# Ingestão dos materiais do curso (ficam FORA do git, em materiais/).
#
# Uso:  Rscript scripts/ingerir_materiais.R <pasta_de_origem>
#
# Para cada arquivo da pasta de origem que casa com um padrão de
# scripts/materiais_manifesto.tsv:
#   1. copia para materiais/<destino>, com o nome canônico;
#   2. se for PDF, extrai o texto para materiais/_txt/<id>.txt (pdftotext -layout),
#      com as páginas separadas por quebra de página (\f).
# Arquivos que não casam com nenhum padrão são listados no fim: acrescente uma linha
# ao manifesto para eles. Depois, use scripts/buscar_material.R para achar trechos.

invisible(suppressWarnings(Sys.setlocale("LC_ALL", "C.UTF-8")))
.d <- getwd(); while (!file.exists(file.path(.d, ".repo-root")) && dirname(.d) != .d) .d <- dirname(.d)
RAIZ <- .d
args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 1 || !dir.exists(args[1])) stop("Uso: Rscript scripts/ingerir_materiais.R <pasta_de_origem>")
origem <- normalizePath(args[1])

manifesto <- read.delim(file.path(RAIZ, "scripts", "materiais_manifesto.tsv"), stringsAsFactors = FALSE)
arquivos  <- list.files(origem, full.names = TRUE)
arquivos  <- arquivos[grepl("\\.(pdf|R|Rmd|xlsx)$", arquivos, ignore.case = TRUE)]
usados    <- character(0)

for (i in seq_len(nrow(manifesto))) {
  m <- manifesto[i, ]
  achou <- arquivos[grepl(m$padrao, basename(arquivos))]
  if (!length(achou)) { cat(sprintf("%-8s (não encontrado na origem)\n", m$id)); next }
  src <- achou[which.max(file.mtime(achou))]          # se houver cópias, a mais recente
  dst <- file.path(RAIZ, "materiais", m$destino)
  dir.create(dirname(dst), recursive = TRUE, showWarnings = FALSE)
  file.copy(src, dst, overwrite = TRUE)
  usados <- c(usados, achou)
  paginas <- ""
  if (grepl("\\.pdf$", dst, ignore.case = TRUE)) {
    txt <- file.path(RAIZ, "materiais", "_txt", paste0(m$id, ".txt"))
    dir.create(dirname(txt), recursive = TRUE, showWarnings = FALSE)
    st <- system2("pdftotext", c("-layout", "-enc", "UTF-8", shQuote(dst), shQuote(txt)))
    if (st != 0) stop("pdftotext falhou em ", dst)
    n <- length(strsplit(paste(readLines(txt, warn = FALSE), collapse = "\n"), "\f")[[1]])
    paginas <- sprintf(" | %d páginas -> materiais/_txt/%s.txt", n, m$id)
  }
  cat(sprintf("%-8s materiais/%s%s\n", m$id, m$destino, paginas))
}

sobra <- setdiff(arquivos, usados)
if (length(sobra)) cat("\nSem linha no manifesto:\n", paste0("  ", basename(sobra), collapse = "\n"), "\n", sep = "")
