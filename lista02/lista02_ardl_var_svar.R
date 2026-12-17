# =====================================================================================
# Lista 02 — ARDL e bounds test; VAR, VECM e SVAR (Econometria II, PPGEco/UFES, 2026)
#
# Script único: roda em qualquer pasta, em qualquer máquina com R. Os dados vêm dos
# pacotes (ARDL::PSS2001 e vars::Canada). Abra no RStudio e execute bloco a bloco.
#
# Parte A segue o roteiro de Pesaran, Shin e Smith (2001, seção 5), replicado em R por
# Natsiopoulos e Tzeremes (2022) com o pacote ARDL:
#   1. propriedades das séries (basta descartar I(2));
#   2. ordem comum p: critérios e autocorrelação, com e sem tendência (tabela I);
#   3. bounds test F e t (tabela II);
#   4. ARDL(p, q1, ..., q4) por busca em grade, relação de nível e correção de erros
#      (equação 31 e tabela III);
#   5. a hipótese que sustenta tudo: os regressores não reagem ao desequilíbrio.
# Parte B segue, passo a passo, os scripts de aula (codigos_VECM.R, codigos_VAR.R e
# codigos_SVAR.R) e Pfaff (2008, seção 8.3): ordem de integração, Johansen, VECM, SVAR
# (modelo A, estimação direta), impulso-resposta e decomposição da variância.
#
# Em cada passo:
#   PERGUNTA   o que se quer saber, em termos econômicos
#   HIPÓTESES  H0, H1 e a regra de decisão
#   LEITURA    como ler o resultado (os números citados valem para as escolhas abaixo)
# =====================================================================================

# ---- Escolhas -----------------------------------------------------------------------
# Tudo o que a lista manda justificar está aqui. Para testar outra opção, troque a linha
# e rode de novo; nenhum número abaixo é digitado à mão.
CRITERIO       <- "AIC"    # A.2: "AIC" (o de PSS) ou "BIC"
ORDEM_MAX      <- 6        # A.2: ordem máxima da grade (PSS: 6)
BUSCA_COMPLETA <- TRUE     # A.2: TRUE = grade completa (cerca de 10 min); FALSE = usa ORDEM_ARDL
ORDEM_ARDL     <- c(6, 0, 5, 4, 5)   # só é usada se BUSCA_COMPLETA = FALSE
CASO           <- 3        # A.3: 3 = constante irrestrita, sem tendência (PSS)
K_MARGINAL     <- 3        # A.5: defasagens das equações marginais
K_VAR          <- 3        # B.1: defasagens do VAR em nível (AIC e FPE)
ECDET          <- "trend"  # B.1: termo determinístico no Johansen
POSTO          <- 1        # B.1: posto de cointegração usado na B.2
HORIZONTE      <- 40       # B.4: trimestres
REPLICACOES    <- 500      # B.4: bootstrap (o do script de aula)
CONFIANCA      <- 0.95     # B.4: nível do intervalo
SEMENTE        <- 2026

# ---- Pacotes ------------------------------------------------------------------------
pacotes <- c("ARDL", "zoo", "urca", "dynlm", "lmtest", "sandwich", "car", "tseries", "strucchange", "vars")
novos <- pacotes[!pacotes %in% rownames(installed.packages())]
if (length(novos)) install.packages(novos, repos = "https://cloud.r-project.org")
library(ARDL)        # PSS2001, ardl(), auto_ardl(), uecm(), recm(), bounds_*_test(), multipliers()
library(zoo)         # coredata()
library(urca)        # ur.df(), ur.kpss(), ca.jo(), cajorls(), blrtest(), alrtest()
library(dynlm)       # dynlm(), com L() e d()
library(lmtest)      # bgtest(), bptest(), resettest(), coeftest()
library(sandwich)    # vcovHC()
library(car)         # linearHypothesis()
library(tseries)     # jarque.bera.test()
library(strucchange) # efp(), sctest()
library(vars)        # Canada, VARselect(), VAR(), SVAR(), irf(), fevd(), vec2var()
options(digits = 4, width = 110)


# #####################################################################################
# PARTE A — A EQUAÇÃO DE SALÁRIOS DO REINO UNIDO
# #####################################################################################
# Teoria (PSS, eq. 29): barganha entre firmas e sindicatos. No longo prazo,
#   w = θ0 + θ1 Prod + θ2 UR + θ3 Wedge + θ4 Union
#   θ1 = 1  o salário acompanha a produtividade (participação do trabalho constante)
#   θ2 < 0  desemprego disciplina o salário
#   θ3      quem paga impostos e custo de vida: 0 = trabalhador; -1 = firma (resistência salarial)
#   θ4 > 0  poder de barganha
# w é o salário-produto; Wedge = ln(1+TE) + ln(1-TD) - ln(RPIX/PY), de modo que w + Wedge
# é o salário com encargos, líquido de imposto direto e a preços ao consumidor.

