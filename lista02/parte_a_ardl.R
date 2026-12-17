# =====================================================================================
# Lista 02 — Parte A: ARDL e bounds test. A equação de salários do Reino Unido
# Econometria II, PPGEco/UFES, 2026
#
# Dados: ARDL::PSS2001 (Pesaran, Shin e Smith, 2001), trimestral, 1970T1-1997T4, em logs.
#   w: salário real   Prod: produtividade   UR: taxa de desemprego
#   Wedge: cunha entre o salário do produtor e o do consumidor   Union: densidade sindical
#   D7475, D7579: dummies de políticas de renda (regressores fixos em tudo)
#   y_t = w_t;  q_t = (Prod_t, UR_t, Wedge_t, Union_t)'
#
# Roteiro (segue o script de aula One_equation_EG_ARDL.R):
#   A.1 Gráficos e ordem de integração (ADF, PP e KPSS, nível e diferença)
#   A.2 Seleção das ordens (busca completa x heurística) e diagnóstico
#   A.3 UECM e bounds test (F e t)
#   A.4 Relação de longo prazo, teste de elasticidade unitária, RECM e meia-vida
#   A.5 Exogeneidade fraca dos regressores (equações marginais)
#
# ESCOLHAS FEITAS (o enunciado não as fixa) e a justificativa de cada uma:
#   - Amostra de estimação FIXA em 1972T1-1997T4 (104 obs.), como PSS: com ordem máxima 6
#     em dados de 1970T1, o candidato mais longo só começa em 1971T3; fixar o início faz
#     todos os candidatos usarem as mesmas observações, senão AIC/BIC não são comparáveis.
#   - Ordem máxima 6 (um ano e meio): é a de PSS e cobre com folga a dinâmica trimestral.
#   - Critério: BIC. É consistente e, com T = 104 e 5 variáveis, evita gastar graus de
#     liberdade (o modelo do AIC tem 9 parâmetros a mais). Condição para aceitar a escolha:
#     resíduos sem autocorrelação, porque o bounds test depende disso. O modelo do AIC,
#     que coincide com o de PSS, fica como referência de comparação em todas as questões.
#   - Termos determinísticos: constante irrestrita (caso 3), porque w e Prod crescem e a
#     tendência linear não é significativa no ARDL; o caso 5 entra como checagem.
# =====================================================================================
source(file.path(local({ a <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE))
  if (length(a)) dirname(normalizePath(a)) else if (file.exists("00_configuracao.R")) "." else "lista02" }),
  "00_configuracao.R"))

data(PSS2001)
# O banco vem como zoo; convertemos para ts (as funções de teste lidam melhor com ts).
uk <- ts(zoo::coredata(PSS2001), start = c(1970, 1), frequency = 4)
VARS <- c("w", "Prod", "UR", "Wedge", "Union")
REGS <- VARS[-1]
INICIO <- c(1972, 1)                 # início da amostra de estimação
A <- list(T_total = nrow(uk), inicio = "1972T1", fim = "1997T4")


# =====================================================================================
# A.1 Ordem de integração
# =====================================================================================

## ---- (a) Gráficos: níveis (linha de cima) e primeiras diferenças (linha de baixo) ----
figura("a1_series", {
  par(mfrow = c(2, 5), mar = c(2.4, 2.8, 2.2, 0.6))
  for (v in VARS) { plot(uk[, v], main = v, xlab = "", ylab = "", col = COR[["azul"]], lwd = 1.4)
    abline(v = c(1974, 1975.75, 1979.75), col = transp(COR[["laranja"]], 0.5), lty = 3) }
  for (v in VARS) { plot(diff(uk[, v]), main = paste0("d(", v, ")"), xlab = "", ylab = "",
                         col = COR[["ciano"]], lwd = 1.1); abline(h = 0, lty = 2) }
}, largura = 12, altura = 5)

