# =====================================================================================
# Lista 02 — Parte B: VAR, VECM e SVAR. O mercado de trabalho canadense
# Econometria II, PPGEco/UFES, 2026
#
# Dados: vars::Canada (OCDE), trimestral, 1980T1-2000T4 (84 obs.).
#   prod: produtividade do trabalho (100 x log)   e: emprego (100 x log)
#   U: taxa de desemprego (%)                     rw: salário real (100 x log)
# Referências: Breitung, Brüggemann e Lütkepohl (2004); Pfaff (2008, seção 8.3).
#
# Roteiro (segue os scripts de aula codigos_VAR.R, codigos_VECM.R e codigos_SVAR.R):
#   B.1 Ordem de integração, Johansen, VAR(p), autovalores e diagnóstico
#   B.2 VECM: beta, alpha e causalidade de Granger de curto e de longo prazo
#   B.3 SVAR com identificação recursiva na ordem (prod, e, U, rw)
#   B.4 Funções impulso-resposta estruturais com bootstrap
#   B.5 Decomposição da variância e robustez à ordenação
#
# ESCOLHAS FEITAS (o enunciado não as fixa) e a justificativa de cada uma:
#   - Raiz unitária: ADF (BIC, máximo de Schwert), PP e KPSS; tendência no nível de prod,
#     e e rw (crescem), só constante em U (taxa, sem tendência).
#   - Ordem do VAR em nível: p = 3. SC indica 1, HQ indica 2, AIC e FPE indicam 3; só com
#     p = 3 os resíduos passam nos testes de autocorrelação (Breusch-Godfrey e
#     Edgerton-Shukur). Com T = 84, autocorrelação residual é mais grave que 16 parâmetros
#     a mais por defasagem.
#   - Termos determinísticos: constante irrestrita e tendência linear RESTRITA à relação de
#     cointegração (ecdet = "trend"): três das quatro séries têm tendência, e a relação de
#     longo prazo entre elas pode ser estacionária só em torno de uma tendência. O teste LR
#     confirma que a tendência não pode ser excluída do vetor.
#   - Bootstrap das IRF: 1000 replicações, intervalo percentil de 95%, semente fixa.
#   - Horizonte: 40 trimestres (10 anos), porque o sistema é muito persistente.
# =====================================================================================
source(file.path(local({ a <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE))
  if (length(a)) dirname(normalizePath(a)) else if (file.exists("00_configuracao.R")) "." else "lista02" }),
  "00_configuracao.R"))

data(Canada)
VARS <- c("prod", "e", "U", "rw")              # a ordenação da Questão B.3
X <- Canada[, VARS]
B <- list(T_total = nrow(X))

figura("b1_series", {
  par(mfrow = c(2, 4), mar = c(2.4, 2.8, 2.2, 0.6))
  for (v in VARS) plot(X[, v], main = v, xlab = "", ylab = "", col = COR[["azul"]], lwd = 1.4)
  for (v in VARS) { plot(diff(X[, v]), main = paste0("d(", v, ")"), xlab = "", ylab = "",
                         col = COR[["ciano"]], lwd = 1.1); abline(h = 0, lty = 2) }
}, largura = 11, altura = 5)


# =====================================================================================
# B.1 Especificação
# =====================================================================================
## ---- (a) Ordem de integração ---------------------------------------------------------
# ADF e PP: H0 raiz unitária. KPSS: H0 estacionária. Ver 00_configuracao.R.
TEND <- c(prod = TRUE, e = TRUE, U = FALSE, rw = TRUE)
tab_raiz <- do.call(rbind, lapply(VARS, function(v) bateria_raiz(X[, v], v, TEND[[v]])))
print(tab_raiz, digits = 3, row.names = FALSE); salvar_tabela(tab_raiz, "b1_raiz_unitaria")
B$tab_raiz <- tab_raiz; B$pmax <- schwert(nrow(X))

# Conferência com as defasagens fixas de Pfaff (2008, tab. 8.12), usadas no script de aula.
pfaff <- function(x, tipo, k) { r <- ur.df(x, type = tipo, lags = k); c(r@teststat[1, 1], r@cval[1, "5pct"]) }
tab_pfaff <- data.frame(
  serie = rep(VARS, each = 2), transf = rep(c("nível", "diferença"), 4),
  determ = c("tendência", "constante", "tendência", "constante", "constante", "nenhum", "tendência", "constante"),
  defasagens = c(2, 1, 2, 1, 1, 0, 4, 3),
  rbind(pfaff(X[, "prod"], "trend", 2), pfaff(diff(X[, "prod"]), "drift", 1),
        pfaff(X[, "e"], "trend", 2),    pfaff(diff(X[, "e"]), "drift", 1),
        pfaff(X[, "U"], "drift", 1),    pfaff(diff(X[, "U"]), "none", 0),
        pfaff(X[, "rw"], "trend", 4),   pfaff(diff(X[, "rw"]), "drift", 3)))