pss <- ts(coredata(PSS2001), start = c(1970, 1), frequency = 4)   # 1970T1-1997T4, T = 112
series <- c("w", "Prod", "UR", "Wedge", "Union")
INICIO <- c(1972, 1)     # amostra de estimação fixa (T = 104), como em PSS: modelos comparáveis

eq_salarios  <- w ~ Prod + UR + Wedge + Union | D7475 + D7579
eq_tendencia <- w ~ Prod + UR + Wedge + Union + trend(w) | D7475 + D7579


# =====================================================================================
# A.1 ORDEM DE INTEGRAÇÃO
# =====================================================================================
# PERGUNTA. Os choques em cada série são permanentes? O bounds test dispensa saber se cada
# série é I(0) ou I(1), mas não vale com série I(2): o que importa é o teste na DIFERENÇA.

plot(pss[, series], nc = 1, main = "Séries em nível", xlab = "")
plot(diff(pss[, series]), nc = 1, main = "Primeiras diferenças", xlab = "")

# ADF. H0: raiz unitária | H1: estacionária. Rejeita H0 se tau < valor crítico.
# Nível com constante e tendência; diferença com constante. Defasagens: BIC, máximo de Schwert.
k_max <- floor(12 * (nrow(pss) / 100)^0.25)
summary(ur.df(pss[, "w"], type = "trend", lags = k_max, selectlags = "BIC"))   # um caso por extenso

# KPSS. H0: estacionária | H1: raiz unitária. Rejeita H0 se a estatística > valor crítico.
raiz <- t(sapply(series, function(v) {
  nivel <- ur.df(pss[, v], type = "trend", lags = k_max, selectlags = "BIC")
  dif   <- ur.df(diff(pss[, v]), type = "drift", lags = k_max, selectlags = "BIC")
  c("ADF nível" = nivel@teststat[1, 1], "crít. 5%" = nivel@cval[1, "5pct"],
    "ADF dif."  = dif@teststat[1, 1],   "crít. 5% " = dif@cval[1, "5pct"],
    "KPSS nível" = ur.kpss(pss[, v], type = "tau", lags = "short")@teststat,
    "KPSS dif."  = ur.kpss(diff(pss[, v]), type = "mu", lags = "short")@teststat)
}))
round(raiz, 2)      # críticos de 5% do KPSS: 0,146 (nível, com tendência) e 0,463 (diferença)

# LEITURA. Salário real e produtividade: raiz unitária em nível, diferença estacionária.
# UR, Wedge e Union dão resultados mistos, como PSS relatam (p. 309). Dois cuidados com os dados:
# UR tem um salto em 1972T3 e Union é constante desde 1980T4 por construção (PSS, nota 22).
# A.1(c): com regressor I(2), a estatística sai do intervalo entre os dois limites e o UECM
# fica desbalanceado; por isso basta, e é preciso, descartar I(2).


# =====================================================================================
# A.2 ESPECIFICAÇÃO DO ARDL
# =====================================================================================
# PERGUNTA. Quantos trimestres de memória tem a negociação salarial? Defasagens de menos
# deixam autocorrelação e invalidam o bounds test; de mais, gastam as 104 observações.

# ---- Passo 1 (PSS, tabela I): ordem comum p, com e sem tendência ----------------------
# Breusch-Godfrey. H0: sem autocorrelação até a ordem indicada. Rejeita se p-valor < 0,05.
# PSS retiram as variações defasadas da produtividade: em níveis, ARDL(p, 1, p, p, p).
tabela_i <- t(sapply(1:7, function(p) {
  sem <- ardl(eq_salarios,  data = pss, order = c(p, 1, p, p, p), start = INICIO)
  com <- ardl(eq_tendencia, data = pss, order = c(p, 1, p, p, p), start = INICIO)
  c(p = p, AIC = AIC(sem), BIC = BIC(sem), "BG(1)" = bgtest(sem, order = 1)$p.value,
    "BG(4)" = bgtest(sem, order = 4)$p.value, "AIC tend." = AIC(com), "BIC tend." = BIC(com))
}))
round(tabela_i, 3)
# LEITURA. Sem tendência, AIC escolhe p = 6 e BIC p = 4; para p <= 3 há autocorrelação.