## ---- (b) Testes ----------------------------------------------------------------------
# Três testes por série, no nível e na diferença:
#   ADF  H0: raiz unitária. Defasagens por BIC até o máximo de Schwert.
#   PP   H0: raiz unitária. Não escolhe defasagens: corrige a autocorrelação por Newey-West.
#   KPSS H0: estacionária. Hipóteses invertidas, para uma análise confirmatória:
#        I(1) = ADF/PP não rejeitam e KPSS rejeita no nível; o contrário na diferença.
# Termos determinísticos, escolhidos pelo gráfico:
#   w e Prod crescem ao longo de toda a amostra -> constante + tendência no nível.
#   UR, Wedge e Union não têm tendência linear (sobem e descem) -> só constante.
#   Na diferença, a tendência vira constante -> só constante para todas.
TEND <- c(w = TRUE, Prod = TRUE, UR = FALSE, Wedge = FALSE, Union = FALSE)
tab_raiz <- do.call(rbind, lapply(VARS, function(v) bateria_raiz(uk[, v], v, TEND[[v]])))
print(tab_raiz, digits = 3, row.names = FALSE)
salvar_tabela(tab_raiz, "a1_raiz_unitaria")

# Resumo por série: quantos dos três testes apontam "estacionária" no nível e na diferença.
# (ADF e PP apontam estacionária quando REJEITAM; o KPSS, quando NÃO rejeita.)
aponta_I0 <- with(tab_raiz, ifelse(teste == "KPSS", decisao == "não rejeita H0", decisao == "rejeita H0"))
resumo_raiz <- data.frame(
  serie = VARS,
  nivel_I0 = tapply(aponta_I0[tab_raiz$transf == "nível"], tab_raiz$serie[tab_raiz$transf == "nível"], sum)[VARS],
  dif_I0   = tapply(aponta_I0[tab_raiz$transf == "diferença"], tab_raiz$serie[tab_raiz$transf == "diferença"], sum)[VARS])
resumo_raiz$leitura <- with(resumo_raiz, ifelse(nivel_I0 == 0 & dif_I0 == 3, "I(1)",
                                         ifelse(nivel_I0 == 3, "I(0)",
                                         ifelse(dif_I0 == 3, "I(0) ou I(1): testes divergem no nível",
                                                "ambígua: a diferença não parece estacionária em todos os testes"))))
print(resumo_raiz, row.names = FALSE)
A$tab_raiz <- tab_raiz; A$resumo_raiz <- resumo_raiz; A$pmax <- schwert(nrow(uk))

## ---- (c) Há risco de I(2)? Olhamos a SEGUNDA diferença das séries suspeitas -----------
# Uma série é I(2) se a primeira diferença ainda tem raiz unitária e a segunda não tem.
i2 <- do.call(rbind, lapply(VARS, function(v) {
  d1 <- adf(diff(uk[, v]), "drift"); d2 <- adf(diff(uk[, v], differences = 2), "none")
  k1 <- kpss(diff(uk[, v]), "mu")
  data.frame(serie = v, adf_d1 = d1$stat, cv_d1 = d1$cv5, kpss_d1 = k1$stat, cv_kpss = k1$cv5,
             adf_d2 = d2$stat, cv_d2 = d2$cv5)
}))
print(i2, digits = 3, row.names = FALSE)
A$i2 <- i2

# Duas particularidades do banco que distorcem os testes (ver a figura a1_series):
#  - Union fica CONSTANTE depois de 1980T4: d(Union) é zero de 1981T1 em diante, dois terços
#    da amostra. A série tem uma quebra (sobe até 1980 e para), o que os testes de raiz unitária
#    confundem com persistência na diferença.
#  - UR tem um salto de nível em 1972T3 (um outlier enorme em d(UR)).
trimestre <- function(t) sprintf("%dT%d", floor(t + 1e-9), round((t %% 1) * 4) + 1)
du <- diff(uk[, "Union"]); dur <- diff(uk[, "UR"])
A$union_fixa_desde <- trimestre(time(du)[max(which(abs(du) > 1e-4)) + 1])
A$union_frac_fixa  <- mean(abs(window(du, start = INICIO)) < 1e-4)
A$ur_salto <- list(data = trimestre(time(dur)[which.max(dur)]), valor = max(dur), dp_resto = sd(dur[-which.max(dur)]))
print(A[c("union_fixa_desde", "union_frac_fixa", "ur_salto")])


# =====================================================================================
# A.2 Especificação do ARDL
# =====================================================================================
# As dummies entram depois da barra "|": regressores fixos, sem defasagens.
form   <- w ~ Prod + UR + Wedge + Union | D7475 + D7579
form_t <- w ~ Prod + UR + Wedge + Union + trend(w) | D7475 + D7579
MAXORD <- 6