names(tab_pfaff)[5:6] <- c("tau", "critico_5")
tab_pfaff$decisao <- ifelse(tab_pfaff$tau < tab_pfaff$critico_5, "rejeita H0", "não rejeita H0")
print(tab_pfaff, digits = 3, row.names = FALSE); B$tab_pfaff <- tab_pfaff

## ---- (b) Ordem do VAR em nível e teste de Johansen ------------------------------------
sel <- VARselect(X, lag.max = 8, type = "both")
sel$selection
B$sel <- sel$selection; B$sel_crit <- sel$criteria[, 1:5]

# Autocorrelação residual das candidatas (o critério de desempate)
diag_p <- do.call(rbind, lapply(1:4, function(p) {
  v <- VAR(X, p = p, type = "both")
  data.frame(p = p,
             portmanteau_16 = serial.test(v, lags.pt = 16, type = "PT.adjusted")$serial$p.value,
             bg_4 = serial.test(v, lags.bg = 4, type = "BG")$serial$p.value,
             es_4 = serial.test(v, lags.bg = 4, type = "ES")$serial$p.value)
}))
print(diag_p, digits = 3, row.names = FALSE); B$diag_p <- diag_p
P <- 3                                          # ordem do VAR em nível (K no ca.jo)

# Johansen. spec = "transitory": d(x)_t = Pi x_{t-1} + sum Gamma_i d(x)_{t-i} + ...
#   Traço:      H0: posto <= r   contra H1: posto > r (até n).
#   Autovalor:  H0: posto  = r   contra H1: posto = r + 1.
# Testes sequenciais a partir de r = 0; o posto é o primeiro r NÃO rejeitado.
jo_tr <- ca.jo(X, type = "trace", ecdet = "trend", K = P, spec = "transitory")
jo_ei <- ca.jo(X, type = "eigen", ecdet = "trend", K = P, spec = "transitory")
summary(jo_tr); summary(jo_ei)
tab_jo <- function(j, nome) { o <- nrow(j@cval):1
  data.frame(teste = nome, h0 = c("r = 0", "r <= 1", "r <= 2", "r <= 3"), estatistica = j@teststat[o],
             c10 = j@cval[o, 1], c5 = j@cval[o, 2], c1 = j@cval[o, 3],
             decisao_5 = ifelse(j@teststat[o] > j@cval[o, 2], "rejeita H0", "não rejeita H0")) }
tab_johansen <- rbind(tab_jo(jo_tr, "traço"), tab_jo(jo_ei, "autovalor máximo"))
print(tab_johansen, digits = 3, row.names = FALSE); salvar_tabela(tab_johansen, "b1_johansen")
posto <- function(j) { o <- nrow(j@cval):1; which(j@teststat[o] <= j@cval[o, 2])[1] - 1 }
B$tab_johansen <- tab_johansen; B$r_traco <- posto(jo_tr); B$r_eigen <- posto(jo_ei); B$lambda <- jo_tr@lambda
R <- 1

# Robustez do posto a K e aos termos determinísticos
rob <- expand.grid(K = 2:4, ecdet = c("trend", "const"), stringsAsFactors = FALSE)
rob$r_traco <- mapply(function(K, ec) posto(ca.jo(X, type = "trace", ecdet = ec, K = K, spec = "transitory")), rob$K, rob$ecdet)
rob$r_eigen <- mapply(function(K, ec) posto(ca.jo(X, type = "eigen", ecdet = ec, K = K, spec = "transitory")), rob$K, rob$ecdet)
print(rob, row.names = FALSE); B$rob_johansen <- rob

# A tendência pode sair do vetor de cointegração? LR com H0: coeficiente da tendência = 0.
lr_tend <- blrtest(jo_tr, H = rbind(diag(4), 0), r = R)
B$lr_tend <- c(estat = lr_tend@teststat, p = lr_tend@pval[1])