# ---- Passo 2 (PSS, p. 313): busca em grade sobre (p, q1, q2, q3, q4) -------------------
# A.2(b): grid = TRUE estima as (ORDEM_MAX + 1)^5 combinações e devolve o mínimo global;
# grid = FALSE parte da ordem comum e muda uma defasagem por vez, e pode parar em mínimo local.
if (BUSCA_COMPLETA) {
  busca <- auto_ardl(eq_salarios, data = pss, max_order = ORDEM_MAX, grid = TRUE,
                     selection = CRITERIO, start = INICIO)
  busca$top_orders[1:5, ]
  ORDEM_ARDL <- unlist(busca$best_order)
}
ardl_final <- ardl(eq_salarios, data = pss, order = ORDEM_ARDL, start = INICIO)
summary(ardl_final)

# A tendência linear acrescenta algo? H0: coeficiente da tendência = 0.
ardl_tendencia <- ardl(eq_tendencia, data = pss, order = ORDEM_ARDL, start = INICIO)
coeftest(ardl_tendencia)["trend(w)", ]

# ---- Passo 3: diagnóstico dos resíduos ------------------------------------------------
# Em todos os testes, rejeita-se H0 com p-valor < 0,05.
bgtest(ardl_final, order = 1)                 # H0: sem autocorrelação de ordem 1
bgtest(ardl_final, order = 4)                 # H0: sem autocorrelação até a ordem 4
bptest(ardl_final)                            # H0: homocedasticidade
jarque.bera.test(residuals(ardl_final))       # H0: normalidade
resettest(ardl_final)                         # H0: forma funcional correta
ardl_lm <- to_lm(ardl_final)                  # o mesmo modelo como lm, para o strucchange
cusum   <- efp(formula(ardl_lm), data = ardl_lm$model, type = "Rec-CUSUM")
sctest(cusum)                                 # H0: parâmetros estáveis
plot(cusum)

# LEITURA. Com o AIC, a grade devolve o ARDL(6, 0, 5, 4, 5) de PSS; a tendência não é
# significativa; não há autocorrelação até a ordem 4, que é o que o bounds test exige. O
# Breusch-Pagan rejeita homocedasticidade: por isso a A.4 e a A.5 trazem erros-padrão robustos.


# =====================================================================================
# A.3 BOUNDS TEST
# =====================================================================================
# PERGUNTA. Existe um salário de equilíbrio (uma relação de nível) entre as cinco variáveis?
# UECM:  Δw_t = c0 + π_y w_{t-1} + π_q' q_{t-1} + defasagens de Δw e Δq + dummies + u_t
uecm_final <- uecm(ardl_final)
summary(uecm_final)

# Teste F. H0: π_y = 0 e π_q = 0 (não há relação de nível) | H1: algum é diferente de zero.
# Teste t. H0: π_y = 0 | H1: π_y < 0.
# Regra: acima do limite I(1) (F) ou abaixo dele (t), rejeita; entre os limites, inconclusivo;
# aquém do limite I(0), não rejeita. Vale qualquer que seja a mistura de I(0) e I(1).
bounds_f_test(ardl_final, case = CASO, alpha = 0.05)
bounds_t_test(ardl_final, case = CASO, alpha = 0.05)

# Tabela II de PSS: a conclusão depende da ordem e da tendência.
tabela_ii <- t(sapply(4:6, function(p) {
  sem <- ardl(eq_salarios,  data = pss, order = c(p, 1, p, p, p), start = INICIO)
  com <- ardl(eq_tendencia, data = pss, order = c(p, 1, p, p, p), start = INICIO)
  c(p = p, "F IV" = bounds_f_test(com, case = 4)$statistic, "F V" = bounds_f_test(com, case = 5)$statistic,
    "t V" = bounds_t_test(com, case = 5)$statistic, "F III" = bounds_f_test(sem, case = 3)$statistic,
    "t III" = bounds_t_test(sem, case = 3)$statistic)
}))
colnames(tabela_ii) <- c("p", "F IV", "F V", "t V", "F III", "t III")
round(tabela_ii, 2)

# LEITURA. No caso III, F e t ficam além do limite I(1): rejeita-se a ausência de relação
# de nível sem precisar classificar os regressores. Com tendência (caso V), o teste t não
# rejeita; como a tendência não é significativa, o caso III é o de referência, como em PSS.


# =====================================================================================
# A.4 RELAÇÃO DE LONGO PRAZO E VELOCIDADE DE AJUSTE
# =====================================================================================
# PERGUNTA. Quanto do ganho de produtividade vai para o salário? Quem paga a cunha? Em
# quanto tempo o salário volta ao equilíbrio?

# (a) Multiplicadores de longo prazo, θ = -π_q / π_y, com erro-padrão pelo método delta.
longo_prazo <- multipliers(ardl_final, type = "lr")
longo_prazo
multipliers(ardl_final, type = "lr", vcov_matrix = vcovHC(ardl_final, type = "HC1"))   # robusto