## ---- (a)-(b) Busca completa -----------------------------------------------------------
# São 6 x 7^4 = 14.406 modelos (p de 1 a 6; cada q de 0 a 6).
#
# 1) Busca completa "na mão", com lm.fit sobre uma matriz de defasagens montada uma vez.
#    Leva poucos segundos e dá o AIC e o BIC de TODOS os modelos de uma só vez.
Z <- zoo::coredata(PSS2001); n <- nrow(Z)
idx <- which(time(uk) >= 1972)                                    # 1972T1 em diante
defas <- function(v, k) c(rep(NA, k), Z[seq_len(n - k), v])
LAGS <- lapply(setNames(VARS, VARS), function(v) sapply(0:MAXORD, function(k) defas(v, k))[idx, ])
y_g <- Z[idx, "w"]; det_g <- cbind(1, Z[idx, c("D7475", "D7579")])
grade <- expand.grid(p = 1:MAXORD, q1 = 0:MAXORD, q2 = 0:MAXORD, q3 = 0:MAXORD, q4 = 0:MAXORD)
ic <- t(apply(grade, 1, function(o) {
  X <- cbind(det_g, LAGS$w[, 2:(o[1] + 1)], LAGS$Prod[, 1:(o[2] + 1)], LAGS$UR[, 1:(o[3] + 1)],
             LAGS$Wedge[, 1:(o[4] + 1)], LAGS$Union[, 1:(o[5] + 1)])
  e <- .lm.fit(X, y_g)$residuals; N <- length(y_g); k <- ncol(X) + 1   # +1: variância do erro
  ll <- -N / 2 * (log(2 * pi) + log(sum(e^2) / N) + 1)
  c(AIC = -2 * ll + 2 * k, BIC = -2 * ll + log(N) * k)
}))
grade <- cbind(grade, ic)
ord_aic <- as.integer(grade[which.min(grade$AIC), 1:5])
ord_bic <- as.integer(grade[which.min(grade$BIC), 1:5])
cat("Busca completa:  AIC ->", ord_aic, "  BIC ->", ord_bic, "\n")
top_aic <- head(grade[order(grade$AIC), ], 5); top_bic <- head(grade[order(grade$BIC), ], 5)
salvar_tabela(rbind(cbind(criterio = "AIC", top_aic), cbind(criterio = "BIC", top_bic)), "a2_grade_top5")

# 2) A mesma busca com auto_ardl(grid = TRUE), como indica o enunciado. É a conferência
#    da busca acima; demora (cerca de 10 minutos), então o resultado fica guardado em
#    saidas/tabelas/a2_auto_ardl_grid.csv e só é refeito com:  Rscript parte_a_ardl.R --refazer-grade
arq_grid <- file.path(DIR_TAB, "a2_auto_ardl_grid.csv")
if (!file.exists(arq_grid) || "--refazer-grade" %in% commandArgs(trailingOnly = TRUE)) {
  message("auto_ardl(grid = TRUE) com BIC: 14.406 modelos, aguarde...")
  sel_grid <- auto_ardl(form, data = uk, max_order = MAXORD, selection = "BIC", grid = TRUE, start = INICIO)
  write.csv(sel_grid$top_orders, arq_grid, row.names = FALSE)
}
top_auto <- read.csv(arq_grid)
stopifnot(all(as.integer(top_auto[1, 1:5]) == ord_bic))          # as duas buscas concordam

# 3) Busca heurística (o padrão do auto_ardl, grid = FALSE): parte de um modelo e anda um
#    passo por vez na direção que melhora o critério, parando quando nenhum vizinho melhora.
#    Encontra um ótimo LOCAL, que pode não ser o global.
heur_aic <- auto_ardl(form, data = uk, max_order = MAXORD, selection = "AIC", grid = FALSE, start = INICIO)
heur_bic <- auto_ardl(form, data = uk, max_order = MAXORD, selection = "BIC", grid = FALSE, start = INICIO)
cat("Heurística:      AIC ->", heur_aic$best_order, "  BIC ->", heur_bic$best_order, "\n")

ORD     <- ord_bic                    # o NOSSO modelo
ORD_PSS <- c(6, 0, 5, 4, 5)           # referência: Pesaran, Shin e Smith (2001)
nome_ord <- function(o) sprintf("ARDL(%s)", paste(o, collapse = ","))
m     <- ardl(form, data = uk, order = ORD, start = INICIO)
m_pss <- ardl(form, data = uk, order = ORD_PSS, start = INICIO)
summary(m)

