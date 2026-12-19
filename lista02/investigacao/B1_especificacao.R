# Lista 02, Questão B.1: ordem de integração, VAR e cointegração no mercado de trabalho do Canadá
# Econometria II, PPGEco/UFES 2026
#
# Roda sozinho, de qualquer pasta. Mesmo código do caderno B1_especificacao.qmd, sem o texto.
# Segue os passos dos scripts de aula (VAR e VECM) e de Pfaff (2008), com a base vars::Canada.
# Os blocos seguem as decisões de DECISOES.md (D-B1.1 a D-B1.6): o script mostra as alternativas lado a lado.
#
# Pacotes: install.packages(c("vars", "urca"))

library(vars)   # carrega também o urca (ur.df, ca.jo, cajorls)

options(digits = 4, width = 110)


# ==============================================================================
# DADOS: e (emprego), prod (produtividade), rw (salário real), U (desemprego), 1980T1-2000T4
# ==============================================================================

data(Canada)
Canada <- Canada[, c("prod", "e", "U", "rw")]   # ordem de Breitung et al., e a da lista
window(Canada, end = c(1980, 4))

par(mfrow = c(4, 2))
for (v in colnames(Canada)) {
  plot(Canada[, v], col = 1, main = v, xlab = "", ylab = "")
  plot(diff(Canada[, v]), col = 2, main = paste0("Δ", v), xlab = "", ylab = ""); abline(h = 0, lty = 3)
}


# ==============================================================================
# D-B1.1  ORDEM DE INTEGRAÇÃO: ADF COMO NO SCRIPT DE AULA
# ==============================================================================

# H0: raiz unitária. Compare tau com os valores críticos (cval).
summary(ur.df(Canada[, "prod"], type = "trend", lags = 2))

adf <- list(
  "prod"  = ur.df(Canada[, "prod"],       type = "trend", lags = 2),
  "Δprod" = ur.df(diff(Canada[, "prod"]), type = "drift", lags = 1),
  "e"     = ur.df(Canada[, "e"],          type = "trend", lags = 2),
  "Δe"    = ur.df(diff(Canada[, "e"]),    type = "drift", lags = 1),
  "U"     = ur.df(Canada[, "U"],          type = "drift", lags = 1),
  "ΔU"    = ur.df(diff(Canada[, "U"]),    type = "none",  lags = 0),
  "rw"    = ur.df(Canada[, "rw"],         type = "trend", lags = 4),
  "Δrw"   = ur.df(diff(Canada[, "rw"]),   type = "drift", lags = 3))

tab_adf <- t(sapply(adf, function(m) c(tau = m@teststat[1, 1], m@cval[1, ])))
tab_adf <- data.frame(tab_adf, check.names = FALSE,
                      "rejeita a 5%" = ifelse(tab_adf[, "tau"] < tab_adf[, "5pct"], "sim", "não"))
print(tab_adf, digits = 3)

nivel <- c(1, 3, 5, 7)
rej_nivel <- sum(tab_adf[nivel, "rejeita a 5%"] == "sim")
rej_dif   <- rownames(tab_adf)[-nivel][tab_adf[-nivel, "rejeita a 5%"] == "sim"]
nao_dif   <- rownames(tab_adf)[-nivel][tab_adf[-nivel, "rejeita a 5%"] == "não"]


# ==============================================================================
# D-B1.1  ALÉM DO SCRIPT: OUTRAS DEFASAGENS E O KPSS
# ==============================================================================

kmax <- floor(12 * (nrow(Canada) / 100)^0.25)

raiz <- do.call(rbind, lapply(names(adf), function(nome) {
  m <- adf[[nome]]; x <- m@y; tipo <- m@model
  k_de <- function(z) nrow(z@testreg$coefficients) - c(trend = 3, drift = 2, none = 1)[[tipo]]
  aic  <- ur.df(x, type = tipo, lags = kmax, selectlags = "AIC")
  bic  <- ur.df(x, type = tipo, lags = kmax, selectlags = "BIC")
  kpss <- ur.kpss(x, type = if (tipo == "trend") "tau" else "mu", lags = "short")
  data.frame(série = nome, determ = tipo, "k script" = k_de(m), "τ script" = m@teststat[1, 1],
             "k AIC" = k_de(aic), "τ AIC" = aic@teststat[1, 1], "k BIC" = k_de(bic), "τ BIC" = bic@teststat[1, 1],
             "crít. 5%" = m@cval[1, "5pct"], KPSS = kpss@teststat, "crít. KPSS" = kpss@cval[1, "5pct"],
             check.names = FALSE)
}))
print(raiz, digits = 3)

