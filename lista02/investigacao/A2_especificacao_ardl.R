# Lista 02, Questão A.2: especificação do ARDL da equação de salários de PSS (2001)
# Econometria II, PPGEco/UFES 2026
#
# Roda sozinho, de qualquer pasta. Mesmo código do caderno A2_especificacao_ardl.qmd,
# sem o texto. Os blocos seguem as decisões de DECISOES.md (D-A2.1 a D-A2.5), fechadas em 2026-12-19:
# AIC como principal, ARDL(6,0,5,4,5), e BIC como robustez, ARDL(4,0,0,4,2); ordem máxima 6;
# sem tendência; bateria completa de diagnóstico; erros robustos para as falhas de variância.
# O script continua mostrando as alternativas lado a lado.
#
# Pacotes: install.packages(c("ARDL", "zoo", "lmtest", "tseries", "strucchange", "sandwich"))

library(ARDL)        # ardl(), auto_ardl(), to_lm()
library(zoo)         # coredata()
library(lmtest)      # bgtest(), bptest(), resettest()
library(tseries)     # jarque.bera.test()
library(strucchange) # efp(), sctest(), recresid()
library(sandwich)    # vcovHC(), NeweyWest()

options(digits = 4, width = 110)

# A busca completa percorre 6 x 7^4 = 14.406 modelos por critério e leva dezenas de minutos.
# Com FALSE, o script usa direto as duas ordens que ela encontra e roda em menos de um minuto.
busca_completa <- FALSE

# ==============================================================================
# DADOS E UM PRIMEIRO MODELO
# ==============================================================================

pss <- ts(coredata(PSS2001), start = c(1970, 1), frequency = 4)

# regressores à esquerda da barra entram com defasagens; à direita, fixos
eq_salarios <- w ~ Prod + UR + Wedge + Union | D7475 + D7579

# ARDL(4, 0, 0, 4, 2): 4 defasagens de w, Prod e UR só contemporâneos,
# 4 defasagens de Wedge, 2 de Union; amostra fixa a partir de 1972T1
ardl_exemplo <- ardl(eq_salarios, data = pss, order = c(4, 0, 0, 4, 2), start = c(1972, 1))
summary(ardl_exemplo)

# ==============================================================================
# A ROTA DE PSS: UMA ORDEM COMUM p (PSS p.22-23)
# ==============================================================================

eq_tendencia <- w ~ Prod + UR + Wedge + Union + trend(w) | D7475 + D7579

rota_pss <- t(sapply(1:7, function(p) {
  sem <- ardl(eq_salarios,  data = pss, order = c(p, 1, p, p, p), start = c(1972, 1))
  com <- ardl(eq_tendencia, data = pss, order = c(p, 1, p, p, p), start = c(1972, 1))
  c(p = p, coeficientes = length(coef(sem)),
    AIC = AIC(sem), BIC = BIC(sem),
    "BG(1)" = bgtest(sem, order = 1)$p.value, "BG(4)" = bgtest(sem, order = 4)$p.value,
    "AIC, tend." = AIC(com), "BIC, tend." = BIC(com))
}))
print(round(rota_pss, 3))

# ==============================================================================
# D-A2.1 e D-A2.2  CRITÉRIO E ORDEM MÁXIMA
# ==============================================================================

# os dois candidatos: o menor BIC e o menor AIC da busca completa com máximo 6
ardl_bic <- ardl(eq_salarios, data = pss, order = c(4, 0, 0, 4, 2), start = c(1972, 1))
ardl_aic <- ardl(eq_salarios, data = pss, order = c(6, 0, 5, 4, 5), start = c(1972, 1))
ordem <- function(m) paste(if (is.null(m$best_order)) m$order else m$best_order, collapse = ", ")
c(BIC = length(coef(ardl_bic)), AIC = length(coef(ardl_aic)))   # número de coeficientes

# o teto de 6 limita o AIC? mesmas ordens, com a sétima e a oitava defasagens de w
teto <- t(sapply(6:8, function(p) {
  m <- ardl(eq_salarios, data = pss, order = c(p, 0, 5, 4, 5), start = c(1972, 1))
  c("defasagens de w" = p, coeficientes = length(coef(m)), AIC = AIC(m), BIC = BIC(m))
}))
print(round(teto, 2))