tab_sel <- data.frame(
  busca = c("completa (14.406 modelos)", "completa (14.406 modelos)", "heurística", "heurística"),
  criterio = c("AIC", "BIC", "AIC", "BIC"),
  ordem = c(nome_ord(ord_aic), nome_ord(ord_bic), nome_ord(heur_aic$best_order), nome_ord(heur_bic$best_order)),
  valor = c(min(grade$AIC), min(grade$BIC), heur_aic$top_orders$AIC[1], heur_bic$top_orders$BIC[1]),
  parametros = c(sum(ord_aic) + 8, sum(ord_bic) + 8, sum(heur_aic$best_order) + 8, sum(heur_bic$best_order) + 8))
print(tab_sel, row.names = FALSE); salvar_tabela(tab_sel, "a2_selecao")
A$tab_sel <- tab_sel; A$top_aic <- top_aic; A$top_bic <- top_bic
A$ord <- ORD; A$ord_pss <- ORD_PSS; A$ord_aic <- ord_aic; A$ord_heur_aic <- heur_aic$best_order
A$nome <- nome_ord(ORD); A$nome_pss <- nome_ord(ORD_PSS); A$n_modelos <- nrow(grade); A$nobs <- nobs(m)
A$coef_ardl <- as.data.frame(coef(summary(m))); A$r2 <- summary(m)$adj.r.squared

## ---- (c) Diagnóstico -------------------------------------------------------------------
# Limites de 5% do CUSUMSQ (Brown, Durbin e Evans, 1975), pela aproximação de Edgerton e
# Wells (1994): c0 = a1/sqrt(n) + a2/n + a3/n^1.5, com n = (T - k)/2 - 1.
c0_cusumsq <- function(Tk) { nn <- Tk / 2 - 1; 1.358015 / sqrt(nn) - 0.6701218 / nn - 0.8858694 / nn^1.5 }

diagnostico <- function(mod) {
  l <- to_lm(mod); e <- residuals(l)
  cus <- efp(formula(l), data = l$model, type = "Rec-CUSUM")
  w_rec <- recresid(formula(l), data = l$model)                  # resíduos recursivos
  s <- cumsum(w_rec^2) / sum(w_rec^2); r <- seq_along(s) / length(s)
  c0 <- c0_cusumsq(length(w_rec))
  bg <- function(k) bgtest(l, order = k)
  tab <- data.frame(
    teste = c("Breusch-Godfrey, ordem 1", "Breusch-Godfrey, ordem 4", "Breusch-Godfrey, ordem 8",
              "Breusch-Pagan", "ARCH-LM, ordem 4", "Jarque-Bera", "RESET (Ramsey)", "CUSUM recursivo", "CUSUMSQ"),
    h0 = c(rep("sem autocorrelação", 3), "homocedasticidade", "sem efeito ARCH", "normalidade",
           "forma funcional correta", "parâmetros estáveis", "variância estável"),
    estatistica = c(bg(1)$statistic, bg(4)$statistic, bg(8)$statistic, bptest(l)$statistic,
                    { a <- lm(e2 ~ ., data = data.frame(embed(e^2, 5))[, 1:5] |> setNames(c("e2", paste0("l", 1:4))))
                      length(a$residuals) * summary(a)$r.squared },
                    jarque.bera.test(e)$statistic, resettest(l)$statistic, sctest(cus)$statistic, max(abs(s - r))),
    p = c(bg(1)$p.value, bg(4)$p.value, bg(8)$p.value, bptest(l)$p.value, NA,
          jarque.bera.test(e)$p.value, resettest(l)$p.value, sctest(cus)$p.value, NA),
    stringsAsFactors = FALSE)
  tab$p[5] <- pchisq(tab$estatistica[5], 4, lower.tail = FALSE)
  tab$decisao <- ifelse(is.na(tab$p), ifelse(tab$estatistica > c0, "rejeita H0", "não rejeita H0"),
                        ifelse(tab$p < 0.05, "rejeita H0", "não rejeita H0"))
  list(tab = tab, cus = cus, s = s, r = r, c0 = c0, lm = l)
}
dg <- diagnostico(m); dg_pss <- diagnostico(m_pss)
print(dg$tab, digits = 3, row.names = FALSE)
salvar_tabela(cbind(modelo = A$nome, dg$tab), "a2_diagnostico")
A$diag <- dg$tab; A$diag_pss <- dg_pss$tab; A$c0 <- dg$c0