# quantas das quatro séries seguem o padrão I(1): não rejeita em nível e rejeita em diferença
padrao <- sapply(c("τ script", "τ AIC", "τ BIC"), function(regra)
  sum(raiz[nivel, regra] > raiz[nivel, "crít. 5%"] & raiz[-nivel, regra] < raiz[-nivel, "crít. 5%"]))
padrao
# KPSS: rejeita a estacionariedade em nível e não rejeita em diferença
kpss_ok <- raiz$KPSS[nivel] > raiz$`crít. KPSS`[nivel] & raiz$KPSS[-nivel] < raiz$`crít. KPSS`[-nivel]
setNames(kpss_ok, colnames(Canada))

rw_dif <- t(sapply(0:4, function(k) c(k = k, ur.df(diff(Canada[, "rw"]), type = "drift", lags = k)@teststat[1, 1])))
colnames(rw_dif) <- c("k", "τ")
print(rw_dif, digits = 3)


# ==============================================================================
# D-B1.2  ORDEM K DO VAR EM NÍVEL
# ==============================================================================

# mesmos termos determinísticos do modelo estimado: constante e tendência
sel <- VARselect(Canada, lag.max = 8, type = "both")
sel$selection          # Pfaff, tab. 8.13: SC -> 1, HQ -> 2, AIC -> 3

var2 <- VAR(Canada, p = 2, type = "both")
var3 <- VAR(Canada, p = 3, type = "both")
serial.test(var2, lags.pt = 16, type = "PT.adjusted")
serial.test(var3, lags.pt = 16, type = "PT.adjusted")
# Breitung et al. usam K = 3 na análise de cointegração.
K <- 3

pt <- sapply(list(var2, var3), function(v) serial.test(v, lags.pt = 16, type = "PT.adjusted")$serial$p.value)


# ==============================================================================
# D-B1.2  ALÉM DO SCRIPT: AUTOCORRELAÇÃO DE ORDEM BAIXA
# ==============================================================================

autocorrelacao <- t(sapply(1:4, function(p) {
  v <- VAR(Canada, p = p, type = "both")
  c(p = p,
    "Portmanteau (16)"     = serial.test(v, lags.pt = 16, type = "PT.adjusted")$serial$p.value,
    "Breusch-Godfrey (4)"  = serial.test(v, lags.bg = 4, type = "BG")$serial$p.value,
    "Edgerton-Shukur (4)"  = serial.test(v, lags.bg = 4, type = "ES")$serial$p.value)
}))
print(autocorrelacao, digits = 4)


# ==============================================================================
# D-B1.3 e D-B1.5  TESTE DE JOHANSEN E O POSTO r
# ==============================================================================

# ecdet = "trend": tendência restrita ao espaço de cointegração
# spec  = "transitory": Delta y_t = Pi y_{t-1} + sum Gamma_i Delta y_{t-i}
jo_trace <- ca.jo(Canada, type = "trace", ecdet = "trend", K = K, spec = "transitory")
summary(jo_trace)

jo_eigen <- ca.jo(Canada, type = "eigen", ecdet = "trend", K = K, spec = "transitory")
cbind(estatística = jo_eigen@teststat, jo_eigen@cval)

# Conclusão esperada (Breitung et al.): r = 1.
r <- 1


# ==============================================================================
# D-B1.3 e D-B1.4  ALÉM DO SCRIPT: K, TERMO DETERMINÍSTICO E spec
# ==============================================================================

# posto: primeiro r não rejeitado a 5% (as linhas do objeto vêm de r <= 3 até r = 0)
posto <- function(tipo, d, K) {
  jo <- ca.jo(Canada, type = tipo, ecdet = d, K = K, spec = "transitory")
  sum(cumprod(rev(jo@teststat > jo@cval[, "5pct"])))
}
grade <- expand.grid(K = 2:4, ecdet = c("none", "const", "trend"), stringsAsFactors = FALSE)
grade$traço            <- mapply(posto, "trace", grade$ecdet, grade$K)
grade$`autovalor máx.` <- mapply(posto, "eigen", grade$ecdet, grade$K)
print(grade)

# H: as quatro variáveis ficam livres e a quinta linha (tendência) é zerada
lr_tendencia <- blrtest(jo_trace, H = rbind(diag(4), 0), r = r)
c(LR = lr_tendencia@teststat, "p-valor" = lr_tendencia@pval[1])

# as estatísticas do teste são idênticas nas duas formas de escrever o VECM
jo_longrun <- ca.jo(Canada, type = "trace", ecdet = "trend", K = K, spec = "longrun")
rbind(transitory = jo_trace@teststat, longrun = jo_longrun@teststat)


# ==============================================================================
# D-B1.6  O VAR(p) EM NÍVEL
# ==============================================================================

