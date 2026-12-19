# Lista 02, Questão A.4: relação de longo prazo e correção de erros na equação de salários de PSS (2001)
# Econometria II, PPGEco/UFES 2026
#
# Roda sozinho, de qualquer pasta. Mesmo código do caderno A4_longo_prazo.qmd, sem o texto.
# Parte das decisões já fechadas (DECISOES.md):
#   principal: ARDL(6, 0, 5, 4, 5), do AIC; robustez: ARDL(4, 0, 0, 4, 2), do BIC;
#   caso III (sem tendência); erros robustos como checagem das falhas de variância;
#   Union fica no modelo, com robustez sem ela.
# Decisões desta questão, fechadas em 2026-12-19:
#   D-A4.1: erro-padrão usual (método delta) como principal, robusto (HC1) ao lado.
#   D-A4.2: reportar o modelo principal, o do BIC e os valores publicados por PSS.
#
# Pacotes: install.packages(c("ARDL", "zoo", "sandwich"))

library(ARDL)      # multipliers(), recm()
library(zoo)       # coredata()
library(sandwich)  # vcovHC()

options(digits = 4, width = 110)

# ==============================================================================
# DADOS E MODELOS
# ==============================================================================

pss <- ts(coredata(PSS2001), start = c(1970, 1), frequency = 4)
eq_salarios <- w ~ Prod + UR + Wedge + Union | D7475 + D7579

ardl_aic <- ardl(eq_salarios, data = pss, order = c(6, 0, 5, 4, 5), start = c(1972, 1))   # principal
ardl_bic <- ardl(eq_salarios, data = pss, order = c(4, 0, 0, 4, 2), start = c(1972, 1))   # robustez

# ==============================================================================
# MULTIPLICADORES DE LONGO PRAZO: theta = -(coeficiente de nível) / (coeficiente de w defasado)
# ==============================================================================

# longo prazo do modelo principal; erro-padrão pelo método delta
lr_aic <- multipliers(ardl_aic, type = "lr")
lr_aic

# longo prazo do modelo de robustez
lr_bic <- multipliers(ardl_bic, type = "lr")
lr_bic

# D-A4.2: lado a lado com os valores publicados em PSS, eq. (31)
artigo <- c("(Intercept)" = 2.701, Prod = 1.063, UR = -0.105, Wedge = -0.943, Union = 1.481)   # PSS, eq. (31)
com_ep <- function(lr) sprintf("%.3f (%.3f)", lr$Estimate, lr$`Std. Error`)
multiplicadores <- data.frame(termo = lr_aic$Term, "Principal: ARDL(6, 0, 5, 4, 5)" = com_ep(lr_aic),
                              "Robustez: ARDL(4, 0, 0, 4, 2)" = com_ep(lr_bic), "PSS (artigo)" = artigo[lr_aic$Term],
                              check.names = FALSE, row.names = NULL)
print(multiplicadores, row.names = FALSE)

# ==============================================================================
# D-A4.1  ERRO-PADRÃO DOS MULTIPLICADORES: MQO OU ROBUSTO (HC1)
# ==============================================================================

lr_bic_hc <- multipliers(ardl_bic, type = "lr", vcov_matrix = vcovHC(ardl_bic, type = "HC1"))
lr_aic_hc <- multipliers(ardl_aic, type = "lr", vcov_matrix = vcovHC(ardl_aic, type = "HC1"))

ep <- data.frame(termo = lr_bic$Term,
                 "BIC, MQO" = lr_bic$`Std. Error`, "BIC, HC1" = lr_bic_hc$`Std. Error`,
                 "AIC, MQO" = lr_aic$`Std. Error`, "AIC, HC1" = lr_aic_hc$`Std. Error`, check.names = FALSE)
print(ep, digits = 3)

# algum coeficiente muda de lado a 5% quando o erro-padrão passa a ser robusto?
data.frame(termo = lr_bic$Term,
           BIC = (lr_bic$`Pr(>|t|)` < 0.05) != (lr_bic_hc$`Pr(>|t|)` < 0.05),
           AIC = (lr_aic$`Pr(>|t|)` < 0.05) != (lr_aic_hc$`Pr(>|t|)` < 0.05))

