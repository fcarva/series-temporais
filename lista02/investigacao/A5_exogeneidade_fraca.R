# Lista 02, Questão A.5: exogeneidade fraca dos regressores da equação de salários de PSS (2001)
# Econometria II, PPGEco/UFES 2026
#
# Roda sozinho, de qualquer pasta. Mesmo código do caderno A5_exogeneidade_fraca.qmd, sem o texto.
# Parte das decisões já fechadas (DECISOES.md):
#   principal: ARDL(6, 0, 5, 4, 5), do AIC; robustez: ARDL(4, 0, 0, 4, 2), do BIC; caso III.
# Decisões desta questão, fechadas em 2026-12-19:
#   D-A5.1: k = 5 nas equações marginais (p - 1 do modelo principal), com k de 1 a 4 como sensibilidade.
#   D-A5.2: teste com três erros-padrão: usual, de White (HC1) e de Newey-West.
#
# Pacotes: install.packages(c("ARDL", "zoo", "dynlm", "lmtest", "sandwich", "vars"))

library(ARDL)      # ardl(), multipliers()
library(zoo)       # coredata()
library(dynlm)     # regressões com L() e d()
library(lmtest)    # coeftest(), bgtest(), bptest()
library(sandwich)  # vcovHC(), NeweyWest()
library(vars)      # VARselect()

options(digits = 4, width = 110)

# ==============================================================================
# DADOS, MODELOS E O TERMO DE CORREÇÃO DE ERROS
# ==============================================================================

pss <- ts(coredata(PSS2001), start = c(1970, 1), frequency = 4)
eq_salarios <- w ~ Prod + UR + Wedge + Union | D7475 + D7579
regressores <- c("Prod", "UR", "Wedge", "Union")
variaveis   <- c("w", regressores)

ardl_aic <- ardl(eq_salarios, data = pss, order = c(6, 0, 5, 4, 5), start = c(1972, 1))   # principal
ardl_bic <- ardl(eq_salarios, data = pss, order = c(4, 0, 0, 4, 2), start = c(1972, 1))   # robustez

# multiplicadores de longo prazo de cada modelo (A.4)
theta_aic <- setNames(multipliers(ardl_aic, type = "lr")$Estimate, c("const", regressores))
theta_bic <- setNames(multipliers(ardl_bic, type = "lr")$Estimate, c("const", regressores))

# ECT = w - theta'q: desvio do salário em relação ao equilíbrio
# a constante fica de fora; ela é absorvida pelo intercepto de cada equação marginal
ect_aic <- pss[, "w"] - pss[, regressores] %*% theta_aic[regressores]
ect_bic <- pss[, "w"] - pss[, regressores] %*% theta_bic[regressores]

base <- ts.union(pss, ect_aic = ts(ect_aic, start = c(1970, 1), frequency = 4),
                      ect_bic = ts(ect_bic, start = c(1970, 1), frequency = 4))
colnames(base) <- c(colnames(pss), "ect_aic", "ect_bic")

centrar <- function(x) window(x, start = c(1972, 1)) - mean(window(x, start = c(1972, 1)))
ts.plot(centrar(base[, "ect_aic"]), centrar(base[, "ect_bic"]), col = 1:2, lwd = 1.6, xlab = "", ylab = "",
        main = "Desvio do salário em relação ao equilíbrio (ECT)")
abline(h = 0, lty = 2)
legend("topright", legend = c("principal (AIC)", "robustez (BIC)"), col = 1:2, lty = 1, bty = "n")

# ==============================================================================
# D-A5.1  QUANTAS DEFASAGENS (k) NAS EQUAÇÕES MARGINAIS
# ==============================================================================

# opção 1: k = p - 1, coerente com o ARDL (5 no principal, 3 no de robustez)
# opção 2: um critério de informação em um VAR das diferenças das cinco variáveis
dummies <- window(pss[, c("D7475", "D7579")], start = c(1970, 2))
VARselect(diff(pss[, variaveis]), lag.max = 6, type = "const", exogen = dummies)$selection

# ==============================================================================
# AS EQUAÇÕES MARGINAIS. H0: lambda = 0 (o regressor não reage ao desvio do equilíbrio)
# ==============================================================================

# por extenso: a equação da cunha com o ECT do modelo principal e k = 5
marginal_wedge <- dynlm(d(Wedge) ~ L(ect_aic, 1) + L(d(w), 1:5) + L(d(Prod), 1:5) + L(d(UR), 1:5) +
                          L(d(Wedge), 1:5) + L(d(Union), 1:5) + D7475 + D7579,
                        data = base, start = c(1972, 1))
