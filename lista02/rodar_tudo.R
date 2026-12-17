# =====================================================================================
# Lista 02 — roda as duas partes, grava o sessionInfo e gera o relatório em PDF.
# Uso:  Rscript rodar_tudo.R            (scripts + relatorio_lista02.pdf)
#       Rscript rodar_tudo.R --sem-pdf  (só os scripts)
# =====================================================================================
source(file.path(local({ a <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE))
  if (length(a)) dirname(normalizePath(a)) else if (file.exists("00_configuracao.R")) "." else "lista02" }),
  "00_configuracao.R"))
rscript <- file.path(R.home("bin"), "Rscript")
for (s in c("parte_a_ardl.R", "parte_b_var_vecm_svar.R")) {
  cat("\n=== ", s, "\n", sep = "")
  t0 <- proc.time()[["elapsed"]]
  st <- system2(rscript, shQuote(file.path(RAIZ_L02, s)), stdout = FALSE, stderr = "")
  if (st != 0) stop(s, " falhou (status ", st, ")")
  cat(sprintf("    ok em %.1fs\n", proc.time()[["elapsed"]] - t0))
}
writeLines(c(sprintf("Gerado em %s", format(Sys.time(), "%Y-%m-%d %H:%M")),
             capture.output(sessionInfo())), file.path(DIR_SAIDA, "sessionInfo.txt"))
if (!"--sem-pdf" %in% commandArgs(trailingOnly = TRUE)) {
  rmarkdown::render(file.path(RAIZ_L02, "relatorio_lista02.Rmd"), output_dir = RAIZ_L02, quiet = TRUE)
  cat("\nRelatório: ", file.path(RAIZ_L02, "relatorio_lista02.pdf"), "\n", sep = "")
}