# ==============================================================================
# ELASTICIDADE UNITÁRIA DA PRODUTIVIDADE. H0: theta_Prod = 1
# ==============================================================================

# t = (theta - 1) / ep, com os graus de liberdade do ARDL
unitaria <- function(lr, modelo) {
  theta <- lr$Estimate[lr$Term == "Prod"]; ep <- lr$`Std. Error`[lr$Term == "Prod"]
  t <- (theta - 1) / ep
  c(theta = theta, ep = ep, t = t, "p-valor" = 2 * pt(-abs(t), df.residual(modelo)))
}
teste_unitaria <- rbind("BIC, MQO" = unitaria(lr_bic, ardl_bic), "BIC, HC1" = unitaria(lr_bic_hc, ardl_bic),
                        "AIC, MQO" = unitaria(lr_aic, ardl_aic), "AIC, HC1" = unitaria(lr_aic_hc, ardl_aic))
print(teste_unitaria, digits = 3)

# ==============================================================================
# RECM, VELOCIDADE DE AJUSTE E MEIA-VIDA
# ==============================================================================

# modelo de correção de erros restrito do modelo principal
recm_aic <- recm(ardl_aic, case = 3)
summary(recm_aic)

recm_bic <- recm(ardl_bic, case = 3)

# meia-vida: trimestres até metade do desvio ser eliminada
ajuste <- function(r) {
  pi_y <- coef(r)[["ect"]]
  c("pi_y (ect)" = pi_y, "erro-padrão" = coef(summary(r))["ect", "Std. Error"],
    "t" = coef(summary(r))["ect", "t value"], "meia-vida (trimestres)" = log(0.5) / log(1 + pi_y))
}
velocidade <- rbind("BIC: ARDL(4, 0, 0, 4, 2)" = ajuste(recm_bic), "AIC: ARDL(6, 0, 5, 4, 5)" = ajuste(recm_aic))
print(velocidade, digits = 3)

# o limite da fórmula da meia-vida: raízes do polinômio autorregressivo de w no modelo principal
phi    <- coef(ardl_aic)[paste0("L(w, ", 1:6, ")")]
raizes <- sort(Mod(polyroot(c(-rev(phi), 1))), decreasing = TRUE)
round(raizes, 3)

# trajetória do desvio com os regressores parados: o salário parte 1 acima do equilíbrio
desvio <- rep(1, 6)
for (h in 1:24) desvio <- c(desvio, sum(phi * rev(tail(desvio, 6))))
desvio <- desvio[-(1:6)]
round(desvio[1:12], 2)
which(desvio < 0.5)[1]   # trimestre em que o desvio cai abaixo da metade

# ==============================================================================
# ROBUSTEZ: COM E SEM A DENSIDADE SINDICAL (D-A1.6)
# ==============================================================================

eq_sem_union <- w ~ Prod + UR + Wedge | D7475 + D7579

sem_aic <- ardl(eq_sem_union, data = pss, order = c(6, 0, 5, 4), start = c(1972, 1))
sem_bic <- ardl(eq_sem_union, data = pss, order = c(4, 0, 0, 4), start = c(1972, 1))
# de 1982T1 em diante: Union é constante e as dummies de política de rendas valem zero
pos_82  <- ardl(w ~ Prod + UR + Wedge, data = pss, order = c(4, 0, 0, 4), start = c(1982, 1))

linha <- function(m) {
  f  <- bounds_f_test(m, case = 3, alpha = 0.05)$tab
  lr <- multipliers(m)
  lr <- setNames(sprintf("%.2f (%.2f)", lr$Estimate, lr[, 5]), lr$Term)
  data.frame("F" = f$statistic, "limite inferior" = f[[2]], "limite superior" = f[[3]],
             "Wedge" = lr[["Wedge"]], "UR" = lr[["UR"]], check.names = FALSE)
}
robustez <- rbind("AIC, com Union" = linha(ardl_aic), "AIC, sem Union" = linha(sem_aic),
                  "BIC, com Union" = linha(ardl_bic), "BIC, sem Union" = linha(sem_bic),
                  "1982T1-1997T4, sem Union" = linha(pos_82))
print(robustez, digits = 3)