figura("a2_cusum", {
  par(mfrow = c(1, 2), mar = c(3, 3.6, 2.6, 1))
  plot(dg$cus, main = paste("CUSUM recursivo -", A$nome), xlab = "", ylab = "")
  tt <- seq(0, 1, length.out = length(dg$s))
  plot(tt, dg$s, type = "l", col = COR[["azul"]], lwd = 1.6, ylim = c(-0.2, 1.2), xlab = "fração da amostra",
       ylab = "", main = "CUSUMSQ (limites de 5%)")
  lines(tt, dg$r, lty = 2, col = COR[["eixo"]])
  lines(tt, dg$r + dg$c0, col = COR[["vermelho"]]); lines(tt, dg$r - dg$c0, col = COR[["vermelho"]])
}, largura = 10, altura = 4.2)

# Erros-padrão robustos (HC1): o Breusch-Pagan acusa heterocedasticidade; conferimos se a
# significância dos coeficientes do ARDL muda.
A$coef_hc <- unclass(coeftest(dg$lm, vcov. = vcovHC(dg$lm, type = "HC1")))[, , drop = FALSE]


# =====================================================================================
# A.3 Bounds test
# =====================================================================================
## ---- (a) UECM ---------------------------------------------------------------------------
# Forma de correção de erros irrestrita do ARDL(p, q1, ..., q4):
#   d(w)_t = phi0 + pi_y w_{t-1} + pi_q' q_{t-1} + sum_{i=1}^{p-1} psi_i d(w)_{t-i}
#            + sum_j sum_{l=0}^{q_j - 1} omega_jl d(q_j)_{t-l} + delta' D_t + u_t
# Quando q_j = 0, a variável não tem termos em diferença e o pacote escreve o nível como
# q_{j,t} em vez de q_{j,t-1} (é a mesma parametrização: q_{j,t} = q_{j,t-1} + d(q_j)_t,
# com o coeficiente de d(q_j)_t restrito a ser igual ao do nível).
ue <- uecm(m)
summary(ue)
A$uecm <- as.data.frame(coef(summary(ue)))

## ---- (b) Testes F e t -------------------------------------------------------------------
#   F: H0: pi_y = 0 e pi_q = 0 (não há relação de nível).  H1: algum é diferente de zero.
#      F > limite I(1): rejeita;  F < limite I(0): não rejeita;  entre os dois: inconclusivo.
#   t: H0: pi_y = 0.  H1: pi_y < 0.  Rejeita se t < limite I(1) (mais negativo).
# Casos: 3 = constante irrestrita, sem tendência; 5 = constante e tendência irrestritas.
m_t     <- ardl(form_t, data = uk, order = ORD, start = INICIO)
m_pss_t <- ardl(form_t, data = uk, order = ORD_PSS, start = INICIO)
A$trend_t <- coeftest(m_t)["trend(w)", ]; A$trend_pss_t <- coeftest(m_pss_t)["trend(w)", ]

linha_bounds <- function(mod, nome, caso, tipo) {
  r <- lapply(c(0.10, 0.05, 0.01), function(a)
    if (tipo == "F") bounds_f_test(mod, case = caso, alpha = a) else bounds_t_test(mod, case = caso, alpha = a))
  est <- unname(r[[1]]$statistic); b <- sapply(r, function(x) x$parameters)   # 2 x 3: I(0), I(1)
  fora <- if (tipo == "F") est > b[2, 2] else est < b[2, 2]
  dentro <- if (tipo == "F") est < b[1, 2] else est > b[1, 2]
  data.frame(modelo = nome, caso = caso, teste = tipo, estatistica = est,
             I0_10 = b[1, 1], I1_10 = b[2, 1], I0_5 = b[1, 2], I1_5 = b[2, 2], I0_1 = b[1, 3], I1_1 = b[2, 3],
             p = unname(r[[2]]$p.value),
             decisao_5 = ifelse(fora, "rejeita H0", ifelse(dentro, "não rejeita H0", "inconclusivo")))
}
tab_bounds <- rbind(
  linha_bounds(m, A$nome, 3, "F"),       linha_bounds(m, A$nome, 3, "t"),
  linha_bounds(m_t, A$nome, 5, "F"),     linha_bounds(m_t, A$nome, 5, "t"),
  linha_bounds(m_pss, A$nome_pss, 3, "F"),   linha_bounds(m_pss, A$nome_pss, 3, "t"),
  linha_bounds(m_pss_t, A$nome_pss, 5, "F"), linha_bounds(m_pss_t, A$nome_pss, 5, "t"))