## ---- (c) VAR(p) padrão, autovalores e diagnóstico --------------------------------------
var_p <- VAR(X, p = P, type = "both")
summary(var_p)
# Módulos dos autovalores da matriz companheira F. O VAR é estável (tem representação
# VMA(infinito) com coeficientes que somem) se todos forem menores que 1.
B$raizes <- roots(var_p); print(round(B$raizes, 3))

st_pt <- serial.test(var_p, lags.pt = 16, type = "PT.adjusted")
st_bg <- serial.test(var_p, lags.bg = 4, type = "BG")
st_es <- serial.test(var_p, lags.bg = 4, type = "ES")
nt <- normality.test(var_p, multivariate.only = FALSE)
at <- arch.test(var_p, lags.multi = 5, lags.single = 4, multivariate.only = FALSE)
tab_diag <- data.frame(
  teste = c("Portmanteau ajustado (16 defasagens)", "Breusch-Godfrey LM (4)", "Edgerton-Shukur F (4)",
            "Jarque-Bera multivariado", "  assimetria", "  curtose", "ARCH-LM multivariado (5)"),
  h0 = c(rep("sem autocorrelação", 3), "normalidade", "assimetria = 0", "curtose = 3", "homocedasticidade"),
  estatistica = c(st_pt$serial$statistic, st_bg$serial$statistic, st_es$serial$statistic, nt$jb.mul$JB$statistic,
                  nt$jb.mul$Skewness$statistic, nt$jb.mul$Kurtosis$statistic, at$arch.mul$statistic),
  p = c(st_pt$serial$p.value, st_bg$serial$p.value, st_es$serial$p.value, nt$jb.mul$JB$p.value,
        nt$jb.mul$Skewness$p.value, nt$jb.mul$Kurtosis$p.value, at$arch.mul$p.value))
tab_diag$decisao <- ifelse(tab_diag$p < 0.05, "rejeita H0", "não rejeita H0")
tab_diag_uni <- data.frame(equacao = VARS,
                           jb_p = sapply(nt$jb.uni, function(z) z$p.value),
                           arch_p = sapply(at$arch.uni, function(z) z$p.value))
print(tab_diag, digits = 3, row.names = FALSE); print(tab_diag_uni, digits = 3, row.names = FALSE)
salvar_tabela(tab_diag, "b1_diagnostico_var")
B$tab_diag <- tab_diag; B$tab_diag_uni <- tab_diag_uni; B$p <- P


# =====================================================================================
# B.2 VECM e causalidade de Granger
# =====================================================================================
## ---- (a) beta normalizado ---------------------------------------------------------------
# Com r = 1 o vetor é único a menos de escala. Normalizamos no salário real (rw na primeira
# posição), para ler a relação como uma equação de salários, como no script de aula.
ORD_RW <- c("rw", "prod", "e", "U")
jo_rw <- ca.jo(X[, ORD_RW], type = "trace", ecdet = "trend", K = P, spec = "transitory")
vecm  <- cajorls(jo_rw, r = R)
beta  <- vecm$beta[, 1]
round(beta, 4)
B$beta <- beta
# Na normalização em prod (a ordem da lista), para comparar com Pfaff (2008):
B$beta_prod <- cajorls(jo_tr, r = R)$beta[, 1]

# ECT_t = beta' (x_t, t): deve parecer estacionário
ect <- ts(as.numeric(X[, ORD_RW] %*% beta[1:4]) + beta[5] * seq_len(nrow(X)), start = start(X), frequency = 4)
figura("b2_ect", {
  plot(ect - mean(ect), col = COR[["azul"]], lwd = 1.5, xlab = "", ylab = "",
       main = "Relação de cointegração (ECT, centrado), normalizada em rw"); abline(h = 0, lty = 2)
}, largura = 8, altura = 3.6)

## ---- (b) alpha e estatísticas t ----------------------------------------------------------
# Uma regressão por equação, com os mesmos regressores do cajorls: ect1, constante e
# duas defasagens de cada diferença. Com r = 1 e beta superconsistente, o t de alpha é
# assintoticamente normal.
MM  <- as.data.frame(model.matrix(vecm$rlm)); YY <- model.response(model.frame(vecm$rlm))
eqs <- lapply(setNames(ORD_RW, ORD_RW), function(v) {
  d <- cbind(y = YY[, paste0(v, ".d")], MM); lm(y ~ . - 1, data = d) })
tab_alpha <- do.call(rbind, lapply(ORD_RW, function(v) {
  ct <- coef(summary(eqs[[v]]))["ect1", ]
  data.frame(equacao = paste0("d(", v, ")"), alpha = ct[[1]], ep = ct[[2]], t = ct[[3]], p = ct[[4]]) }))
