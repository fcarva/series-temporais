---
title: "O código do professor (aula prática de 01/12) — cada item da P1 no R, passo a passo"
disciplina: Econometria II (PPGEco/UFES)
professor: Guilherme Pereira
periodo: 2026
prova: "09/12/2026"
lista: LST
aulas: "AU03; AU04; AU05; aula prática de 01/12"
status: verificado
verificacao:
  derivacao: ok
  numerica: ok
tags:
  - series-temporais
  - mestrado/ppgeco
  - prova
aliases:
  - O código do professor e a P1
---

# O código do professor: cada item da P1 no R

A aula prática de 01/12 percorre o ciclo de Box-Jenkins com uma série real, as **exportações de café**, trimestrais, de 1977T1 a 2008T4, com 128 observações. Ela é a Q1 e a Q4 da prova feitas no computador: as mesmas etapas, os mesmos testes, a mesma cadeia do Dickey-Fuller. Esta nota segue o roteiro da aula e, a cada passo, diz **qual item da P1 ele responde** e **como ler a saída**.

> [!NOTE]
> **De onde vêm os números desta nota**
> Do material da aula, o que está aqui com o texto do professor vai até o ADF com tendência (seção 3). Dali em diante, os passos foram **refeitos com os mesmos dados**, no script [prova.R](prova.R), com as funções que a aula carrega (`forecast`, `urca`, `lmtest`). As estatísticas do ADF batem com as da aula até a quarta casa. A escolha do modelo na seção 6 é a que sai desses dados; se a da aula for outra, vale a da aula. Os dados estão em `dados/cafe_trimestral.csv`.

## 1. O mapa: item da prova, função do R, o que ler

| Item da P1 | Etapa | Função | O que se lê |
|---|---|---|---|
| Q1 a) ciclo | as quatro etapas, na ordem | o roteiro inteiro | identificação → estimação → diagnóstico → previsão, com volta |
| Q1 b) teste de raiz unitária | identificação | `ur.df()` | $\tau$ abaixo do crítico rejeita a raiz unitária |
| Q1 b) autocorrelação | diagnóstico | `Box.test(type = "Ljung-Box")`, `checkresiduals()` | p-valor alto: resíduos sem autocorrelação |
| Q1 b) normalidade | diagnóstico | `jarque.bera.test()` | p-valor baixo: resíduos não normais |
| Q1 b) heterocedasticidade | diagnóstico | `McLeod.Li.test()`, ARCH-LM | p-valor alto: variância condicional constante |
| Q1 c) escolha do modelo | estimação | `Arima()`, `AIC()`, `BIC()` | menor critério, **entre modelos com o mesmo $d$** |
| Q1 d) equação | estimação | `coeftest()` | os coeficientes, com o MA em sinal positivo |
| Q4 a) defasagens | identificação | `ur.df(lags = , selectlags = "AIC")` | as linhas `z.diff.lag` da regressão |
| Q4 b) cadeia | identificação | `ur.df(type = "trend")`, depois `"drift"`, depois `"none"` | $\tau_3$, $\phi_3$, $\tau_2$, $\phi_1$, $\tau_1$ |
| Q2 | conferência | `polyroot()`, `ARMAtoMA()`, `ARMAacf()` | raízes, pesos $\psi$ e FAC |
| Q3 | conferência | `ARMAacf()` | a FAC do AR(1), achatada pelo ruído |

## 2. Passo 1: a série tem sazonalidade? (Q1, o $D$ e a parte sazonal)

Antes de qualquer teste de raiz unitária, a aula pergunta pela sazonalidade. A ordem importa: **o ADF e o KPSS decidem o $d$, nunca o $D$**.

```r
y <- ts(dados[, -1], start = c(1977, 1), frequency = 4)   # s = 4
summary(tslm(y ~ season))      # regressão em dummies trimestrais
nsdiffs(y, test = "ocsb")      # teste de raiz unitária sazonal
```