print(tab_bounds, digits = 3, row.names = FALSE); salvar_tabela(tab_bounds, "a3_bounds")
A$tab_bounds <- tab_bounds

## ---- Referência: a Tabela II de PSS (2001, p. 312) ------------------------------------------
# No artigo, o bounds test NÃO é feito sobre o ARDL(6,0,5,4,5), e sim sobre um UECM com a
# mesma ordem p para todas as variáveis, sem as defasagens de d(Prod) (não significativas):
# na notação do pacote, um ARDL(p, 1, p, p, p). O ARDL(6,0,5,4,5) só entra depois, para
# estimar a relação de nível. Replicamos p = 4, 5 e 6, com e sem tendência.
# (F_IV é o caso 4: tendência restrita, testada junto com os níveis.)
tab_pss2 <- do.call(rbind, lapply(4:6, function(p) {
  o <- c(p, 1, p, p, p)
  a <- ardl(form, data = uk, order = o, start = INICIO); b <- ardl(form_t, data = uk, order = o, start = INICIO)
  data.frame(p = p, F_IV = bounds_f_test(b, case = 4)$statistic, F_V = bounds_f_test(b, case = 5)$statistic,
             t_V = bounds_t_test(b, case = 5)$statistic, F_III = bounds_f_test(a, case = 3)$statistic,
             t_III = bounds_t_test(a, case = 3)$statistic, bg4_p = bgtest(to_lm(a), order = 4)$p.value) }))
# Valores publicados (PSS, 2001, Tabela II), para conferir a replicação:
tab_pss2_artigo <- data.frame(p = 4:6, F_IV = c(2.99, 4.42, 4.78), F_V = c(2.34, 3.96, 3.59),
                              t_V = c(-2.26, -2.83, -2.44), F_III = c(3.63, 5.23, 5.42), t_III = c(-3.02, -4.00, -3.48))
print(tab_pss2, digits = 3, row.names = FALSE); salvar_tabela(tab_pss2, "a3_pss_tabela2")
A$tab_pss2 <- tab_pss2; A$tab_pss2_artigo <- tab_pss2_artigo
# Valores publicados da relação de nível (eq. 31) e do coeficiente de ajuste (Tabela III):
A$artigo <- list(theta = c(Prod = 1.063, UR = -0.105, Wedge = -0.943, Union = 1.481, Intercepto = 2.701),
                 ep = c(Prod = 0.050, UR = 0.034, Wedge = 0.265, Union = 0.311, Intercepto = 0.242),
                 piy = -0.229, piy_ep = 0.0586)


# =====================================================================================
# A.4 Relação de longo prazo e velocidade de ajuste
# =====================================================================================
## ---- (a) Multiplicadores de longo prazo: theta = -pi_q / pi_y ----------------------------
# Erros-padrão pelo método delta (theta é uma razão de coeficientes).
lr <- multipliers(m, type = "lr"); lr_pss <- multipliers(m_pss, type = "lr")
print(lr); print(lr_pss)
A$lr <- lr; A$lr_pss <- lr_pss
theta <- setNames(lr$Estimate, lr$Term)

## ---- (b) H0: theta_Prod = 1 (elasticidade unitária) contra H1: theta_Prod != 1 ------------
teste_unit <- function(tab, gl) { t <- (tab$Estimate[tab$Term == "Prod"] - 1) / tab$`Std. Error`[tab$Term == "Prod"]
  c(theta = tab$Estimate[tab$Term == "Prod"], ep = tab$`Std. Error`[tab$Term == "Prod"], t = t, gl = gl,
    p = 2 * pt(-abs(t), gl)) }
A$unit <- teste_unit(lr, df.residual(m)); A$unit_pss <- teste_unit(lr_pss, df.residual(m_pss))
print(round(rbind(nosso = A$unit, PSS = A$unit_pss), 4))

