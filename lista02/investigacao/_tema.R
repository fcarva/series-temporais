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