# (b) Restrições da teoria. São lineares no UECM: θ1 = 1 equivale a π_Prod + π_y = 0, e
# θ3 = -1 equivale a π_Wedge - π_y = 0.
# H0: θ_Prod = 1 (participação do trabalho constante).
# H0: θ_Wedge = -1 (resistência salarial plena).  H0 conjunta: as duas.
nomes <- names(coef(uecm_final))
nivel <- function(v) grep(paste0("^(L\\(", v, ", 1\\)|", v, ")$"), nomes, value = TRUE)   # nome do termo em nível
R <- matrix(0, nrow = 2, ncol = length(nomes), dimnames = list(c("Prod = 1", "Wedge = -1"), nomes))
R["Prod = 1",   c(nivel("w"), nivel("Prod"))] <- 1
R["Wedge = -1", nivel("Wedge")] <- 1
R["Wedge = -1", nivel("w")]     <- -1
linearHypothesis(uecm_final, R["Prod = 1", , drop = FALSE])
linearHypothesis(uecm_final, R["Wedge = -1", , drop = FALSE])
linearHypothesis(uecm_final, R)

# (c) Modelo de correção de erros restrito e meia-vida do desequilíbrio.
recm_final <- recm(ardl_final, case = CASO)
summary(recm_final)
pi_y <- coef(recm_final)[["ect"]]
c("ajuste por trimestre" = pi_y, "meia-vida (trimestres)" = log(0.5) / log(1 + pi_y))

# Caminho até o longo prazo: efeito acumulado sobre w de um aumento permanente em cada variável.
dinamica <- multipliers(ardl_final, type = 20)
sapply(dinamica[c("Prod", "UR", "Wedge", "Union")], function(m) m$Interim[c(1, 5, 9, 21)])   # h = 0, 4, 8, 20

# LEITURA. Sinais como a barganha prevê: produtividade e sindicato elevam o salário de
# equilíbrio; desemprego e cunha o reduzem. Não se rejeita θ_Prod = 1 nem θ_Wedge = -1:
# o que a barganha fixa é a participação dos salários, líquida de impostos e a preços ao
# consumidor, que cai com o desemprego e sobe com o poder sindical (PSS, p. 313). O
# coeficiente de ajuste é negativo e menor que 1 em módulo: correção parcial e gradual.
# O t do termo de correção não tem distribuição padrão; a inferência é a do bounds test.


# =====================================================================================
# A.5 EXOGENEIDADE FRACA DOS REGRESSORES
# =====================================================================================
# PERGUNTA. Só o salário corrige o desequilíbrio? A equação única supõe que sim: o nível
# de w não entra nas equações dos regressores (PSS, p. 308). É o que separa a barganha da
# teoria do salário de eficiência, em que a produtividade reage ao nível do salário.

# (a) Termo de correção de erros: ECT = w - θ1 Prod - θ2 UR - θ3 Wedge - θ4 Union.
theta <- setNames(longo_prazo$Estimate, longo_prazo$Term)[series[-1]]
ect   <- pss[, "w"] - pss[, series[-1]] %*% theta
base  <- ts.union(pss, ect = ts(as.numeric(ect), start = c(1970, 1), frequency = 4))
colnames(base) <- c(colnames(pss), "ect")
plot(base[, "ect"], main = "Termo de correção de erros", xlab = "", ylab = "")

# (b) Equação marginal de cada regressor: Δq_t = λ ECT_{t-1} + defasagens de todas as Δ + dummies.
# H0: λ = 0 (o regressor não reage ao desequilíbrio: fracamente exógeno) | H1: λ ≠ 0.
marginal <- function(v) {
  defasagens <- paste(sprintf("L(d(%s), 1:%d)", series, K_MARGINAL), collapse = " + ")
  dynlm(as.formula(sprintf("d(%s) ~ L(ect, 1) + %s + D7475 + D7579", v, defasagens)), data = base, start = INICIO)
}
summary(marginal("Prod"))       # um caso por extenso: o teste que separa barganha de salário de eficiência
exogeneidade <- t(sapply(series[-1], function(v) {
  m <- marginal(v)
  c(lambda = coef(m)[["L(ect, 1)"]], "p (MQO)" = coeftest(m)["L(ect, 1)", 4],
    "p (HC1)" = coeftest(m, vcov. = vcovHC(m, type = "HC1"))["L(ect, 1)", 4])
}))
round(exogeneidade, 3)

# LEITURA. UR e Union não reagem ao desequilíbrio. Wedge e Prod reagem (p < 0,05): a
# hipótese mantida por PSS fica em dúvida para os dois. A rejeição de Prod é sensível a
# K_MARGINAL (some com 2, 4 ou 5 defasagens); a de Wedge é mais firme. Faz sentido econômico: a cunha
# contém preços ao consumidor, e salários afetam preços; e produtividade que sobe quando o
# salário está acima do equilíbrio é o que a teoria do salário de eficiência prevê.
# (c)-(d) Consequência: os limites do bounds test e os erros-padrão de θ deixam de valer como
# tabelados, e π_y mede só a parte do ajuste feita pelo salário. O caminho adequado é o
# sistema: Johansen e VECM, com a exogeneidade fraca testada como restrição em α.