## ---- (c) RECM: d(w)_t = c + dinâmica de curto prazo + pi_y * ECT_{t-1} --------------------
re <- recm(m, case = 3); re_pss <- recm(m_pss, case = 3)
summary(re)
A$recm <- as.data.frame(coef(summary(re)))
meia_vida <- function(piy) log(0.5) / log(1 + piy)
A$piy <- coef(re)[["ect"]]; A$piy_pss <- coef(re_pss)[["ect"]]
A$meia_vida <- meia_vida(A$piy); A$meia_vida_pss <- meia_vida(A$piy_pss)
cat(sprintf("pi_y = %.3f -> meia-vida = %.1f trimestres | PSS: pi_y = %.3f -> %.1f trimestres\n",
            A$piy, A$meia_vida, A$piy_pss, A$meia_vida_pss))


# =====================================================================================
# A.5 Exogeneidade fraca dos regressores
# =====================================================================================
## ---- (a) ECT_t = w_t - theta' q_t ---------------------------------------------------------
# A constante fica de fora: ela é absorvida pelo intercepto c_j de cada equação marginal.
ect <- uk[, "w"] - as.numeric(uk[, REGS] %*% theta[REGS])
base <- ts.union(uk, ect); colnames(base) <- c(colnames(uk), "ect")

figura("a5_ect", {
  plot(ect - mean(window(ect, start = INICIO)), col = COR[["azul"]], lwd = 1.5, xlab = "", ylab = "",
       main = "ECT = w - theta'q (centrado na média de 1972T1-1997T4)")
  abline(h = 0, lty = 2)
}, largura = 8, altura = 3.6)

## ---- (b) Equações marginais ----------------------------------------------------------------
#   d(q_j)_t = c_j + lambda_j ECT_{t-1} + sum_{i=1}^{k} (kappa_ji d(w)_{t-i} + eta_ji' d(q)_{t-i})
#              + delta_j' D_t + v_jt
#   H0: lambda_j = 0 (q_j NÃO reage ao desequilíbrio: é fracamente exógena).  H1: lambda_j != 0.
# Todas as variáveis da equação são I(0) se há relação de nível -> o t usual vale.
#
# Escolha de k: k = 3. Um ARDL/VAR com 4 defasagens em nível (o p do nosso ARDL) equivale a
# 3 defasagens em diferença; é também o que o AIC escolhe num VAR das diferenças. Como
# checagem, a tabela de sensibilidade repete o teste para k = 1, ..., 4 e, por causa da
# heterocedasticidade, com erros-padrão robustos (HC1).
A$k_var <- VARselect(diff(uk[, VARS]), lag.max = 6, type = "const", exogen = uk[-1, c("D7475", "D7579")])$selection
eq_marginal <- function(v, k) {
  termos <- paste(sprintf("L(d(%s), 1:%d)", VARS, k), collapse = " + ")
  dynlm(as.formula(sprintf("d(%s) ~ L(ect, 1) + %s + D7475 + D7579", v, termos)), data = base, start = INICIO)
}
linha_exo <- function(v, k) {
  e <- eq_marginal(v, k); ct <- coeftest(e)["L(ect, 1)", ]
  ch <- coeftest(e, vcov. = vcovHC(e, type = "HC1"))["L(ect, 1)", ]
  data.frame(equacao = paste0("d(", v, ")"), k = k, lambda = ct[[1]], ep = ct[[2]], t = ct[[3]], p = ct[[4]],
             t_hc = ch[[3]], p_hc = ch[[4]], bg4_p = bgtest(e, order = 4)$p.value)
}
K_EXO <- 3
tab_exo <- do.call(rbind, lapply(VARS, linha_exo, k = K_EXO))        # inclui d(w) para comparar
tab_exo$decisao_5 <- ifelse(tab_exo$p < 0.05, "rejeita H0", "não rejeita H0")
print(tab_exo, digits = 3, row.names = FALSE); salvar_tabela(tab_exo, "a5_exogeneidade")
tab_exo_sens <- do.call(rbind, lapply(1:4, function(k) do.call(rbind, lapply(REGS, linha_exo, k = k))))
salvar_tabela(tab_exo_sens, "a5_exogeneidade_sensibilidade")
A$tab_exo <- tab_exo; A$tab_exo_sens <- tab_exo_sens; A$k_exo <- K_EXO

salvar(A, "parteA")
message("Parte A concluída: resultados em saidas/parteA.rds")