| O que a aula olha | Resultado no café | Leitura |
|---|---|---|
| teste F das dummies trimestrais | p-valor 0,967 | sem sazonalidade determinística |
| gráfico sazonal e subséries | médias dos trimestres quase iguais | sem padrão sazonal |
| força sazonal contra força da tendência | 0,24 contra 0,95 | a variação é de tendência e ciclo |
| OCSB, com $H_0$: raiz unitária sazonal | recomenda 0 diferenças | $D=0$ |

Conclusão da aula: $D=0$ e $P=Q=0$. O modelo do café é um ARIMA, sem a parte sazonal.

**A ponte com a Q1 c).** Na prova, esse passo veio **pronto no enunciado**: "padrão sazonal estacionário". Isso quer dizer $D=0$, mas **com** parte sazonal, $P$ ou $Q$ diferente de zero. São três situações diferentes:

| Situação | No modelo | Exemplo |
|---|---|---|
| sem sazonalidade | $P=D=Q=0$ | o café |
| sazonalidade estacionária | $D=0$, com $P$ ou $Q\ne0$ | o consumo da Q1: $(1,1,1)(1,0,0)_{12}$ |
| raiz unitária sazonal | $D=1$ | o modelo das companhias aéreas |

Por isso o $(0,1,1)(0,0,0)_{12}$ saía da disputa na Q1 c): ele trata o consumo como o café, sem sazonalidade.

## 3. Passo 2: a cadeia do Dickey-Fuller (Q4 b)

A regressão mais geral do teste:

$$
\Delta y_t=a_0+\gamma\,y_{t-1}+a_2\,t+\sum_{i=1}^{p}\beta_i\,\Delta y_{t-i}+\varepsilon_t
$$

```r
adf3 <- ur.df(y, type = "trend", lags = 14, selectlags = "AIC")   # modelo III
adf2 <- ur.df(y, type = "drift", lags = 14, selectlags = "AIC")   # modelo II
adf1 <- ur.df(y, type = "none",  lags = 14, selectlags = "AIC")   # modelo I
summary(adf3)
```

### Como ler a saída do `summary()`

A saída tem três blocos, e cada um responde uma pergunta.

| Bloco da saída | O que é | Para que serve |
|---|---|---|
| a tabela de coeficientes | a regressão: `z.lag.1` é o $\gamma$, `tt` é o $a_2$, `z.diff.lag` são os $\beta_i$ | ver quantas defasagens entraram |
| `Value of test-statistic is:` | três números, **na ordem** $\tau_3$, $\phi_2$, $\phi_3$ | as estatísticas |
| `Critical values` | a tabela de Dickey-Fuller para o tamanho da amostra | os críticos de 1%, 5% e 10% |

> [!WARNING]
> **Não use a coluna `Pr(>|t|)` da regressão para o $\gamma$**
> Ela é o p-valor da $t$ de Student. Sob raiz unitária, a razão $t$ de `z.lag.1` **não** segue a Student. No café, essa coluna dá 0,006 no modelo III, e o teste certo, contra $-3{,}43$, não rejeita. A comparação é sempre com a tabela `Critical values`.

### As duas regras de decisão

- **$\tau$, tipo $t$, unicaudal à esquerda:** rejeita $H_0$ se a estatística for **menor**, isto é, mais negativa, que o crítico.
- **$\phi$, tipo $F$, unicaudal à direita:** rejeita $H_0$ se a estatística for **maior** que o crítico.

### A cadeia, com os números do café e os da P1 lado a lado