# busca heurística (padrão do pacote): rápida, mas não garante o melhor modelo
heur <- function(maximo, criterio) auto_ardl(eq_salarios, data = pss, max_order = maximo,
                                             selection = criterio, start = c(1972, 1))
heur_aic_4 <- heur(4, "AIC"); heur_bic_4 <- heur(4, "BIC")
heur_aic_6 <- heur(6, "AIC"); heur_bic_6 <- heur(6, "BIC")
heur_aic_8 <- heur(8, "AIC"); heur_bic_8 <- heur(8, "BIC")
sapply(list("AIC, máx. 4" = heur_aic_4, "AIC, máx. 6" = heur_aic_6, "AIC, máx. 8" = heur_aic_8,
            "BIC, máx. 4" = heur_bic_4, "BIC, máx. 6" = heur_bic_6, "BIC, máx. 8" = heur_bic_8), ordem)

if (busca_completa) {
  grade_bic_6 <- auto_ardl(eq_salarios, data = pss, max_order = 6, selection = "BIC",
                           grid = TRUE, start = c(1972, 1))
  grade_aic_6 <- auto_ardl(eq_salarios, data = pss, max_order = 6, selection = "AIC",
                           grid = TRUE, start = c(1972, 1))
  grade_bic_4 <- auto_ardl(eq_salarios, data = pss, max_order = 4, selection = "BIC",
                           grid = TRUE, start = c(1972, 1))
  grade_aic_4 <- auto_ardl(eq_salarios, data = pss, max_order = 4, selection = "AIC",
                           grid = TRUE, start = c(1972, 1))

  # os cinco menores BIC e os cinco menores AIC
  print(head(grade_bic_6$top_orders, 5), digits = 5, row.names = FALSE)
  print(head(grade_aic_6$top_orders, 5), digits = 5, row.names = FALSE)

  # confere que os candidatos acima são os da busca
  stopifnot(identical(unname(grade_bic_6$best_order), c(4, 0, 0, 4, 2)),
            identical(unname(grade_aic_6$best_order), c(6, 0, 5, 4, 5)))

  # a ordem escolhida muda com a ordem máxima?
  maximo <- rbind(
    "máximo 4" = c(AIC = ordem(grade_aic_4), BIC = ordem(grade_bic_4)),
    "máximo 6" = c(AIC = ordem(grade_aic_6), BIC = ordem(grade_bic_6))
  )
  print(noquote(maximo))

  # heurística contra busca completa
  linha <- function(busca) c(ordem = ordem(busca), valor = round(busca$top_orders[1, 6], 2))
  comparacao <- rbind(
    "AIC, máximo 4, heurística" = linha(heur_aic_4), "AIC, máximo 4, completa" = linha(grade_aic_4),
    "AIC, máximo 6, heurística" = linha(heur_aic_6), "AIC, máximo 6, completa" = linha(grade_aic_6),
    "AIC, máximo 8, heurística" = linha(heur_aic_8),
    "BIC, máximo 4, heurística" = linha(heur_bic_4), "BIC, máximo 4, completa" = linha(grade_bic_4),
    "BIC, máximo 6, heurística" = linha(heur_bic_6), "BIC, máximo 6, completa" = linha(grade_bic_6),
    "BIC, máximo 8, heurística" = linha(heur_bic_8)
  )
  print(noquote(comparacao))

  # em quais casos a heurística encontrou o mesmo modelo da busca completa?
  c("AIC, máx. 4" = identical(heur_aic_4$best_order, grade_aic_4$best_order),
    "AIC, máx. 6" = identical(heur_aic_6$best_order, grade_aic_6$best_order),
    "BIC, máx. 4" = identical(heur_bic_4$best_order, grade_bic_4$best_order),
    "BIC, máx. 6" = identical(heur_bic_6$best_order, grade_bic_6$best_order))
}

