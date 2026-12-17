# Tema dos gráficos: traços em tom pastel (paleta Flexoki) sobre fundo de papel.
# É a única coisa compartilhada entre os cadernos; nada de econometria mora aqui.

papel  <- "#FFFCF0"
tinta  <- "#403E3C"
pastel <- c(azul = "#4385BE", laranja = "#DA702C", verde = "#879A39", roxo = "#8B7EC8",
            ciano = "#3AA99F", magenta = "#CE5D97", amarelo = "#D0A215")

# aplicado antes de cada chunk com figura
knitr::knit_hooks$set(tema = function(before, options, envir) {
  if (before) {
    palette(pastel)
    par(bg = papel, fg = "#B7B5AC", col.axis = "#6F6E69", col.lab = "#6F6E69", col.main = tinta,
        font.main = 1, cex.main = 1.05, cex.axis = 0.85, cex.lab = 0.9, las = 1, bty = "l",
        mar = c(4, 4, 2.5, 1), lwd = 1.6)
  }
})
knitr::opts_chunk$set(tema = TRUE, dev.args = list(bg = papel))

# Diagramas de cadeia lógica em mermaid, na mesma paleta.
# Uso, em um chunk com `results: asis`: mermaid("flowchart LR\n a[Se X sobe]:::gatilho --> b[Y cai {{v(th)}}%]")
# O que estiver entre {{ }} é código R, resolvido na hora; as classes abaixo dão o papel de cada caixa.
classes_mermaid <- c(
  "classDef default fill:#F2F0E5,stroke:#B7B5AC,color:#403E3C,stroke-width:1px",
  "classDef gatilho fill:#FED3AF,stroke:#DA702C,color:#100F0F,stroke-width:1.5px",      # o que muda primeiro
  "classDef numero fill:#C6DDE8,stroke:#4385BE,color:#100F0F,stroke-width:1px",         # passo medido por um coeficiente
  "classDef teoria fill:#FFFCF0,stroke:#878580,color:#403E3C,stroke-dasharray:5 4",     # passo fora da equação estimada
  "classDef bom fill:#DDE2B2,stroke:#879A39,color:#100F0F,stroke-width:1px",
  "classDef ruim fill:#FFCABB,stroke:#D14D41,color:#100F0F,stroke-width:1px",
  "classDef neutro fill:#E2D9E9,stroke:#8B7EC8,color:#100F0F,stroke-width:1px")

mermaid <- function(texto, envir = parent.frame()) {
  trechos <- regmatches(texto, gregexpr("\\{\\{.*?\\}\\}", texto))[[1]]
  for (trecho in trechos) {
    valor <- eval(parse(text = gsub("^\\{\\{|\\}\\}$", "", trecho)), envir)
    texto <- sub(trecho, valor, texto, fixed = TRUE)
  }
  cat("\n```{mermaid}\n%%{init: {\"themeVariables\": {\"fontSize\": \"13.5px\"}}}%%\n", texto, "\n", paste0("  ", classes_mermaid, collapse = "\n"), "\n```\n", sep = "")
}