| Passo | $H_0$ | Café (01/12) | Decisão | P1 (05/11) | Decisão |
|---|---|---|---|---|---|
| 1, $\tau_3$ | $\gamma=0$ | $-2{,}83$ contra $-3{,}43$ | não rejeita | $-2{,}10$ contra $-3{,}45$ | não rejeita |
| 2, $\phi_3$ | $\gamma=a_2=0$ | $4{,}29$ contra $6{,}49$ | não rejeita: sai a tendência | $2{,}40$ contra $6{,}49$ | não rejeita: sai a tendência |
| 3, $\tau_2$ | $\gamma=0$ | $-2{,}93$ contra $-2{,}88$ | **rejeita: para aqui** | $-1{,}20$ contra $-2{,}89$ | não rejeita |
| 4, $\phi_1$ | $a_0=\gamma=0$ | não se consulta | — | $5{,}80$ contra $4{,}71$ | rejeita: a constante fica |
| conclusão | | estacionária em torno da média, $d=0$ | | raiz unitária com drift, $d=1$ | |

**As duas cadeias são iguais até o passo 2 e se separam no passo 3.** É a diferença que a substitutiva pode cobrar:

- **Na P1,** o $\tau_2$ não rejeita, e por isso se desce ao $\phi_1$. Ele rejeita, e a constante fica: passeio aleatório com drift. O modelo final é $\Delta y_t=a_0+\sum\beta_i\Delta y_{t-i}+\varepsilon_t$.
- **No café,** o $\tau_2$ rejeita a 5%. A série é estacionária em torno de uma média, e a cadeia **acaba**. O $\phi_1$ só existe para decidir entre "com drift" e "sem drift" quando há raiz unitária; aqui não há.

Três detalhes do café que a aula destaca:

1. **A estatística quase não muda do modelo III para o II; o crítico muda.** De $-2{,}83$ para $-2{,}93$, enquanto o crítico de 5% vai de $-3{,}43$ para $-2{,}88$. Um termo determinístico que não faz falta **custa poder**: com a tendência dentro, o teste não consegue rejeitar uma raiz unitária falsa.
2. **A decisão depende do nível.** A 5%, rejeita; a 1%, com crítico $-3{,}46$, não. Na prova, declare o nível antes de comparar.
3. **O intercepto não é drift.** No modelo II do café, o intercepto é 13,75 e é significativo. Como a série é estacionária, ele carrega a **média**: $a_0=-\gamma\mu$, e com $\gamma=-0{,}1396$ sai $\mu\approx98{,}5$, perto da média amostral, 108,6. Só é drift quando $\gamma=0$.

**O modelo I,** sem constante, dá $\tau_1=-1{,}05$ contra $-1{,}95$: não rejeita. Não contradiz nada. Sem constante, o teste compara "passeio aleatório" com "estacionária em torno de **zero**", e uma série com média perto de 100 não é nenhuma das duas. É o erro de omitir um termo relevante.

## 4. As defasagens de $\Delta y$ (Q4 a)

O `selectlags = "AIC"` parte de 14 defasagens e fica com as que o AIC escolhe. No café, ficaram **duas**, o mesmo $p=2$ do enunciado da Q4. Na saída, são as linhas `z.diff.lag1` e `z.diff.lag2`.

**Por que elas entram** (a resposta do quadro, na correção em sala):
1. as tabelas de Dickey-Fuller foram construídas supondo $\varepsilon_t\sim RB$;
2. se $y_t$ é um AR de ordem maior que 1, a dinâmica não modelada fica no $\varepsilon_t$, que sai autocorrelacionado;
3. as defasagens $\sum\beta_i\Delta y_{t-i}$ absorvem essa dinâmica e devolvem $\varepsilon_t\sim RB$, o que se confere com o Ljung-Box.

**O que acontece sem elas:**
1. $\varepsilon_t$ autocorrelacionado;
2. a estatística $\tau$ deixa de seguir a distribuição tabelada;
3. a inferência sobre $\gamma$ fica invalidada.

**O mesmo, visto no código.** O teste do modelo II, com e sem as defasagens:

```r
ur.df(y, type = "drift", lags = 0)                        # Dickey-Fuller simples
ur.df(y, type = "drift", lags = 14, selectlags = "AIC")   # ADF, com p = 2
```

