# Busca um termo nos materiais ingeridos e devolve ONDE ele está: id, página do PDF e linha.
#
# Uso:  Rscript scripts/buscar_material.R "<expressão regular>" [--id PFAFF,PSS] [--max 40]
#       Rscript scripts/buscar_material.R --pagina PFAFF 131      (imprime a página inteira)
#
# A página é a do arquivo PDF (a que o leitor de PDF mostra), não a impressa no rodapé.
# Os scripts de aula (materiais/scripts/*.R) também são varridos; neles, "página" é a linha.
# A busca ignora maiúsculas e minúsculas.

invisible(suppressWarnings(Sys.setlocale("LC_ALL", "C.UTF-8")))
.d <- getwd(); while (!file.exists(file.path(.d, ".repo-root")) && dirname(.d) != .d) .d <- dirname(.d)
RAIZ <- .d
args <- commandArgs(trailingOnly = TRUE)
pega <- function(flag, padrao = NULL) { i <- match(flag, args); if (is.na(i)) padrao else args[i + 1] }
manifesto <- read.delim(file.path(RAIZ, "scripts", "materiais_manifesto.tsv"), stringsAsFactors = FALSE)

paginas_de <- function(id) {
  f <- file.path(RAIZ, "materiais", "_txt", paste0(id, ".txt"))
  if (!file.exists(f)) return(NULL)
  strsplit(paste(readLines(f, warn = FALSE, encoding = "UTF-8"), collapse = "\n"), "\f")[[1]]
}

if ("--pagina" %in% args) {
  i <- match("--pagina", args); pg <- paginas_de(args[i + 1])
  if (is.null(pg)) stop("Material não ingerido: ", args[i + 1])
  cat(pg[as.integer(args[i + 2])], "\n"); quit(status = 0)
}

termo <- args[1]
if (is.na(termo) || startsWith(termo, "--")) stop('Uso: Rscript scripts/buscar_material.R "<termo>" [--id A,B] [--max N]')
ids <- if (is.null(pega("--id"))) manifesto$id else strsplit(pega("--id"), ",")[[1]]
maximo <- as.integer(pega("--max", "40")); n <- 0

for (id in ids) {
  pg <- paginas_de(id)
  if (!is.null(pg)) {
    for (p in seq_along(pg)) {
      linhas <- strsplit(pg[p], "\n")[[1]]
      for (l in linhas[grepl(termo, linhas, ignore.case = TRUE)]) {
        if (n >= maximo) break
        cat(sprintf("%-7s p.%-4d %s\n", id, p, trimws(gsub("\\s+", " ", l)))); n <- n + 1
      }
    }
  } else {
    f <- file.path(RAIZ, "materiais", manifesto$destino[manifesto$id == id])
    if (length(f) && file.exists(f) && grepl("\\.R$", f)) {
      linhas <- readLines(f, warn = FALSE, encoding = "UTF-8")
      for (k in grep(termo, linhas, ignore.case = TRUE)) {
        if (n >= maximo) break
        cat(sprintf("%-7s l.%-4d %s\n", id, k, trimws(linhas[k]))); n <- n + 1
      }
    }
  }
}
if (n == 0) cat("Nada encontrado para:", termo, "\n")
if (n >= maximo) cat(sprintf("(mostrando os primeiros %d; use --max ou --id para refinar)\n", maximo))