# #####################################################################################
# PARTE B — O MERCADO DE TRABALHO CANADENSE
# #####################################################################################
data(Canada)
Canada <- Canada[, c("prod", "e", "U", "rw")]    # ordem de Breitung et al., e a da questão B.3
# prod, e, rw: 100 x log (1 unidade = 1%). U: taxa em pontos percentuais. 1980T1-2000T4.
# A Parte B segue os scripts de aula (codigos_VECM.R, codigos_VAR.R, codigos_SVAR.R):
# mesmas chamadas, mesmos nomes de objeto, mesma ordem dos passos.


# =====================================================================================
# B.1 ESPECIFICAÇÃO
# =====================================================================================
# PERGUNTA. VAR em nível, VAR em diferenças ou VECM? Depende de as séries serem I(1) e de
# haver uma relação de equilíbrio entre elas.
plot(Canada, nc = 2, main = "Canadá: séries em nível", xlab = "")

# (a) Passo 1 do script do VECM: ordem de integração (ADF). H0: raiz unitária.
#     Nível: com tendência para prod, e, rw; com constante para U.
#     Diferença: com constante (U: sem termos determinísticos).
#     Defasagens como em Pfaff (2008), tab. 8.12. Compare tau com os valores críticos.
summary(ur.df(Canada[, "prod"],       type = "trend", lags = 2))
summary(ur.df(diff(Canada[, "prod"]), type = "drift", lags = 1))

summary(ur.df(Canada[, "e"],          type = "trend", lags = 2))
summary(ur.df(diff(Canada[, "e"]),    type = "drift", lags = 1))

summary(ur.df(Canada[, "U"],          type = "drift", lags = 1))
summary(ur.df(diff(Canada[, "U"]),    type = "none",  lags = 0))

summary(ur.df(Canada[, "rw"],         type = "trend", lags = 4))
summary(ur.df(diff(Canada[, "rw"]),   type = "drift", lags = 3))
# LEITURA. Nenhuma série rejeita em nível. Nas diferenças, prod, e e U rejeitam a 5%; rw
# rejeita a 10% com 3 defasagens e a 1% com 0. As quatro são tratadas como I(1).

# (b) Passo 2: ordem do VAR em nível. O VECM com K defasagens em nível tem K - 1 em diferença.
sel <- VARselect(Canada, lag.max = 8, type = "both")
sel$selection          # Pfaff, tab. 8.13: SC -> 1, HQ -> 2, AIC -> 3

# Diagnóstico rápido das candidatas. H0: resíduos sem autocorrelação.
var2 <- VAR(Canada, p = 2, type = "both")
var3 <- VAR(Canada, p = 3, type = "both")
serial.test(var2, lags.pt = 16, type = "PT.adjusted")
serial.test(var3, lags.pt = 16, type = "PT.adjusted")
# Além do script: Breusch-Godfrey e Edgerton-Shukur, que olham para as 4 primeiras defasagens.
sapply(1:4, function(p) {
  v <- VAR(Canada, p = p, type = "both")
  c(p = p, "BG(4)" = unname(serial.test(v, lags.bg = 4, type = "BG")$serial$p.value),
    "ES(4)" = unname(serial.test(v, lags.bg = 4, type = "ES")$serial$p.value))
})
K <- K_VAR             # Breitung et al. usam K = 3 na análise de cointegração

# Passo 3: posto de cointegração (Johansen).
#   Traço. H0: posto <= r | H1: posto > r.  Autovalor máximo. H0: posto = r | H1: posto = r + 1.
#   Testes sequenciais: r = 0, r <= 1, ...; pare no primeiro não rejeitado.
#   ecdet = "trend": tendência restrita ao espaço de cointegração
#   spec  = "transitory": Delta y_t = Pi y_{t-1} + sum Gamma_i Delta y_{t-i}
jo_trace <- ca.jo(Canada, type = "trace", ecdet = ECDET, K = K, spec = "transitory")
summary(jo_trace)

jo_eigen <- ca.jo(Canada, type = "eigen", ecdet = ECDET, K = K, spec = "transitory")
summary(jo_eigen)
r <- POSTO
# LEITURA. SC, HQ e AIC indicam 1, 2 e 3 defasagens; o Portmanteau aceita 2 e 3, e só com 3
# BG e ES também não acusam autocorrelação. Com K = 3 e tendência restrita, traço e
# autovalor máximo concordam: r = 1.