tab_alpha$decisao_5 <- ifelse(tab_alpha$p < 0.05, "corrige (rejeita H0)", "não corrige")
print(tab_alpha, digits = 3, row.names = FALSE); salvar_tabela(tab_alpha, "b2_alpha")
B$tab_alpha <- tab_alpha

# Conferência pelo sistema: LR de Johansen para H0: alpha_i = 0 (exogeneidade fraca de i).
B$lr_alpha <- do.call(rbind, lapply(1:4, function(i) {
  t <- alrtest(jo_rw, A = diag(4)[, -i], r = R)
  data.frame(variavel = ORD_RW[i], LR = t@teststat, p = t@pval[1]) }))
print(B$lr_alpha, digits = 3, row.names = FALSE)

## ---- (c) Causalidade de Granger no VECM --------------------------------------------------
# Equação de d(y):  d(y)_t = alpha_y ECT_{t-1} + c + sum_{i=1}^{2} (... + g_i d(z)_{t-i} + ...) + u_t
#  (i)  curto prazo: H0: g_1 = g_2 = 0 (as defasagens de d(z) não ajudam a prever d(y)). Teste F.
#  (ii) longo prazo: H0: alpha_y = 0 (y não reage ao desequilíbrio). Teste t.
#       O ECT contém z; se alpha_y != 0, o nível de z antecipa y pelo canal de longo prazo.
#  (iii) conjunto (não causalidade "forte"): H0: g_1 = g_2 = alpha_y = 0.
pares <- list(c("e", "U"), c("U", "e"), c("prod", "rw"), c("rw", "prod"))     # z -> y
tab_caus <- do.call(rbind, lapply(pares, function(par) {
  z <- par[1]; y <- par[2]; eq <- eqs[[y]]
  # matriz de restrições: uma linha por coeficiente testado (1 na coluna do coeficiente)
  restr <- function(nomes) { L <- matrix(0, length(nomes), length(coef(eq)), dimnames = list(nomes, names(coef(eq))))
    L[cbind(nomes, nomes)] <- 1; L }
  hz <- paste0(z, ".dl", 1:(P - 1))
  cp <- car::linearHypothesis(eq, restr(hz)); lp <- coef(summary(eq))["ect1", ]
  cj <- car::linearHypothesis(eq, restr(c(hz, "ect1")))
  data.frame(par = paste(z, "->", y), F_curto = cp$F[2], p_curto = cp$`Pr(>F)`[2],
             t_longo = lp[[3]], p_longo = lp[[4]], F_conjunto = cj$F[2], p_conjunto = cj$`Pr(>F)`[2]) }))
print(tab_caus, digits = 3, row.names = FALSE); salvar_tabela(tab_caus, "b2_causalidade")
B$tab_caus <- tab_caus


# =====================================================================================
# B.3 Identificação recursiva
# =====================================================================================
# Notação da lista: B x_t = Gamma_0 + sum Gamma_i x_{t-i} + eps_t, B com diagonal unitária,
# E(eps eps') = D diagonal. Forma reduzida: e_t = B^{-1} eps_t, Sigma = B^{-1} D (B^{-1})'.
# No vars isso é o modelo AB: A e_t = B* u_t, com Var(u) = I. Logo:
#   B (lista) = A (vars), triangular inferior com 1 na diagonal;
#   D (lista) = (B* do vars)^2, com B* diagonal: os desvios-padrão dos choques estruturais.
Amat <- diag(4); Amat[lower.tri(Amat)] <- NA
Bmat <- diag(NA_real_, 4)
dimnames(Amat) <- dimnames(Bmat) <- list(VARS, VARS)
Amat
svar <- SVAR(var_p, Amat = Amat, Bmat = Bmat, estmethod = "scoring", max.iter = 1000)
B_hat <- svar$A; D_hat <- svar$B %*% t(svar$B)
dimnames(B_hat) <- dimnames(D_hat) <- list(VARS, VARS)
round(B_hat, 4); round(svar$Ase, 4)