# D-A5.2: o mesmo teste com os três erros-padrão
rbind("MQO"        = coeftest(marginal_wedge)["L(ect_aic, 1)", ],
      "White"      = coeftest(marginal_wedge, vcov. = vcovHC(marginal_wedge, type = "HC1"))["L(ect_aic, 1)", ],
      "Newey-West" = coeftest(marginal_wedge, vcov. = NeweyWest(marginal_wedge, lag = 4, prewhite = FALSE))["L(ect_aic, 1)", ])

# monta e estima a equação marginal do regressor v, com o ECT indicado e k defasagens
marginal <- function(v, ect, k) {
  dinamica <- paste(sprintf("L(d(%s), 1:%d)", variaveis, k), collapse = " + ")
  dynlm(as.formula(sprintf("d(%s) ~ L(%s, 1) + %s + D7475 + D7579", v, ect, dinamica)),
        data = base, start = c(1972, 1))
}
linha <- function(v, ect, k) {
  m   <- marginal(v, ect, k)
  mqo <- coeftest(m)[2, ]
  hc  <- coeftest(m, vcov. = vcovHC(m, type = "HC1"))[2, ]
  nw  <- coeftest(m, vcov. = NeweyWest(m, lag = 4, prewhite = FALSE))[2, ]
  data.frame(modelo = toupper(sub("ect_", "", ect)), regressor = v, k = k, lambda = mqo[[1]],
             "t (MQO)" = mqo[[3]], "p (MQO)" = mqo[[4]], "p (HC1)" = hc[[4]], "p (NW)" = nw[[4]],
             "BG(4), p" = bgtest(m, order = 4)$p.value, "BP, p" = bptest(m)$p.value, check.names = FALSE)
}
grade <- expand.grid(v = regressores, ect = c("ect_aic", "ect_bic"), k = 1:5, stringsAsFactors = FALSE)
marginais <- do.call(rbind, Map(linha, grade$v, grade$ect, grade$k))
marginais[, 4:10] <- round(marginais[, 4:10], 3)

# resultado principal: ECT do modelo principal, k = 5; BG(4) e BP são diagnósticos da equação marginal
print(subset(marginais, modelo == "AIC" & k == 5), row.names = FALSE)

# robustez: ECT do modelo do BIC, k = 3
print(subset(marginais, modelo == "BIC" & k == 3), row.names = FALSE)

# sensibilidade a k no modelo principal
print(subset(marginais, modelo == "AIC")[, c("regressor", "k", "lambda", "p (MQO)", "p (HC1)", "p (NW)")], row.names = FALSE)

# em quantos dos 5 valores de k cada regressor rejeita exogeneidade fraca a 5%?
conta <- function(coluna) with(marginais, tapply(marginais[[coluna]] < 0.05, list(regressor, modelo), sum))
contagem <- cbind(conta("p (MQO)"), conta("p (HC1)"), conta("p (NW)"))
colnames(contagem) <- paste(rep(c("MQO", "White", "Newey-West"), each = 2), colnames(contagem), sep = ", ")
contagem

# comparação: a mesma equação para o próprio salário (forma reduzida)
rbind("AIC, k = 5" = coeftest(marginal("w", "ect_aic", 5))[2, ],
      "BIC, k = 3" = coeftest(marginal("w", "ect_bic", 3))[2, ])

# ==============================================================================
# DUAS CHECAGENS ALÉM DO TESTE PEDIDO (modelo principal, k = 5)
# ==============================================================================

# 1. a rejeição é mecânica? lambda com o nível defasado do próprio regressor na equação
# 2. o nível do salário entra na equação do regressor? os cinco níveis defasados, livres
#    (o t de w(-1) não tem distribuição padrão: é um indício, não um teste formal)
dinamica_5 <- paste(sprintf("L(d(%s), 1:5)", variaveis), collapse = " + ")
checagem <- function(v) {
  proprio <- dynlm(as.formula(sprintf("d(%s) ~ L(ect_aic, 1) + L(%s, 1) + %s + D7475 + D7579", v, v, dinamica_5)),
                   data = base, start = c(1972, 1))
  livre   <- dynlm(as.formula(sprintf("d(%s) ~ L(w, 1) + L(Prod, 1) + L(UR, 1) + L(Wedge, 1) + L(Union, 1) + %s + D7475 + D7579",
                                      v, dinamica_5)), data = base, start = c(1972, 1))
  data.frame(regressor = v,
             "lambda" = coeftest(proprio)[2, 1], "p de lambda" = coeftest(proprio)[2, 4],
             "coef. de w(-1)" = coeftest(livre)["L(w, 1)", 1], "t de w(-1)" = coeftest(livre)["L(w, 1)", 3],
             check.names = FALSE)
}
checagens <- do.call(rbind, lapply(regressores, checagem))
print(cbind(checagens[1], round(checagens[-1], 3)), row.names = FALSE)