# (c) VAR(p) padrão, pelos passos 2 a 4 do script do VAR: seleção, estimação, diagnóstico.
p <- sel$selection[["SC(n)"]]   # critério parcimonioso; compare com AIC/HQ e confirme no diagnóstico
arch.test(VAR(Canada, p = p, type = "both"), lags.multi = 5)$arch.mul   # p = 1 não passa
p   <- K_VAR
mod <- VAR(Canada, p = p, type = "both")
summary(mod)

roots(mod)                                   # módulos dos autovalores de F; todos < 1: VAR estável
serial.test(mod, lags.pt = 16, type = "PT.adjusted")   # H0: sem autocorrelação
normality.test(mod, multivariate.only = FALSE)         # H0: normalidade
arch.test(mod, lags.multi = 5, multivariate.only = FALSE)   # H0: sem efeito ARCH
# Correlação contemporânea dos resíduos: é ela que impede interpretar choques em u_t como
# "ceteris paribus" -> motivação para o SVAR
round(cor(resid(mod)), 2)
# LEITURA. Todos os módulos são menores que 1, o maior perto de 0,96: o VAR estimado é
# estável (tem representação VMA infinita), mas muito persistente, como se espera de séries
# I(1) estimadas em nível. Os resíduos passam nos três testes.
# (d) Autocorrelação torna o MQO inconsistente e invalida o bootstrap dos resíduos;
# heterocedasticidade deixa os intervalos estreitos demais; não normalidade afeta pouco o
# bootstrap, que reamostra da distribuição empírica.


# =====================================================================================
# B.2 VECM E CAUSALIDADE DE GRANGER
# =====================================================================================
# PERGUNTA. Qual é a relação de equilíbrio, quem se ajusta a ela e quem antecipa quem?
# Δx_t = α β' x_{t-1} + Γ1 Δx_{t-1} + ... + u_t.

# Passo 4 do script do VECM: estimação restrita a r = 1.
#   beta  : vetor de cointegração (normalizado na 1a variável, prod)
#   alpha : velocidades de ajuste (coeficientes de ect1 em cada equação)
#   Gamma : dinâmica de curto prazo (Delta y defasados)
vecm <- cajorls(jo_trace, r = r)

round(vecm$beta, 4)          # relação de longo prazo
summary(vecm$rlm)            # alpha (linha ect1) e Gamma, equação por equação

# Matriz de longo prazo Pi = alpha beta'
alpha <- coef(vecm$rlm)["ect1", ]
round(alpha, 4)
round(alpha %*% t(vecm$beta), 4)

# Termo de correção de erro. Deve parecer estacionário.
ect <- Canada %*% vecm$beta[1:4, ] +
       vecm$beta["trend.l1", ] * seq_len(nrow(Canada))
plot.ts(ect, main = "Relação de cointegração (ECT)")

# (a) Passo 4.1: o vetor lido como equação de salários. Com r = 1, beta é único a menos de
#     escala; reestimamos com rw na 1a posição (Pfaff, R code 8.13).
jo_rw   <- ca.jo(Canada[, c("rw", "prod", "e", "U")], type = "trace",
                 ecdet = ECDET, K = K, spec = "transitory")
vecm_rw <- cajorls(jo_rw, r = r)

beta_rw  <- vecm_rw$beta
alpha_rw <- coef(vecm_rw$rlm)[1, ]       # 1a linha = coeficientes de ect1

round(beta_rw, 3)            # vetor de cointegração normalizado em rw
# Além do script: exclusão de cada variável do vetor. H0: β_i = 0. LR, qui-quadrado(r).
sapply(2:nrow(beta_rw), function(i) blrtest(jo_rw, H = diag(nrow(beta_rw))[, -i], r = r)@pval[1])

# (b) α: a linha ect1 de cada equação (com t). H0: α_i = 0 (a variável não reage ao desequilíbrio).
summary(vecm_rw$rlm)
t(sapply(summary(vecm_rw$rlm), function(eq) coef(eq)["ect1", ]))

# (c) Causalidade de Granger. No script do VAR: causality(mod, cause = ...), usual e robusta.
#     causality() não aceita o VECM; os testes saem das regressões de cajorls()$rlm.
#   curto prazo. H0: os coeficientes das defasagens de Δz na equação de Δy são nulos (F).
#   longo prazo. H0: α_y = 0, o coeficiente de ect1 na equação de Δy (t).
equacao <- function(y) lm(y ~ . - 1, data = data.frame(
  y = model.response(model.frame(vecm_rw$rlm))[, paste0(y, ".d")], model.matrix(vecm_rw$rlm)))
