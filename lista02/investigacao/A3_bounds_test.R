# Lista 02, Questão A.3: UECM e teste dos limites (bounds test) na equação de salários de PSS (2001)
# Econometria II, PPGEco/UFES 2026
#
# Roda sozinho, de qualquer pasta. Mesmo código do caderno A3_bounds_test.qmd, sem o texto.
# Parte das decisões já fechadas na A.2 (DECISOES.md):
#   principal: ARDL(6, 0, 5, 4, 5), do AIC; robustez: ARDL(4, 0, 0, 4, 2), do BIC;
#   sem tendência (caso III), com o caso IV como checagem.
# Decisões desta questão: D-A3.1 (caso do teste) e D-A3.2 (valores críticos).
#
# Pacotes: install.packages(c("ARDL", "zoo"))

library(ARDL)    # ardl(), uecm(), bounds_f_test(), bounds_t_test()
library(zoo)     # coredata()

options(digits = 4, width = 110)

# ==============================================================================
# DADOS E MODELOS
# ==============================================================================

pss <- ts(coredata(PSS2001), start = c(1970, 1), frequency = 4)
eq_salarios  <- w ~ Prod + UR + Wedge + Union | D7475 + D7579
eq_tendencia <- w ~ Prod + UR + Wedge + Union + trend(w) | D7475 + D7579

# principal (AIC) e robustez (BIC), sem e com tendência; amostra fixa a partir de 1972T1
ardl_aic   <- ardl(eq_salarios,  data = pss, order = c(6, 0, 5, 4, 5), start = c(1972, 1))
ardl_bic   <- ardl(eq_salarios,  data = pss, order = c(4, 0, 0, 4, 2), start = c(1972, 1))
ardl_aic_t <- ardl(eq_tendencia, data = pss, order = c(6, 0, 5, 4, 5), start = c(1972, 1))
ardl_bic_t <- ardl(eq_tendencia, data = pss, order = c(4, 0, 0, 4, 2), start = c(1972, 1))

# ==============================================================================
# O UECM: A MESMA REGRESSÃO, EM NÍVEIS DEFASADOS E DIFERENÇAS
# ==============================================================================

# os termos de nível, L(w, 1), Prod, L(UR, 1), L(Wedge, 1) e L(Union, 1), são os que o teste examina
uecm_aic <- uecm(ardl_aic)
summary(uecm_aic)

uecm_bic <- uecm(ardl_bic)
names(coef(uecm_bic))

# ==============================================================================
# O TESTE NO MODELO PRINCIPAL, CASO III (constante irrestrita, sem tendência)
# ==============================================================================

# F. H0: todos os coeficientes de nível são zero (não há relação de nível)
# t. H0: o coeficiente de L(w, 1) é zero (o salário não corrige o desvio)
# Regra: além do limite I(1), rejeita; aquém do limite I(0), não rejeita; entre os dois, inconclusivo
bounds_f_test(ardl_aic, case = 3, alpha = 0.05)
bounds_t_test(ardl_aic, case = 3, alpha = 0.05)

# ==============================================================================
# D-A3.1  O CASO DOS TERMOS DETERMINÍSTICOS: III, IV E V, NOS DOIS MODELOS
# ==============================================================================

# uma linha por teste: estatística, limites de 5%, p-valor e decisão
linha <- function(modelo, caso, teste) {
  r   <- if (teste == "F") bounds_f_test(modelo, case = caso, alpha = 0.05) else bounds_t_test(modelo, case = caso, alpha = 0.05)
  est <- unname(r$statistic); i0 <- r$parameters[[1]]; i1 <- r$parameters[[2]]
  fora   <- if (teste == "F") est > i1 else est < i1
  dentro <- if (teste == "F") est < i0 else est > i0
  data.frame(caso = caso, teste = teste, estatistica = round(est, 2), "I(0)" = round(i0, 2), "I(1)" = round(i1, 2),
             "p-valor" = round(r$p.value, 3),
             "a 5%" = if (fora) "rejeita" else if (dentro) "não rejeita" else "inconclusivo", check.names = FALSE)
}
# o caso IV (tendência restrita) só tem teste F; os casos IV e V usam o modelo com tendência
tabela <- function(sem, com) rbind(linha(sem, 3, "F"), linha(sem, 3, "t"), linha(com, 4, "F"),
                                   linha(com, 5, "F"), linha(com, 5, "t"))
bounds <- rbind(cbind(modelo = "AIC", tabela(ardl_aic, ardl_aic_t)),
                cbind(modelo = "BIC", tabela(ardl_bic, ardl_bic_t)))
print(bounds, row.names = FALSE)

# ==============================================================================
# D-A3.2  VALORES CRÍTICOS: ASSINTÓTICOS OU EXATOS (simulados para T = 104)
# ==============================================================================

# p-valores no caso III; a simulação com 20 mil replicações leva cerca de um minuto
set.seed(2026)
exatos <- rbind(
  "AIC, F" = c(assintotico = bounds_f_test(ardl_aic, case = 3)$p.value, exato = bounds_f_test(ardl_aic, case = 3, exact = TRUE, R = 20000)$p.value),
  "AIC, t" = c(bounds_t_test(ardl_aic, case = 3)$p.value, bounds_t_test(ardl_aic, case = 3, exact = TRUE, R = 20000)$p.value),
  "BIC, F" = c(bounds_f_test(ardl_bic, case = 3)$p.value, bounds_f_test(ardl_bic, case = 3, exact = TRUE, R = 20000)$p.value),
  "BIC, t" = c(bounds_t_test(ardl_bic, case = 3)$p.value, bounds_t_test(ardl_bic, case = 3, exact = TRUE, R = 20000)$p.value)
)
colnames(exatos) <- c("assintótico", "exato")
print(round(exatos, 4))

# ==============================================================================
# A REFERÊNCIA: TABELA II DE PSS (ordem comum p, ARDL(p, 1, p, p, p))
# ==============================================================================

tabela_ii <- t(sapply(4:6, function(p) {
  sem <- ardl(eq_salarios,  data = pss, order = c(p, 1, p, p, p), start = c(1972, 1))
  com <- ardl(eq_tendencia, data = pss, order = c(p, 1, p, p, p), start = c(1972, 1))
  c(p = p,
    "F IV"  = unname(bounds_f_test(com, case = 4)$statistic),
    "F V"   = unname(bounds_f_test(com, case = 5)$statistic),
    "t V"   = unname(bounds_t_test(com, case = 5)$statistic),
    "F III" = unname(bounds_f_test(sem, case = 3)$statistic),
    "t III" = unname(bounds_t_test(sem, case = 3)$statistic))
}))
print(round(tabela_ii, 2))
