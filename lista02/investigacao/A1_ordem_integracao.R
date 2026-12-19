# Lista 02, Questão A.1: ordem de integração das cinco séries de PSS (2001)
# Econometria II, PPGEco/UFES 2026
#
# Roda sozinho, de qualquer pasta. Mesmo código do caderno A1_ordem_integracao.qmd,
# sem o texto. Cada bloco corresponde a uma decisão de DECISOES.md (D-A1.1 a D-A1.7);
# as sete foram fechadas em 2026-12-19; as alternativas ficam como sensibilidade
# e o último bloco aplica só as regras escolhidas.
#
# Pacotes: install.packages(c("ARDL", "zoo", "urca"))

library(ARDL)   # banco PSS2001
library(zoo)    # coredata(), as.yearqtr()
library(urca)   # ur.df(), ur.kpss(), ur.pp(), ur.ers(), ur.za()

options(digits = 4, width = 110)


# ==============================================================================
# DADOS
# ==============================================================================

pss    <- ts(coredata(PSS2001), start = c(1970, 1), frequency = 4)
series <- c("w", "Prod", "UR", "Wedge", "Union")
n      <- nrow(pss)

# crescimento médio anualizado, em % (diferença de log x 4 trimestres x 100)
round(400 * colMeans(diff(pss[, c("w", "Prod")])), 2)

# ==============================================================================
# ITEM (a): GRÁFICOS EM NÍVEL E NA DIFERENÇA
# ==============================================================================

plot(pss[, series], main = "", xlab = "", col = 1, lwd = 1.6, nc = 1, oma.multi = c(4, 2, 1, 1))

plot(diff(pss[, series]), main = "", xlab = "", col = 2, lwd = 1.3, nc = 1, oma.multi = c(4, 2, 1, 1))

# ==============================================================================
# D-A1.1  A AMOSTRA MUDA O RESULTADO?
# ==============================================================================

# ADF com tendência e 4 defasagens, nas duas amostras
# H0: raiz unitária | rejeita se tau3 < valor crítico
pss72 <- window(pss, start = c(1972, 1))

tau_amostra <- rbind(
  "1970T1-1997T4" = sapply(series, function(s) ur.df(pss[, s],   type = "trend", lags = 4)@teststat[1]),
  "1972T1-1997T4" = sapply(series, function(s) ur.df(pss72[, s], type = "trend", lags = 4)@teststat[1])
)
round(tau_amostra, 2)

# --- valores críticos de tau3
# valores críticos de tau3
cv_tau3 <- ur.df(pss[, "w"], type = "trend", lags = 4)@cval["tau3", "5pct"]
ur.df(pss[, "w"], type = "trend", lags = 4)@cval["tau3", ]

# ==============================================================================
# D-A1.2  TERMOS DETERMINÍSTICOS
# ==============================================================================

# ADF em nível para o salário real, com constante e tendência, 4 defasagens
# H0: raiz unitária | H1: estacionária em torno de tendência | rejeita se tau3 < valor crítico
adf_w <- ur.df(pss[, "w"], type = "trend", lags = 4)
summary(adf_w)

# --- as duas regressões, para as cinco séries
# as duas regressões de teste, 4 defasagens
adf_trend <- sapply(series, function(s) ur.df(pss[, s], type = "trend", lags = 4)@teststat[1, c("tau3", "phi3")])
adf_drift <- sapply(series, function(s) ur.df(pss[, s], type = "drift", lags = 4)@teststat[1, c("tau2", "phi1")])
round(rbind(adf_trend, adf_drift), 2)

# --- valores críticos: tau3 e phi3 (tendência); tau2 e phi1 (constante)
cv_trend <- ur.df(pss[, "w"], type = "trend", lags = 4)@cval
cv_drift <- ur.df(pss[, "w"], type = "drift", lags = 4)@cval
cv_tau2  <- cv_drift["tau2", "5pct"]
rbind(cv_trend[c("tau3", "phi3"), ], cv_drift)