granger <- function(z, y) {
  eq <- equacao(y)
  h0 <- paste0(z, ".dl", 1:(K - 1), " = 0")
  curto  <- linearHypothesis(eq, h0)
  robusto <- linearHypothesis(eq, h0, white.adjust = "hc1")     # por causa de eventual ARCH
  c("F curto" = curto$F[2], "p curto" = curto$`Pr(>F)`[2], "p curto (HC)" = robusto$`Pr(>F)`[2],
    "t longo" = coef(summary(eq))["ect1", "t value"], "p longo" = coef(summary(eq))["ect1", "Pr(>|t|)"])
}
causalidade <- rbind("e -> U" = granger("e", "U"), "U -> e" = granger("U", "e"),
                     "prod -> rw" = granger("prod", "rw"), "rw -> prod" = granger("rw", "prod"))
round(causalidade, 3)

# LEITURA. Como beta'y_t ~ I(0), a relação de longo prazo é
#   rw = -0.545 prod + 0.013 e - 1.727 U + 0.709 trend + ECT
# U tem o sinal esperado (desemprego reduz salário) e prod o contrário, mas só a tendência é
# individualmente significativa no vetor. O ajuste ao desequilíbrio ocorre pelo salário real:
# leitura de "equação de salários". No curto prazo, o emprego antecipa o desemprego e não o
# contrário; no longo prazo, o salário reage ao desequilíbrio e a produtividade não.
# (d) α_y = 0 é a própria definição de exogeneidade fraca de y para β: a equação de Δy não
# traz informação sobre a relação de longo prazo.

# Passo 5 do script do VECM: VECM -> VAR em nível (impondo r = 1) e diagnóstico.
var_vecm <- vec2var(jo_trace, r = r)
serial.test(var_vecm, lags.pt = 16, type = "PT.adjusted")
normality.test(var_vecm)
arch.test(var_vecm, lags.multi = 5)

# Passo 6: previsão. Usa só a forma reduzida; não requer identificação.
prev <- predict(var_vecm, n.ahead = 8, ci = 0.95)
fanchart(prev)


# =====================================================================================
# B.3 IDENTIFICAÇÃO RECURSIVA
# =====================================================================================
# PERGUNTA. Quem reage a quem dentro do trimestre?
# Modelo A do script do SVAR:  A u_t = e_t,  E(e_t e_t') = I  ->  Sigma_u = A^{-1} (A^{-1})'.
# Notação da lista:  B x_t = ... + ε_t, Var(ε) = D, B com diagonal unitária.
#   B = diag(a_ii)^{-1} A   e   D = diag(1 / a_ii^2).
# (a) Sigma_u tem K(K+1)/2 = 10 elementos distintos; A tem 16. Faltam 6 restrições.
#     A diagonal de A fica LIVRE (NA): determina o desvio-padrão de cada choque.
# (b) A ordenação (prod, e, U, rw) zera o triângulo superior: exatamente 6 zeros.
#     Esquema recursivo: a condição de ordem basta.

# Ponto de partida: os choques da forma reduzida são correlacionados
round(cor(resid(mod)), 2)

# Matriz de restrições. NA = parâmetro a estimar; 0 = restrição
A_mat <- matrix(NA, nrow = 4, ncol = 4,
                dimnames = list(colnames(Canada), colnames(Canada)))
A_mat[1, 2] <- 0   # prod não afetado por e
A_mat[1, 3] <- 0   # prod não afetado por U
A_mat[1, 4] <- 0   # prod não afetado por rw
A_mat[2, 3] <- 0   # e    não afetado por U
A_mat[2, 4] <- 0   # e    não afetado por rw
A_mat[3, 4] <- 0   # U    não afetado por rw
A_mat

# (c) Estimação (máxima verossimilhança, otimização direta). O modelo é exatamente
#     identificado: o vars avisa que o teste LR de sobreidentificação não se aplica.
#     Valores iniciais: A0 diagonal (1 / desvio-padrão dos resíduos). A ordem do vetor
#     'start' é a das posições NA de A_mat (coluna a coluna).
A0    <- diag(1 / sqrt(diag(summary(mod)$covres)))
start <- A0[is.na(A_mat)]

svar <- SVAR(mod, estmethod = "direct", Amat = A_mat, start = start,
             hessian = TRUE, method = "BFGS")
svar

# Da A do script para a B da lista. Efeito contemporâneo de j sobre i: -b_ij.
A_hat <- svar$A
B_hat <- diag(1 / diag(A_hat)) %*% A_hat
D_hat <- diag(1 / diag(A_hat)^2)
dimnames(B_hat) <- dimnames(D_hat) <- dimnames(A_hat)
round(B_hat, 3)
round(-A_hat / svar$Ase, 2)       # estatísticas t (H0: a_ij = 0, o mesmo que b_ij = 0)

