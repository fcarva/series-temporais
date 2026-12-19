# Lista 02, Questão A.5: exogeneidade fraca dos regressores da equação de salários de PSS (2001)
# Econometria II, PPGEco/UFES 2026
#
# Roda sozinho, de qualquer pasta. Mesmo código do caderno A5_exogeneidade_fraca.qmd, sem o texto.
# Parte das decisões já fechadas (DECISOES.md):
#   principal: ARDL(6, 0, 5, 4, 5), do AIC; robustez: ARDL(4, 0, 0, 4, 2), do BIC; caso III.
# Decisões desta questão: D-A5.1 (k das equações marginais) e D-A5.2 (erro-padrão do teste).
#
# Pacotes: install.packages(c("ARDL", "zoo", "dynlm", "lmtest", "sandwich", "vars"))

library(ARDL)      # ardl(), multipliers()
library(zoo)       # coredata()
library(dynlm)     # regressões com L() e d()
library(lmtest)    # coeftest(), bgtest()
library(sandwich)  # vcovHC()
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
coeftest(marginal_wedge)["L(ect_aic, 1)", ]
# D-A5.2: o mesmo teste com erro-padrão robusto a heterocedasticidade
coeftest(marginal_wedge, vcov. = vcovHC(marginal_wedge, type = "HC1"))["L(ect_aic, 1)", ]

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
  data.frame(modelo = toupper(sub("ect_", "", ect)), regressor = v, k = k, lambda = mqo[[1]],
             "t (MQO)" = mqo[[3]], "p (MQO)" = mqo[[4]], "t (HC1)" = hc[[3]], "p (HC1)" = hc[[4]],
             "BG(4), p" = bgtest(m, order = 4)$p.value, check.names = FALSE)
}
grade <- expand.grid(v = regressores, ect = c("ect_aic", "ect_bic"), k = 1:5, stringsAsFactors = FALSE)
marginais <- do.call(rbind, Map(linha, grade$v, grade$ect, grade$k))
marginais[, 4:9] <- round(marginais[, 4:9], 3)

# os k coerentes com cada ARDL: 5 para o principal, 3 para o de robustez
print(subset(marginais, (modelo == "AIC" & k == 5) | (modelo == "BIC" & k == 3)), row.names = FALSE)

# modelo principal, todos os k: lambda, p-valores e autocorrelação residual da equação marginal
print(subset(marginais, modelo == "AIC")[, c("regressor", "k", "lambda", "p (MQO)", "p (HC1)", "BG(4), p")], row.names = FALSE)

# em quantos dos 5 valores de k cada regressor rejeita exogeneidade fraca a 5%?
rej    <- with(marginais, tapply(`p (MQO)` < 0.05, list(regressor, modelo), sum))
rej_hc <- with(marginais, tapply(`p (HC1)` < 0.05, list(regressor, modelo), sum))
contagem <- cbind(rej, rej_hc)
colnames(contagem) <- c("AIC, MQO", "BIC, MQO", "AIC, HC1", "BIC, HC1")
contagem

# comparação: a mesma equação para o próprio salário (forma reduzida)
rbind("AIC, k = 5" = coeftest(marginal("w", "ect_aic", 5))[2, ],
      "BIC, k = 3" = coeftest(marginal("w", "ect_bic", 3))[2, ])