# --- a sequência, série a série (D-A1.2 fechada: é esta a regra)
# sequência de Pfaff (PFAFF p.75-77), a 5%: do modelo mais geral para o mais restrito
# 1. tendência: tau3 rejeita -> estacionária em torno de tendência
#    senão phi3: se rejeita, a tendência fica e tau3 é comparado com a normal (-1,645)
# 2. constante: tau2 rejeita -> estacionária em torno de média
#    senão phi1: se rejeita, a constante fica e tau2 é comparado com a normal
# 3. sem termos: tau1 rejeita -> estacionária em torno de zero; senão, raiz unitária sem deriva
sequencia_pfaff <- function(y, lags, selectlags = "Fixed") {
  tend <- ur.df(y, type = "trend", lags = lags, selectlags = selectlags)
  cons <- ur.df(y, type = "drift", lags = lags, selectlags = selectlags)
  nada <- ur.df(y, type = "none",  lags = lags, selectlags = selectlags)
  normal <- qnorm(0.05)

  if (tend@teststat[1, "tau3"] < tend@cval["tau3", "5pct"]) return("estacionária em torno de tendência")
  if (tend@teststat[1, "phi3"] > tend@cval["phi3", "5pct"])
    return(if (tend@teststat[1, "tau3"] < normal) "estacionária em torno de tendência" else "raiz unitária com tendência")
  if (cons@teststat[1, "tau2"] < cons@cval["tau2", "5pct"]) return("estacionária em torno de média")
  if (cons@teststat[1, "phi1"] > cons@cval["phi1", "5pct"])
    return(if (cons@teststat[1, "tau2"] < normal) "estacionária em torno de média" else "raiz unitária com deriva")
  if (nada@teststat[1, "tau1"] < nada@cval["tau1", "5pct"]) return("estacionária em torno de zero")
  "raiz unitária sem deriva"
}

sequencia_k4 <- sapply(series, function(s) sequencia_pfaff(pss[, s], lags = 4))
print(data.frame(resultado = sequencia_k4))

# ==============================================================================
# D-A1.3  DEFASAGENS DO ADF
# ==============================================================================

k_max <- floor(12 * (n / 100)^(1/4))
k_max

# --- tau3 para k = 0, ..., 12
tau_por_k <- sapply(series, function(s)
  sapply(0:k_max, function(k) ur.df(pss[, s], type = "trend", lags = k)@teststat[1]))
rownames(tau_por_k) <- 0:k_max
round(tau_por_k, 2)

# --- figura: tau3 conforme k; tracejado = valor crítico de 5%
matplot(0:k_max, tau_por_k, type = "b", pch = 16, lty = 1, col = 1:5, cex = 0.8,
        xlab = "defasagens (k)", ylab = "tau3")
abline(h = cv_tau3, lty = 2, col = "grey40")
legend("bottomleft", legend = series, pch = 16, col = 1:5, lty = 1, bty = "n", text.col = "grey40")

# --- em quantos dos 13 valores de k cada série rejeita raiz unitária
colSums(tau_por_k < cv_tau3)

# --- o que cada regra escolhe
adf_aic <- lapply(series, function(s) ur.df(pss[, s], type = "trend", lags = k_max, selectlags = "AIC"))
adf_bic <- lapply(series, function(s) ur.df(pss[, s], type = "trend", lags = k_max, selectlags = "BIC"))

# do geral para o específico: maior k cuja última defasagem tem |t| > 1,645
k_gts <- sapply(series, function(s) {
  for (k in k_max:1) {
    t_ultima <- ur.df(pss[, s], type = "trend", lags = k)@testreg$coefficients[k + 3, "t value"]
    if (abs(t_ultima) > 1.645) return(k)
  }
  0
})

regras <- rbind(
  "k (AIC)"    = sapply(adf_aic, function(m) nrow(m@testreg$coefficients) - 3),
  "tau3 (AIC)" = sapply(adf_aic, function(m) m@teststat[1]),
  "k (BIC)"    = sapply(adf_bic, function(m) nrow(m@testreg$coefficients) - 3),
  "tau3 (BIC)" = sapply(adf_bic, function(m) m@teststat[1]),
  "k (geral-específico)"    = k_gts,
  "tau3 (geral-específico)" = sapply(series, function(s) ur.df(pss[, s], type = "trend", lags = k_gts[s])@teststat[1])
)
colnames(regras) <- series
round(regras, 2)