# (d) As três matrizes de covariância.
Sigma_hat <- summary(mod)$covres                                # (i) forma reduzida
Sigma_imp <- solve(B_hat) %*% D_hat %*% t(solve(B_hat))         # (ii) implícita no modelo
round(Sigma_hat, 4); round(Sigma_imp, 4); round(D_hat, 4)       # (iii) D: choques estruturais

# LEITURA. No trimestre, 1% a mais de emprego vem com cerca de 0,6 ponto a menos de
# desemprego; o efeito direto da produtividade sobre o desemprego não se distingue de zero.
# (i) e (ii) coincidem porque o modelo é exatamente identificado: 10 parâmetros para 10
# momentos. (i) não é diagonal, e um choque em um resíduo não tem interpretação; (iii) é
# diagonal, o que permite mover um choque de cada vez e repartir a variância sem termos cruzados.


# =====================================================================================
# B.4 FUNÇÕES IMPULSO-RESPOSTA
# =====================================================================================
# PERGUNTA. Como o desemprego reage a um choque de tecnologia e a um de demanda por trabalho?
# Passo 4 do script do SVAR. Choque de 1 desvio-padrão em e_j. IC por bootstrap residual i.i.d.
set.seed(SEMENTE)
irf_svar <- irf(svar, n.ahead = HORIZONTE, boot = TRUE, runs = REPLICACOES, ci = CONFIANCA)
plot(irf_svar)

# (a) Magnitude: um desvio-padrão. No impacto, as respostas são A^{-1} (= B^{-1} D^{1/2}).
round(t(sapply(irf_svar$irf, function(m) m[1, ])), 3)
round(t(solve(svar$A)), 3)

# (b) Exemplo de leitura: resposta das quatro variáveis a um choque no emprego
irf(svar, impulse = "e", n.ahead = 8, boot = FALSE)
# Resposta do desemprego, com os limites do intervalo.
h <- c(0, 1, 2, 4, 8, 12, 20, 40)
h <- h[h <= HORIZONTE]
round(cbind(h, "prod -> U" = irf_svar$irf$prod[h + 1, "U"], inf = irf_svar$Lower$prod[h + 1, "U"],
            sup = irf_svar$Upper$prod[h + 1, "U"], "e -> U" = irf_svar$irf$e[h + 1, "U"],
            inf = irf_svar$Lower$e[h + 1, "U"], sup = irf_svar$Upper$e[h + 1, "U"]), 3)

# LEITURA. Um choque positivo de emprego reduz o desemprego já no trimestre, com efeito
# máximo em cerca de meio ano e distinto de zero por um ano. Um choque de produtividade não
# move o desemprego no impacto; depois o reduz, com pico por volta de dois anos.


# =====================================================================================
# B.5 DECOMPOSIÇÃO DA VARIÂNCIA E ROBUSTEZ À ORDENAÇÃO
# =====================================================================================
# PERGUNTA. De onde vem a incerteza sobre o desemprego? A resposta depende da ordenação?
# (a) Passo 5 do script do SVAR: FEVD, a parcela (%) da variância do erro de previsão
#     devida a cada choque.
fevd_svar <- fevd(svar, n.ahead = HORIZONTE)
plot(fevd_svar)
hf <- c(1, 4, 8, 20, 40)
hf <- hf[hf <= HORIZONTE]
lapply(fevd_svar, function(m) round(100 * m[hf, ], 1))

# (c) Passo 6: identificação recursiva (Cholesky). irf()/fevd() aplicados ao VAR com
#     ortho = TRUE usam Cholesky na ordem das colunas. Na ordem da lista, é o próprio SVAR:
fevd_chol <- fevd(mod, n.ahead = HORIZONTE)
max(abs(fevd_chol$U - fevd_svar$U))
#     Outra ordenação: emprego e desemprego trocados. É a troca que importa, porque só os
#     resíduos desse par têm correlação alta.
mod_troca <- VAR(Canada[, c("prod", "U", "e", "rw")], p = p, type = "both")
round(100 * fevd(mod_troca, n.ahead = HORIZONTE)$U[hf, colnames(Canada)], 1)
set.seed(SEMENTE)
irf_var_chol <- irf(mod_troca, impulse = c("e", "U"), response = c("e", "U"), n.ahead = HORIZONTE,
                    ortho = TRUE, boot = TRUE, runs = REPLICACOES, ci = CONFIANCA)
plot(irf_var_chol)

# LEITURA. (b) No curto prazo, quase toda a variância do desemprego vem do bloco
# emprego-desemprego; em dez anos, produtividade e salário real respondem por mais da metade.
# (c) A troca redistribui a variância dentro do bloco (do choque de emprego para o de
# desemprego) e deixa iguais as parcelas e as respostas dos choques de produtividade e de
# salário, que continuam em primeiro e em último lugar na ordem.

sessionInfo()