| | sem defasagens | com $p=2$ |
|---|---|---|
| $\tau_2$ | $-2{,}89$ | $-2{,}93$ |
| crítico de 5% | $-2{,}88$ | $-2{,}88$ |
| Ljung-Box dos resíduos da regressão, p-valor | 0,17 | 0,95 |
| coeficiente de $\Delta y_{t-1}$ | fora do modelo | 0,26, com razão $t$ de 2,88 |

A leitura honesta desses números: no café, a decisão não vira, mas a estatística fica **em cima** do crítico sem as defasagens, e o p-valor do Ljung-Box sobe de 0,17 para 0,95 com elas. A primeira defasagem é significativa, isto é, havia dinâmica no erro. Numa série com mais autocorrelação, a decisão viraria. É por isso que o enunciado da Q4 informa "p = 2, escolhido pelo AIC, com o Ljung-Box sem rejeitar": é a garantia de que a tabela de Dickey-Fuller vale.

## 5. O KPSS: a nula invertida

```r
summary(ur.kpss(y, type = "mu", lags = "short"))   # 4 defasagens na janela
summary(ur.kpss(y, type = "mu", lags = "long"))    # 12 defasagens
```

| | ADF | KPSS |
|---|---|---|
| $H_0$ | raiz unitária | **estacionária** |
| rejeita quando | $\tau$ **menor** que o crítico | estatística **maior** que o crítico |
| rejeitar quer dizer | a série é estacionária | a série tem raiz unitária |

No café, com crítico de 5% igual a 0,463:

| Janela | Estatística | Decisão |
|---|---|---|
| curta, 4 defasagens | 0,842 | rejeita a estacionariedade |
| longa, 12 defasagens | 0,452 | não rejeita |

A conclusão do KPSS muda com uma escolha de implementação. Com a série muito persistente, a janela curta subestima a variância de longo prazo e rejeita demais. A aula lê os dois testes **em conjunto**:

| ADF | KPSS | Conclusão |
|---|---|---|
| rejeita | não rejeita | estacionária |
| não rejeita | rejeita | raiz unitária |
| rejeita | rejeita | conflito: persistência alta, quebra ou memória longa |
| não rejeita | não rejeita | inconclusivo: pouco poder |

No café: ADF II rejeita e KPSS com janela longa não rejeita. As duas evidências apontam para $d=0$, com a ressalva de que a série é muito persistente e a decisão é de fronteira.

## 6. Passo 3: identificação e estimação (Q1 c e d)

Com $d=0$ e sem sazonalidade, os candidatos são ARMA com média. A FAC decai devagar e a FACP corta cedo, o que sugere um AR de ordem baixa, talvez com um termo MA.

```r
m1 <- Arima(y, order = c(1, 0, 0))
m2 <- Arima(y, order = c(2, 0, 0))
m3 <- Arima(y, order = c(1, 0, 1))
c(AIC(m1), AIC(m2), AIC(m3)); c(BIC(m1), BIC(m2), BIC(m3))
coeftest(m3)
```

| Modelo | $d$ | AIC | BIC |
|---|---|---|---|
| ARIMA$(1,0,0)$ | 0 | 1137,14 | 1145,70 |
| ARIMA$(2,0,0)$ | 0 | 1131,55 | 1142,96 |
| ARIMA$(1,0,1)$ | 0 | **1129,78** | **1141,19** |
| ARIMA$(1,1,2)$ | 1 | 1121,99 | — |

Entre os três modelos com $d=0$, o AIC e o BIC escolhem o ARIMA$(1,0,1)$.