# --- rejeita raiz unitária sob cada regra?
regras[c("tau3 (AIC)", "tau3 (BIC)", "tau3 (geral-específico)"), ] < cv_tau3

# --- D-A1.2 e D-A1.3 fechadas: a sequência com Schwert e BIC, e o teste na diferença
# a regra escolhida (D-A1.3): máximo de Schwert, redução por BIC
# com selectlags, todas as ordens são comparadas na mesma amostra (a que sobra depois de reservar k_max)
defasagens <- function(m) nrow(m@testreg$coefficients) - c(none = 1, drift = 2, trend = 3)[[m@model]]

adf_bic_tend <- lapply(series, function(s) ur.df(pss[, s], type = "trend", lags = k_max, selectlags = "BIC"))
adf_bic_cons <- lapply(series, function(s) ur.df(pss[, s], type = "drift", lags = k_max, selectlags = "BIC"))
adf_bic_dif  <- lapply(series, function(s) ur.df(diff(pss[, s]), type = "drift", lags = k_max, selectlags = "BIC"))

escolhida <- data.frame(
  k_tend = sapply(adf_bic_tend, defasagens),
  tau3   = sapply(adf_bic_tend, function(m) m@teststat[1, "tau3"]),
  phi3   = sapply(adf_bic_tend, function(m) m@teststat[1, "phi3"]),
  k_cons = sapply(adf_bic_cons, defasagens),
  tau2   = sapply(adf_bic_cons, function(m) m@teststat[1, "tau2"]),
  phi1   = sapply(adf_bic_cons, function(m) m@teststat[1, "phi1"]),
  nivel  = sapply(series, function(s) sequencia_pfaff(pss[, s], lags = k_max, selectlags = "BIC")),
  k_dif  = sapply(adf_bic_dif, defasagens),
  tau2_dif = sapply(adf_bic_dif, function(m) m@teststat[1, "tau2"]),
  row.names = series
)
print(escolhida, digits = 3)

# ==============================================================================
# D-A1.4  OUTROS TESTES: KPSS, PHILLIPS-PERRON, DF-GLS
# ==============================================================================

# KPSS em nível, com tendência
# H0: estacionária em torno de tendência | rejeita se estatística > valor crítico
kpss_w <- ur.kpss(pss[, "w"], type = "tau", lags = "short")
summary(kpss_w)

# --- KPSS para as cinco séries, duas janelas
kpss <- rbind(
  "nível, tendência, short" = sapply(series, function(s) ur.kpss(pss[, s], type = "tau", lags = "short")@teststat),
  "nível, tendência, long"  = sapply(series, function(s) ur.kpss(pss[, s], type = "tau", lags = "long")@teststat),
  "diferença, média, short" = sapply(series, function(s) ur.kpss(diff(pss[, s]), type = "mu", lags = "short")@teststat),
  "diferença, média, long"  = sapply(series, function(s) ur.kpss(diff(pss[, s]), type = "mu", lags = "long")@teststat)
)
round(kpss, 3)

# --- valores críticos do KPSS
cv_kpss_tau <- ur.kpss(pss[, "w"], type = "tau")@cval[1, "5pct"]
cv_kpss_mu  <- ur.kpss(pss[, "w"], type = "mu")@cval[1, "5pct"]
rbind(tau = ur.kpss(pss[, "w"], type = "tau")@cval, mu = ur.kpss(pss[, "w"], type = "mu")@cval)

# PP (Z-tau) e DF-GLS, em nível e na diferença
# H0: raiz unitária | rejeita se estatística < valor crítico
pp_ers <- rbind(
  "PP, nível, tendência"         = sapply(series, function(s) ur.pp(pss[, s], type = "Z-tau", model = "trend", lags = "short")@teststat),
  "PP, diferença, constante"     = sapply(series, function(s) ur.pp(diff(pss[, s]), type = "Z-tau", model = "constant", lags = "short")@teststat),
  "DF-GLS, nível, tendência"     = sapply(series, function(s) ur.ers(pss[, s], type = "DF-GLS", model = "trend", lag.max = 4)@teststat),
  "DF-GLS, diferença, constante" = sapply(series, function(s) ur.ers(diff(pss[, s]), type = "DF-GLS", model = "constant", lag.max = 4)@teststat)
)
round(pp_ers, 2)