## ---- (d) Três matrizes de covariância -----------------------------------------------------
# Sigma da forma reduzida com correção de graus de liberdade (divide por T - np - 2 = 67),
# que é a que o vars usa no SVAR.
Sigma_hat <- summary(var_p)$covres
Sigma_imp <- solve(B_hat) %*% D_hat %*% t(solve(B_hat))        # B^{-1} D (B^{-1})'
cat("Maior diferença entre Sigma e B^-1 D B^-1':", max(abs(Sigma_hat - Sigma_imp)), "\n")
# Conferência: com identificação recursiva, o resultado é a decomposição de Cholesky.
Pch <- t(chol(Sigma_hat)); B_chol <- solve(Pch %*% diag(1 / diag(Pch)))
stopifnot(max(abs(B_chol - B_hat)) < 1e-3)
B$Amat <- Amat; B$B_hat <- B_hat; B$B_se <- svar$Ase; B$D_hat <- D_hat; B$dp_choques <- sqrt(diag(D_hat))
B$dp_se <- diag(svar$Bse)
B$Sigma_hat <- Sigma_hat; B$Sigma_imp <- Sigma_imp; B$cor_res <- cov2cor(Sigma_hat)
B$dif_sigma <- max(abs(Sigma_hat - Sigma_imp)); B$impacto <- solve(B_hat) %*% svar$B


# =====================================================================================
# B.4 Funções impulso-resposta estruturais
# =====================================================================================
# irf() sobre o objeto SVAR: o impacto é B^{-1} D^{1/2}, isto é, um choque de UM
# DESVIO-PADRÃO em cada eps_j. Intervalos: bootstrap dos resíduos, percentis de 95%.
H <- 40; RUNS <- 1000
set.seed(SEMENTE)
ir <- suppressWarnings(irf(svar, n.ahead = H, boot = TRUE, runs = RUNS, ci = 0.95))

plota_irf <- function(ir, ordem, titulo_fun = function(i, r) sprintf("choque em %s -> %s", i, r)) {
  par(mfrow = c(4, 4), mar = c(2.2, 2.8, 2, 0.5), cex.main = 0.9)
  for (resp in ordem) for (imp in ordem) {
    m <- ir$irf[[imp]][, resp]; lo <- ir$Lower[[imp]][, resp]; up <- ir$Upper[[imp]][, resp]; h <- seq_along(m) - 1
    plot(h, m, type = "n", ylim = range(lo, up, 0), xlab = "", ylab = "", main = titulo_fun(imp, resp), font.main = 1)
    polygon(c(h, rev(h)), c(lo, rev(up)), col = transp(COR[["azul"]], 0.2), border = NA)
    abline(h = 0, col = COR[["eixo"]]); lines(h, m, col = COR[["azul"]], lwd = 1.6)
  }
}
figura("b4_irf", plota_irf(ir, VARS), largura = 11, altura = 9)

# Tabela: resposta do desemprego aos choques de produtividade e de emprego
hs <- c(0, 1, 2, 4, 8, 12, 20, 40)
tab_irf_U <- do.call(rbind, lapply(c("prod", "e"), function(imp)
  data.frame(choque = imp, h = hs, resposta = ir$irf[[imp]][hs + 1, "U"],
             inf = ir$Lower[[imp]][hs + 1, "U"], sup = ir$Upper[[imp]][hs + 1, "U"])))
tab_irf_U$significativa <- ifelse(tab_irf_U$inf > 0 | tab_irf_U$sup < 0, "sim", "não")
print(tab_irf_U, digits = 3, row.names = FALSE); salvar_tabela(tab_irf_U, "b4_irf_desemprego")
B$tab_irf_U <- tab_irf_U; B$H <- H; B$runs <- RUNS
pico <- function(imp) { m <- ir$irf[[imp]][, "U"]; i <- which.max(abs(m)); c(h = i - 1, valor = m[i]) }
B$pico_U <- rbind(prod = pico("prod"), e = pico("e"))


# =====================================================================================
# B.5 Decomposição da variância e robustez à ordenação
# =====================================================================================
## ---- (a)-(b) FEVD ---------------------------------------------------------------------------
HF <- c(1, 4, 8, 12, 20, 40)
fv <- fevd(svar, n.ahead = H)
tab_fevd <- do.call(rbind, lapply(VARS, function(v)
  data.frame(variavel = v, h = HF, 100 * fv[[v]][HF, , drop = FALSE], check.names = FALSE)))
print(tab_fevd, digits = 3, row.names = FALSE); salvar_tabela(tab_fevd, "b5_fevd")
B$tab_fevd <- tab_fevd