> [!CAUTION]
> **A armadilha da Q1 c), agora com dados reais**
> O menor AIC da tabela, 1121,99, é do modelo com $d=1$. Ele **não entra na comparação**: com $d=1$, a série modelada é $\Delta y_t$, com uma observação a menos e outra verossimilhança. O AIC só ordena modelos ajustados à **mesma** série. Primeiro os testes decidem o $d$; depois o AIC decide $p$ e $q$ dentro desse $d$.
>
> Na P1 era o espelho disso: o menor AIC, $-60$, era de um modelo com $d=0$, e o enunciado dava raiz unitária. Em qualquer dos dois sentidos, a regra é a mesma. Entre modelos com $d$ diferente, compara-se pelo diagnóstico e pela previsão fora da amostra (seção 8).

**A equação do modelo estimado**, no sinal do R, que é o sinal positivo dos slides:

$$
(1-0{,}834L)(y_t-111{,}63)=(1+0{,}324L)\,\varepsilon_t,\qquad\widehat\sigma^2=378{,}4
$$

- A raiz do AR é $1/0{,}834=1{,}199$, e a do MA tem módulo $3{,}09$: as duas fora do círculo. O processo é estacionário e invertível, como na Q2 a).
- O molde é o da Q1 d): AR à esquerda, multiplicando $y_t$; MA à direita, multiplicando o choque. Como $d=0$, não há o fator $(1-L)$, e entra a média.
- A raiz do AR está perto de 1. É isso que torna os testes de raiz unitária tão apertados nesta série.

## 7. Passo 4: o diagnóstico (Q1 b)

O item b) da Q1 pedia os testes com $H_0$, $H_1$ e objetivo, e foi zerado por não nomear nenhum. Na correção em sala, o professor listou quatro: um da identificação e três do diagnóstico. Na aula, os três do diagnóstico são aplicados aos **resíduos** do modelo.

```r
checkresiduals(m3)                        # gráfico, FAC e Ljung-Box dos resíduos
Box.test(residuals(m3), lag = 8, type = "Ljung-Box", fitdf = 2)
jarque.bera.test(residuals(m3))           # tseries
TSA::McLeod.Li.test(m3)                   # Ljung-Box nos resíduos ao quadrado
```

| Teste | Etapa | $H_0$ | $H_1$ | Regra | No café |
|---|---|---|---|---|---|
| ADF | identificação | raiz unitária, $\gamma=0$ | estacionária, $\gamma\lt0$ | rejeita se $\tau$ menor que o crítico | rejeita no modelo II: $d=0$ |
| Ljung-Box | diagnóstico | $\rho_1=\dots=\rho_K=0$ nos resíduos | alguma $\rho_k\ne0$ | rejeita se $Q\gt\chi^2_{K-p-q}$ | $Q=2{,}98$ contra $12{,}59$; p-valor 0,81: não rejeita |
| Jarque-Bera | diagnóstico | resíduos normais | não normais | rejeita se $JB\gt\chi^2_2=5{,}99$ | $JB=474{,}2$: rejeita |
| McLeod-Li ou ARCH-LM | diagnóstico | variância condicional constante | efeito ARCH | rejeita se p-valor menor que 5% | p-valor 0,84: não rejeita |

**Como ler cada linha:**

- **Ljung-Box.** Os graus de liberdade são $K-p-q=8-2=6$: tiram-se os parâmetros estimados. É o `fitdf = 2`. Não rejeitar é o resultado bom: os resíduos são ruído branco, e o modelo capturou a dinâmica. Se rejeitasse, **volta-se à identificação**. É o que faz do roteiro um ciclo.
- **Jarque-Bera.** Mede assimetria e curtose: $JB=\frac{n}{6}\big(S^2+\frac{(K-3)^2}{4}\big)$. No café, a assimetria é 1,50 e a curtose, 11,94, puxadas por poucos trimestres extremos, como os saltos de 1986 e de 1994. A normalidade é rejeitada.
- **O que a não normalidade estraga.** Não estraga os coeficientes nem a previsão pontual. Estraga os **intervalos de previsão**, que usam o $1{,}96$ da normal. É o objetivo que o item b) pedia para esse teste.
- **McLeod-Li.** É o Ljung-Box aplicado a $\widehat\varepsilon_t^2$. Não rejeitar diz que não há variância condicional mudando no tempo.