# ==============================================================================
# D-A2.3  TENDÊNCIA NO ARDL
# ==============================================================================

com_tendencia <- function(m) ardl(eq_tendencia, data = pss, order = m$order, start = c(1972, 1))
ardl_bic_t <- com_tendencia(ardl_bic)
ardl_aic_t <- com_tendencia(ardl_aic)

tendencia <- rbind(
  "candidato BIC" = c(coef(summary(ardl_bic_t))["trend(w)", c("t value", "Pr(>|t|)")],
                      "AIC sem" = AIC(ardl_bic), "AIC com" = AIC(ardl_bic_t),
                      "BIC sem" = BIC(ardl_bic), "BIC com" = BIC(ardl_bic_t)),
  "candidato AIC" = c(coef(summary(ardl_aic_t))["trend(w)", c("t value", "Pr(>|t|)")],
                      "AIC sem" = AIC(ardl_aic), "AIC com" = AIC(ardl_aic_t),
                      "BIC sem" = BIC(ardl_aic), "BIC com" = BIC(ardl_aic_t))
)
print(round(tendencia, 3))

# ==============================================================================
# D-A2.4  DIAGNÓSTICO DOS RESÍDUOS (modelo principal, por extenso)
# ==============================================================================

# autocorrelação (Breusch-Godfrey). H0: sem autocorrelação até a ordem indicada
# ordens 1 (trimestre), 4 (um ano) e 8 (dois anos)
bgtest(ardl_aic, order = 1)
bgtest(ardl_aic, order = 4)
bgtest(ardl_aic, order = 8)

# heterocedasticidade: Breusch-Pagan e ARCH-LM(4). H0: variância constante
bptest(ardl_aic)

# ARCH-LM de ordem 4: regressão de e² em quatro defasagens; estatística = n * R²
e2      <- embed(residuals(ardl_aic)^2, 5)
arch    <- lm(e2[, 1] ~ e2[, -1])
arch_lm <- nrow(e2) * summary(arch)$r.squared
c(estatistica = arch_lm, p_valor = pchisq(arch_lm, df = 4, lower.tail = FALSE))

# normalidade (Jarque-Bera) e forma funcional (RESET). H0: normal; H0: forma correta
jarque.bera.test(residuals(ardl_aic))
resettest(ardl_aic)

# estabilidade: CUSUM e CUSUMSQ. H0: coeficientes e variância estáveis
ardl_aic_lm <- to_lm(ardl_aic)   # mesma regressão, como objeto lm
cusum_aic   <- efp(formula(ardl_aic_lm), data = ardl_aic_lm$model, type = "Rec-CUSUM")
sctest(cusum_aic)

w_rec   <- recresid(formula(ardl_aic_lm), data = ardl_aic_lm$model)
cusumsq <- cumsum(w_rec^2) / sum(w_rec^2)
esperado <- seq_along(w_rec) / length(w_rec)

# semilargura da banda de 5%
n_ew <- length(w_rec) / 2 - 1
c0   <- 1.358015 / sqrt(n_ew) - 0.6701218 / n_ew - 0.8858694 / n_ew^1.5
c(maior_desvio = max(abs(cusumsq - esperado)), banda = c0)

par(mfrow = c(1, 2))
plot(cusum_aic, main = "CUSUM recursivo", xlab = "", ylab = "", col = 1)
datas <- as.numeric(tail(time(pss), length(w_rec)))
plot(datas, cusumsq, type = "l", col = 1, ylim = c(-0.2, 1.2), main = "CUSUMSQ", xlab = "", ylab = "")
lines(datas, esperado + c0, lty = 2, col = 2)
lines(datas, esperado - c0, lty = 2, col = 2)

# ==============================================================================
# D-A2.4 e D-A2.5  OS DOIS CANDIDATOS LADO A LADO: p-valores
# ==============================================================================