## ---- (c) Outra ordenação ---------------------------------------------------------------------
# Alternativa principal: trocar emprego e desemprego, (prod, U, e, rw). É a troca que
# importa: os resíduos de e e de U têm correlação de cerca de -0,7, e a ordenação decide
# a qual dos dois choques essa parte comum é atribuída. Como extremo, a ordem invertida
# (rw, U, e, prod). Com identificação recursiva, a estimação é a de Cholesky na nova ordem.
# (O bootstrap do irf() reavalia a chamada do SVAR no ambiente global; por isso os objetos
#  ficam no ambiente global, e não dentro de uma função.)
ORD_ALT <- c("prod", "U", "e", "rw"); ORD_INV <- c("rw", "U", "e", "prod")
A_rec <- diag(4); A_rec[lower.tri(A_rec)] <- NA; B_rec <- diag(NA_real_, 4)
var_alt <- VAR(Canada[, ORD_ALT], p = P, type = "both")
var_inv <- VAR(Canada[, ORD_INV], p = P, type = "both")
svar_alt <- suppressWarnings(SVAR(var_alt, Amat = A_rec, Bmat = B_rec, estmethod = "scoring", max.iter = 1000))
svar_inv <- suppressWarnings(SVAR(var_inv, Amat = A_rec, Bmat = B_rec, estmethod = "scoring", max.iter = 1000))
set.seed(SEMENTE)
ir_alt <- suppressWarnings(irf(svar_alt, n.ahead = H, boot = TRUE, runs = RUNS, ci = 0.95))
fv_alt <- fevd(svar_alt, n.ahead = H); fv_inv <- fevd(svar_inv, n.ahead = H)

tab_fevd_U <- rbind(
  data.frame(ordenacao = paste(VARS, collapse = ", "),    h = HF, 100 * fv$U[HF, VARS],     check.names = FALSE),
  data.frame(ordenacao = paste(ORD_ALT, collapse = ", "), h = HF, 100 * fv_alt$U[HF, VARS], check.names = FALSE),
  data.frame(ordenacao = paste(ORD_INV, collapse = ", "), h = HF, 100 * fv_inv$U[HF, VARS], check.names = FALSE))
print(tab_fevd_U, digits = 3, row.names = FALSE); salvar_tabela(tab_fevd_U, "b5_fevd_U_ordenacoes")
tab_fevd_e <- rbind(
  data.frame(ordenacao = paste(VARS, collapse = ", "),    h = HF, 100 * fv$e[HF, VARS],     check.names = FALSE),
  data.frame(ordenacao = paste(ORD_ALT, collapse = ", "), h = HF, 100 * fv_alt$e[HF, VARS], check.names = FALSE))
B$tab_fevd_U <- tab_fevd_U; B$tab_fevd_e <- tab_fevd_e; B$ord_alt <- ORD_ALT; B$ord_inv <- ORD_INV
B$impacto_alt <- { ia <- solve(svar_alt$A) %*% svar_alt$B; dimnames(ia) <- list(ORD_ALT, ORD_ALT); ia }

# Figura: as respostas de U e de e aos choques de e e de U, nas duas ordenações
figura("b5_irf_ordenacao", {
  par(mfrow = c(2, 2), mar = c(2.4, 3, 2.2, 0.6), cex.main = 0.95)
  for (resp in c("U", "e")) for (imp in c("e", "U")) {
    h <- 0:H; a <- ir$irf[[imp]][, resp]; b <- ir_alt$irf[[imp]][, resp]
    lo <- ir$Lower[[imp]][, resp]; up <- ir$Upper[[imp]][, resp]
    lo2 <- ir_alt$Lower[[imp]][, resp]; up2 <- ir_alt$Upper[[imp]][, resp]
    plot(h, a, type = "n", ylim = range(lo, up, lo2, up2, 0), xlab = "", ylab = "", font.main = 1,
         main = sprintf("choque em %s -> %s", imp, resp))
    polygon(c(h, rev(h)), c(lo, rev(up)), col = transp(COR[["azul"]], 0.18), border = NA)
    polygon(c(h, rev(h)), c(lo2, rev(up2)), col = transp(COR[["laranja"]], 0.18), border = NA)
    abline(h = 0, col = COR[["eixo"]])
    lines(h, a, col = COR[["azul"]], lwd = 1.7); lines(h, b, col = COR[["laranja"]], lwd = 1.7, lty = 2)
    if (resp == "U" && imp == "e") legend("bottomright", bty = "n", cex = 0.8, lwd = 1.7, lty = 1:2,
      col = COR[c("azul", "laranja")], legend = c("(prod, e, U, rw)", "(prod, U, e, rw)"))
  }
}, largura = 9, altura = 6.2)

salvar(B, "parteB")
message("Parte B concluída: resultados em saidas/parteB.rds")