## 8. Passo 5: a previsão (Q1 a, a quarta etapa)

A previsão é o objetivo declarado na Q1, e foi a etapa que faltou na folha. A aula separa o fim da amostra para testar.

```r
treino <- window(y, end = c(2006, 4)); teste <- window(y, start = c(2007, 1))
prev <- forecast(Arima(treino, order = c(1, 0, 1)), h = 8)
accuracy(prev, teste)
```

| Modelo, estimado até 2006T4 | RMSE em 2007–2008 | MAPE em 2007–2008 |
|---|---|---|
| ARIMA$(1,0,1)$, $d=0$ | 18,96 | 12,85% |
| ARIMA$(1,1,2)$, $d=1$ | 32,84 | 23,33% |

O modelo com $d=0$ prevê melhor fora da amostra, embora o de $d=1$ tivesse o menor AIC. É a comparação certa entre modelos com $d$ diferente, e ela confirma a decisão dos testes.

**As duas medidas, para escrever na prova:**
- $RMSE=\sqrt{\frac1h\sum e_t^2}$: na unidade da série; pesa mais os erros grandes.
- $MAPE=\frac{100}{h}\sum\lvert e_t/y_t\rvert$: em porcentagem; compara séries de escalas diferentes.

## 9. A Q2 e a Q3 em quatro linhas de R

As contas à mão da [Q2](q2_derivacao_completa.md) e da [Q3](q3_derivacao_completa.md) têm conferência direta.

```r
polyroot(c(1, -0.3, -0.1))                              # Q2 a): raízes do MA, 2 e -5
ARMAtoMA(ar = 0.8, ma = c(-0.3, -0.1), lag.max = 3)     # Q2 b): 0,5; 0,3; 0,24
ARMAacf(ar = 0.8, ma = c(-0.3, -0.1), lag.max = 3)      # Q2 b): 1; 0,5667; 0,3867; 0,3093
ARMAacf(ar = 0.5, lag.max = 3) * c(1, rep(0.25, 3))     # Q3 a): 1; 0,125; 0,0625; 0,03125
```

- **Q2:** os pesos $\psi_1$ e $\psi_2$ são os auxiliares $0{,}5$ e $0{,}3$, divididos por $\sigma^2$. Se o seu auxiliar 2 der $-0{,}1$, o `ARMAtoMA` mostra o erro na hora.
- **Q3:** a FAC de $z_t$ é a do AR(1) multiplicada por $0{,}25$ nas defasagens $k\ge1$, porque o sinal responde por $\frac{4/3}{16/3}=0{,}25$ da variância.

**Um extra da Q3, se o professor perguntar "que processo é $z_t$?".** Multiplicando por $(1-0{,}5L)$:

$$
z_t-0{,}5z_{t-1}=\varepsilon_t+2v_t-v_{t-1}
$$

O lado direito tem variância $1+4+1=6$ e autocovariância de ordem 1 igual a $-2$, e zero daí em diante: é um MA(1), com $\rho_1=-\tfrac13$. Logo $z_t$ é um **ARMA(1,1)**, com $\phi=0{,}5$ e, no sinal positivo, $\theta=-0{,}382$. O AR(1) observado com ruído deixa de ser AR(1).

## 10. Se a substitutiva trouxer a saída do R

A P1 deu a tabela pronta. A substitutiva pode dar a **saída** do `ur.df`. O roteiro de leitura, em seis passos:

1. Ache `Test regression`: `trend` é o modelo III; `drift`, o II; `none`, o I.
2. Conte as linhas `z.diff.lag`: é o $p$.
3. Em `Value of test-statistic is:`, leia na ordem. No `trend`: $\tau_3$, $\phi_2$, $\phi_3$. No `drift`: $\tau_2$, $\phi_1$.
4. Em `Critical values`, use a coluna do nível pedido, em geral `5pct`.
5. Aplique a cadeia: $\tau$ rejeita abaixo; $\phi$ rejeita acima. Pare na primeira rejeição do $\tau$.
6. Escreva a conclusão com as duas partes: **há ou não raiz unitária** e **quais termos determinísticos ficam**. Depois, a equação final, repetindo o que a cadeia manteve.

A [prova gêmea](substitutiva.md), questão G4, treina exatamente isso com os números do café.

<!-- conferência numérica
| chave_R | nota |
|---|---|
| pv_cafe_n | 128 |
| pv_cafe_dummy_p | 0,967 |
| pv_cafe_nsdiffs | 0 |
| pv_cafe_forca_s | 0,24 |
| pv_cafe_forca_t | 0,95 |
| pv_cafe_b1 | 0,26 |
| pv_cafe_b1_t | 2,88 |
| pv_cafe_gamma_p3 | 0,006 |
| pv_cafe_tau3 | -2,83 |
| pv_cafe_tau3_c5 | -3,43 |
| pv_cafe_phi3 | 4,29 |
| pv_cafe_phi3_c5 | 6,49 |
| pv_cafe_tau2 | -2,93 |
| pv_cafe_tau2_c5 | -2,88 |
| pv_cafe_tau2_c1 | -3,46 |
| pv_cafe_p | 2 |
| pv_cafe_a0 | 13,75 |
| pv_cafe_gamma | -0,1396 |
| pv_cafe_mu_impl | 98,5 |
| pv_cafe_media | 108,6 |
| pv_cafe_tau1 | -1,05 |
| pv_cafe_tau1_c5 | -1,95 |
| pv_cafe_tau2_sem | -2,89 |
| pv_cafe_lb_sem | 0,17 |
| pv_cafe_lb_com | 0,95 |
| pv_cafe_kpss_short | 0,842 |
| pv_cafe_kpss_long | 0,452 |
| pv_cafe_kpss_c5 | 0,463 |
| pv_cafe_kpss_lag_s | 4 |
| pv_cafe_kpss_lag_l | 12 |
| pv_cafe_aic_100 | 1137,14 |
| pv_cafe_aic_200 | 1131,55 |
| pv_cafe_aic_101 | 1129,78 |
| pv_cafe_bic_100 | 1145,70 |
| pv_cafe_bic_200 | 1142,96 |
| pv_cafe_bic_101 | 1141,19 |
| pv_cafe_aic_112 | 1121,99 |
| pv_cafe_ar1 | 0,834 |
| pv_cafe_ma1 | 0,324 |
| pv_cafe_mean | 111,63 |
| pv_cafe_s2 | 378,4 |
| pv_cafe_raiz_ar | 1,199 |
| pv_cafe_raiz_ma | 3,09 |
| pv_cafe_lb_q | 2,98 |
| pv_cafe_lb_gl | 6 |
| pv_cafe_lb_p | 0,81 |
| pv_cafe_qui2_6 | 12,59 |
| pv_cafe_jb | 474,2 |
| pv_cafe_qui2_2 | 5,99 |
| pv_cafe_ass | 1,50 |
| pv_cafe_cur | 11,94 |
| pv_cafe_ml_p | 0,84 |
| pv_cafe_rmse_d0 | 18,96 |
| pv_cafe_mape_d0 | 12,85 |
| pv_cafe_rmse_d1 | 32,84 |
| pv_cafe_mape_d1 | 23,33 |
| pv_p1_q2_psi3 | 0,24 |
| pv_p1_q3_sinal | 0,25 |
| pv_p1_q3_gw0 | 6 |
| pv_p1_q3_gw1 | -2 |
| pv_p1_q3_theta | -0,382 |
| pv_p1_q3_rho1_arma | 0,125 |
-->