diagnostico <- function(m) {
  l  <- to_lm(m)
  e2 <- embed(residuals(m)^2, 5)
  w  <- recresid(formula(l), data = l$model)
  n  <- length(w) / 2 - 1
  c("BG(1): sem autocorrelação"      = bgtest(m, order = 1)$p.value,
    "BG(4): sem autocorrelação"      = bgtest(m, order = 4)$p.value,
    "BG(8): sem autocorrelação"      = bgtest(m, order = 8)$p.value,
    "Breusch-Pagan: homocedástico"   = unname(bptest(m)$p.value),
    "ARCH-LM(4): sem efeito ARCH"    = pchisq(nrow(e2) * summary(lm(e2[, 1] ~ e2[, -1]))$r.squared, 4, lower.tail = FALSE),
    "Jarque-Bera: normalidade"       = unname(jarque.bera.test(residuals(m))$p.value),
    "RESET: forma funcional"         = unname(resettest(m)$p.value),
    "CUSUM: parâmetros estáveis"     = unname(sctest(efp(formula(l), data = l$model, type = "Rec-CUSUM"))$p.value),
    "CUSUMSQ: desvio / banda de 5%"  = max(abs(cumsum(w^2) / sum(w^2) - seq_along(w) / length(w))) /
                                       (1.358015 / sqrt(n) - 0.6701218 / n - 0.8858694 / n^1.5))
}
diag <- cbind(diagnostico(ardl_bic), diagnostico(ardl_aic))
colnames(diag) <- c(paste0("BIC: ARDL(", ordem(ardl_bic), ")"), paste0("AIC: ARDL(", ordem(ardl_aic), ")"))
print(round(diag, 3))

# testes que rejeitam a 5% em cada candidato (CUSUMSQ: razão acima de 1)
rejeita <- rbind(diag[1:8, ] < 0.05, diag[9, , drop = FALSE] > 1)
lapply(as.data.frame(rejeita), function(x) rownames(rejeita)[x])

# ==============================================================================
# D-A2.5  ERROS-PADRÃO ROBUSTOS NO MODELO PRINCIPAL
# ==============================================================================

# desvio-padrão do resíduo do modelo principal, antes e depois de 1980
residuo <- residuals(ardl_aic)
tapply(residuo, ifelse(time(residuo) < 1980, "1972-1979", "1980-1997"), sd)
var.test(residuo[time(residuo) < 1980], residuo[time(residuo) >= 1980])   # H0: variâncias iguais

# estatística t dos termos de nível com erro-padrão usual, de White e de Newey-West
uecm_aic <- uecm(ardl_aic)   # mesma regressão, escrita em níveis defasados e diferenças
niveis   <- c("L(w, 1)", "Prod", "L(UR, 1)", "L(Wedge, 1)", "L(Union, 1)")
robusto  <- cbind(
  "usual"      = coeftest(uecm_aic)[niveis, "t value"],
  "White"      = coeftest(uecm_aic, vcov = vcovHC(uecm_aic, type = "HC1"))[niveis, "t value"],
  "Newey-West" = coeftest(uecm_aic, vcov = NeweyWest(uecm_aic, lag = 4, prewhite = FALSE))[niveis, "t value"]
)
print(round(robusto, 2))

# ==============================================================================
# QUADRO: OS CANDIDATOS EM RESUMO
# ==============================================================================

quadro <- rbind(
  "ordem (w, Prod, UR, Wedge, Union)" = c(ordem(ardl_bic), ordem(ardl_aic)),
  "coeficientes estimados"            = c(length(coef(ardl_bic)), length(coef(ardl_aic))),
  "observações por coeficiente"       = round(c(nobs(ardl_bic) / length(coef(ardl_bic)), nobs(ardl_aic) / length(coef(ardl_aic))), 1),
  "AIC"                               = round(c(AIC(ardl_bic), AIC(ardl_aic)), 1),
  "BIC"                               = round(c(BIC(ardl_bic), BIC(ardl_aic)), 1),
  "R² ajustado"                       = round(c(summary(ardl_bic)$adj.r.squared, summary(ardl_aic)$adj.r.squared), 4),
  "testes que rejeitam a 5% (de 9)"   = colSums(rejeita)
)
colnames(quadro) <- c("candidato BIC", "candidato AIC")
print(noquote(quadro))