# --- valores críticos de PP e DF-GLS
rbind("PP tendência"     = ur.pp(pss[, "w"], type = "Z-tau", model = "trend")@cval,
      "PP constante"     = ur.pp(pss[, "w"], type = "Z-tau", model = "constant")@cval,
      "DF-GLS tendência" = ur.ers(pss[, "w"], type = "DF-GLS", model = "trend", lag.max = 4)@cval,
      "DF-GLS constante" = ur.ers(pss[, "w"], type = "DF-GLS", model = "constant", lag.max = 4)@cval)

# ==============================================================================
# D-A1.5  O SALTO DO DESEMPREGO EM 1972T3
# ==============================================================================

# taxa de desemprego implícita, em %
round(exp(window(pss[, "UR"], start = c(1971, 1), end = c(1973, 4))), 1)

d_ur <- diff(pss[, "UR"])
as.yearqtr(time(d_ur))[which.max(abs(d_ur))]
c(salto = max(abs(d_ur)), dp_demais = sd(d_ur[-which.max(abs(d_ur))]))

# só depois do degrau: nível com constante, diferença sem termos determinísticos
# H0: raiz unitária | rejeita se tau < valor crítico
ur_pos      <- window(pss[, "UR"], start = c(1972, 4))
adf_ur_pos  <- ur.df(ur_pos, type = "drift", lags = 8, selectlags = "BIC")
adf_dur_pos <- ur.df(diff(ur_pos), type = "none", lags = 8, selectlags = "BIC")
summary(adf_ur_pos)
summary(adf_dur_pos)

# Zivot-Andrews com quebra em nível e em tendência
# H0: raiz unitária sem quebra | rejeita se estatística < valor crítico
za_ur <- ur.za(pss[, "UR"], model = "both", lag = 4)
summary(za_ur)
as.yearqtr(time(pss))[za_ur@bpoint]

# ==============================================================================
# D-A1.6  A DENSIDADE SINDICAL CONSTANTE DESDE 1981
# ==============================================================================

window(pss[, "Union"], start = c(1979, 1), end = c(1982, 4))
table("variação igual a zero" = diff(pss[, "Union"]) == 0)

# --- ADF só até 1980T4, enquanto a série ainda varia
union_ate80 <- window(pss[, "Union"], end = c(1980, 4))
summary(ur.df(union_ate80, type = "trend", lags = 4, selectlags = "BIC"))

# ==============================================================================
# D-A1.7  QUADRO DA EVIDÊNCIA: R = REJEITA A 5%
# ==============================================================================

adf_d_aic <- sapply(series, function(s) ur.df(diff(pss[, s]), type = "drift", lags = k_max, selectlags = "AIC")@teststat[1])
adf_d_bic <- sapply(series, function(s) ur.df(diff(pss[, s]), type = "drift", lags = k_max, selectlags = "BIC")@teststat[1])
cv_pp_t   <- ur.pp(pss[, "w"], type = "Z-tau", model = "trend")@cval[1, "5pct"]
cv_pp_c   <- ur.pp(pss[, "w"], type = "Z-tau", model = "constant")@cval[1, "5pct"]
cv_ers_t  <- ur.ers(pss[, "w"], type = "DF-GLS", model = "trend", lag.max = 4)@cval[1, "5pct"]
cv_ers_c  <- ur.ers(pss[, "w"], type = "DF-GLS", model = "constant", lag.max = 4)@cval[1, "5pct"]

rejeita <- rbind(
  "Nível: ADF (AIC), H0 raiz unitária"     = regras["tau3 (AIC)", ] < cv_tau3,
  "Nível: ADF (BIC), H0 raiz unitária"     = regras["tau3 (BIC)", ] < cv_tau3,
  "Nível: PP, H0 raiz unitária"            = pp_ers[1, ] < cv_pp_t,
  "Nível: DF-GLS, H0 raiz unitária"        = pp_ers[3, ] < cv_ers_t,
  "Nível: KPSS short, H0 estacionária"     = kpss[1, ] > cv_kpss_tau,
  "Nível: KPSS long, H0 estacionária"      = kpss[2, ] > cv_kpss_tau,
  "Diferença: ADF (AIC), H0 raiz unitária" = adf_d_aic < cv_tau2,
  "Diferença: ADF (BIC), H0 raiz unitária" = adf_d_bic < cv_tau2,
  "Diferença: PP, H0 raiz unitária"        = pp_ers[2, ] < cv_pp_c,
  "Diferença: DF-GLS, H0 raiz unitária"    = pp_ers[4, ] < cv_ers_c,
  "Diferença: KPSS short, H0 estacionária" = kpss[3, ] > cv_kpss_mu,
  "Diferença: KPSS long, H0 estacionária"  = kpss[4, ] > cv_kpss_mu
)
print(noquote(ifelse(rejeita, "R", ".")))