p <- sel$selection[["SC(n)"]]   # critério parcimonioso; compare com AIC/HQ
mod_sc <- VAR(Canada, p = p, type = "both")
serial.test(mod_sc, lags.pt = 16, type = "PT.adjusted")$serial
arch.test(mod_sc, lags.multi = 5)$arch.mul

sc_pt   <- serial.test(mod_sc, lags.pt = 16, type = "PT.adjusted")$serial$p.value
sc_bg   <- autocorrelacao[1, 3]
sc_arch <- arch.test(mod_sc, lags.multi = 5)$arch.mul$p.value

p   <- 3
mod <- VAR(Canada, p = p, type = "both")
mod$varresult$U |> summary() |> coef() |> round(3)   # a equação do desemprego, como exemplo


# ==============================================================================
# ESTABILIDADE: A MATRIZ COMPANHEIRA
# ==============================================================================

roots(mod)                                   # todos < 1: VAR estável

# o mesmo, montando F: os blocos A1, A2, A3 na primeira linha e identidades abaixo
A <- Acoef(mod)
companheira <- rbind(cbind(A[[1]], A[[2]], A[[3]]),
                     cbind(diag(8), matrix(0, nrow = 8, ncol = 4)))
Mod(eigen(companheira)$values)


# ==============================================================================
# DIAGNÓSTICO DOS RESÍDUOS
# ==============================================================================

serial.test(mod, lags.pt = 16, type = "PT.adjusted")   # autocorrelação
normality.test(mod, multivariate.only = FALSE)$jb.mul
arch.test(mod, lags.multi = 5, multivariate.only = FALSE)$arch.mul

# os mesmos testes, equação por equação (multivariate.only = FALSE, como no script)
rbind("Jarque-Bera" = sapply(normality.test(mod, multivariate.only = FALSE)$jb.uni, function(z) z$p.value),
      "ARCH (16)"   = sapply(arch.test(mod, lags.multi = 5, multivariate.only = FALSE)$arch.uni, function(z) z$p.value)) |>
  round(3)

# é ela que impede interpretar choques em u_t como "ceteris paribus" -> motivação para o SVAR
round(cor(resid(mod)), 2)


# ==============================================================================
# O VECM REESCRITO EM NÍVEL
# ==============================================================================

var_vecm <- vec2var(jo_trace, r = r)

serial.test(var_vecm, lags.pt = 16, type = "PT.adjusted")$serial
normality.test(var_vecm)$jb.mul$JB
arch.test(var_vecm, lags.multi = 5)$arch.mul

# módulos dos autovalores da companheira do VECM em nível
companheira_vecm <- rbind(cbind(var_vecm$A$A1, var_vecm$A$A2, var_vecm$A$A3),
                          cbind(diag(8), matrix(0, nrow = 8, ncol = 4)))
round(sort(Mod(eigen(companheira_vecm)$values), decreasing = TRUE), 3)


# ==============================================================================
# D-B1.6  ALÉM DO SCRIPT: SENSIBILIDADE A p E AO TERMO DETERMINÍSTICO
# ==============================================================================

maior <- sapply(c(const = "const", both = "both"), function(d)
  sapply(1:4, function(p) max(roots(VAR(Canada, p = p, type = d)))))
rownames(maior) <- paste("p =", 1:4)
print(maior, digits = 4)

diagnostico <- do.call(rbind, lapply(c("const", "both"), function(d) do.call(rbind, lapply(1:4, function(p) {
  v <- VAR(Canada, p = p, type = d); n <- normality.test(v)$jb.mul
  data.frame(determ = d, p = p,
             "Portmanteau (16)" = serial.test(v, lags.pt = 16, type = "PT.adjusted")$serial$p.value,
             "BG (4)" = serial.test(v, lags.bg = 4, type = "BG")$serial$p.value,
             "ES (4)" = serial.test(v, lags.bg = 4, type = "ES")$serial$p.value,
             "Jarque-Bera" = n$JB$p.value, assimetria = n$Skewness$p.value, curtose = n$Kurtosis$p.value,
             "ARCH (5)" = arch.test(v, lags.multi = 5)$arch.mul$p.value, check.names = FALSE)
}))))
print(diagnostico, digits = 4)


# ==============================================================================
# QUADRO: O QUE CADA ESCOLHA DE K IMPLICA
# ==============================================================================

quadro <- data.frame(
  K = 2:3,
  "indicado por" = c("HQ", "AIC e FPE"),
  "autocorrelação (BG, 4)" = round(autocorrelacao[2:3, 3], 3),
  "posto com tendência restrita" = grade$traço[grade$ecdet == "trend" & grade$K %in% 2:3],
  "posto com constante restrita" = grade$traço[grade$ecdet == "const" & grade$K %in% 2:3],
  "maior módulo (both)" = round(maior[2:3, "both"], 3), check.names = FALSE)
print(quadro)