# quantos dos 12 testes concordam com o padrão I(1)
padrao_I1 <- c(FALSE, FALSE, FALSE, FALSE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, FALSE, FALSE)
colSums(rejeita == padrao_I1)

# ==============================================================================
# CLASSIFICAÇÃO COM AS SETE DECISÕES FECHADAS (item b)
# ==============================================================================

# amostra de cada série: banco inteiro (D-A1.1); UR de 1972T4 em diante (D-A1.5)
amostra <- list(w = pss[, "w"], Prod = pss[, "Prod"], UR = window(pss[, "UR"], start = c(1972, 4)),
                Wedge = pss[, "Wedge"], Union = pss[, "Union"])
schwert <- function(y) floor(12 * (length(y) / 100)^(1/4))

# ADF: sequência de Pfaff (D-A1.2) com máximo de Schwert e BIC (D-A1.3), no nível e na diferença
adf_nivel <- sapply(amostra, function(y) sequencia_pfaff(y, lags = schwert(y), selectlags = "BIC"))
adf_dif   <- sapply(amostra, function(y) sequencia_pfaff(diff(y), lags = schwert(y), selectlags = "BIC"))

# PP, DF-GLS e KPSS (D-A1.4): com tendência se o ADF manteve tendência ou deriva; senão, com constante
com_tendencia <- grepl("tendência|com deriva", adf_nivel)
um_teste <- function(y, tendencia) {
  pp   <- ur.pp(y, type = "Z-tau", model = if (tendencia) "trend" else "constant", lags = "short")
  ers  <- ur.ers(y, type = "DF-GLS", model = if (tendencia) "trend" else "constant", lag.max = 4)
  kpss <- ur.kpss(y, type = if (tendencia) "tau" else "mu", lags = "short")
  c(PP = pp@teststat < pp@cval[1, "5pct"], "DF-GLS" = ers@teststat < ers@cval[1, "5pct"],
    KPSS = kpss@teststat > kpss@cval[1, "5pct"])
}
nivel <- mapply(um_teste, amostra, com_tendencia)
dif   <- sapply(amostra, function(y) um_teste(diff(y), tendencia = FALSE))

# regra de D-A1.7
# I(1): nenhum teste rejeita raiz unitária no nível, o KPSS rejeita estacionariedade, e ADF e PP rejeitam na diferença
# I(2) afastada: ADF e PP rejeitam raiz unitária na diferença
raiz_nivel <- !grepl("^estacionária", adf_nivel) & !nivel["PP", ] & !nivel["DF-GLS", ]
dif_estac  <- grepl("^estacionária", adf_dif) & dif["PP", ]
classe     <- ifelse(raiz_nivel & nivel["KPSS", ] & dif_estac, "I(1)", "indefinida entre I(0) e I(1)")
classe["Union"] <- "caso à parte (D-A1.6)"

marca <- function(x) ifelse(x, "R", "·")
final <- data.frame(
  "ADF, nível"      = adf_nivel,
  "PP"              = marca(nivel["PP", ]),
  "DF-GLS"          = marca(nivel["DF-GLS", ]),
  "KPSS"            = marca(nivel["KPSS", ]),
  "ADF, diferença"  = marca(grepl("^estacionária", adf_dif)),
  "PP, dif."        = marca(dif["PP", ]),
  "DF-GLS, dif."    = marca(dif["DF-GLS", ]),
  "KPSS, dif."      = marca(dif["KPSS", ]),
  "I(2)"            = ifelse(dif_estac, "afastada", "ver texto"),
  "classificação"   = classe,
  check.names = FALSE
)
print(final)
