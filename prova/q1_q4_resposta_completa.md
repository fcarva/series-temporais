---
title: "Questões 1 e 4 da P1 — a resposta completa, para copiar e depois escrever sozinho"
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
  - Questões 1 e 4 da P1 — resposta completa
---

# Questões 1 e 4 da P1: a resposta completa

A Q1 e a Q4 são as duas questões **de texto** da prova. Juntas valem 5,0 pontos, e delas vieram 0,6. Nenhuma tem conta difícil: o que se corrige é se a resposta **diz o que o item pergunta**, com os nomes certos. Esta nota traz, para cada item:

1. **o que o item pede**, com o verbo do enunciado;
2. **a ideia por trás**, para a resposta fazer sentido e não ser só decorada;
3. **a resposta completa**, escrita como vai na folha, para copiar;
4. **o esqueleto**, que é o que se guarda na cabeça.

No fim estão a escada de treino (seção 4), as variações que o professor pode fazer (seção 5) e a lista de conferência (seção 6). As versões curtas das mesmas respostas estão no [material completo da P1](p1_material_completo.md).

## 1. Como usar

| Passada | O que fazer | Com o quê na mesa |
|---|---|---|
| 1 | ler um item inteiro: o que pede, a ideia, a resposta | a nota |
| 2 | **copiar** a resposta completa, à mão | a nota aberta |
| 3 | escrever de novo, olhando só o **esqueleto** | só o esqueleto |
| 4 | escrever em folha branca, só com o enunciado | o enunciado da seção 2 ou da seção 3 |
| 5 | conferir pela lista da seção 6 e refazer só o que faltou | a seção 6 |

O tempo de prova é de cerca de 20 minutos para a Q1 e 15 para a Q4.

## 2. Questão 1 (2,5): Box-Jenkins para o consumo mensal

**O enunciado, em resumo.** Uma série **mensal** de consumo tem **raiz unitária na parte regular** e **padrão sazonal estacionário**. O objetivo é acompanhar e prever. Pede-se: a) as etapas da metodologia; b) os testes, com as hipóteses e o objetivo de cada um; c) a escolha entre quatro modelos, dados os AIC; d) a equação do modelo escolhido.

| Modelo | AIC |
|---|---|
| A: SARIMA$(1,0,1)(1,0,0)_{12}$ | $-50$ |
| B: SARIMA$(1,1,1)(1,0,0)_{12}$ | $-45$ |
| C: SARIMA$(0,0,1)(1,0,0)_{12}$ | $-60$ |
| D: SARIMA$(0,1,1)(0,0,0)_{12}$ | $-40$ |

**Antes de responder, traduza o enunciado.** As duas frases dele já decidem metade do modelo:

| O enunciado diz | Quer dizer | No nome do modelo |
|---|---|---|
| série mensal | o período sazonal é 12 | $s=12$ |
| raiz unitária na parte regular | precisa de uma diferença simples | $d=1$ |
| padrão sazonal estacionário | **há** sazonalidade, e ela não precisa de diferença | $D=0$, com $P$ ou $Q$ diferente de zero |

Escreva essas três linhas no rascunho antes de qualquer item. Os itens c) e d) saem delas.

### a) As etapas (0,5)

**O que o item pede.** *Descrever* as etapas: uma lista ordenada, com o que se faz em cada uma.

**A ideia.** Box-Jenkins é um ciclo de proposta e conferência. Propõe-se um modelo olhando os dados, estima-se, **confere-se se sobrou alguma estrutura nos resíduos** e, se sobrou, volta-se ao começo. Só um modelo aprovado nessa conferência serve para prever. O que faz dele um ciclo é a volta.

**A resposta completa, como vai na folha:**

> A metodologia de Box-Jenkins tem quatro etapas, percorridas em ciclo.
>
> **1. Identificação.** Escolhem-se as ordens $(p,d,q)(P,D,Q)_{12}$.
> - Olha-se o gráfico da série: tendência, sazonalidade, mudança de variância.
> - Decide-se o $d$ com um teste de raiz unitária (ADF) e o $D$ pelo comportamento da FAC nas defasagens 12, 24, 36.
> - Com a série já estacionária, a FAC e a FACP sugerem $p$ e $q$ nas primeiras defasagens e $P$ e $Q$ nas defasagens sazonais.
>
> **2. Estimação.** Estimam-se os modelos candidatos por máxima verossimilhança. Comparam-se pelo AIC e pelo BIC, e confere-se a significância dos coeficientes.
>
> **3. Diagnóstico.** Os resíduos do modelo escolhido devem ser ruído branco: sem autocorrelação (Ljung-Box), com variância constante (ARCH) e, para os intervalos de previsão, normais (Jarque-Bera). Se o diagnóstico falha, **volta-se à identificação**.
>
> **4. Previsão.** Com o modelo aprovado, preveem-se os próximos meses, com intervalo de confiança, e avalia-se o erro fora da amostra por RMSE e MAPE.

**Nesta série:** a identificação dá $d=1$ e $D=0$, que é o que o enunciado informa.

**O esqueleto:** *identificação* (gráfico, ADF, FAC e FACP) → *estimação* (MV, AIC e BIC) → *diagnóstico* (resíduos ruído branco; senão volta) → *previsão* (RMSE e MAPE).

> [!WARNING]
> **Os dois descuidos que custaram ponto**
> - O teste de raiz unitária é da **identificação**, não da estimação. Ele decide o $d$ antes de qualquer modelo ser estimado.
> - O **diagnóstico** e a **volta** não podem faltar: são eles que fazem da lista um ciclo.

### b) Os testes (0,75)

**O que o item pede.** *Citar* os testes, com $H_0$, $H_1$ e o objetivo de cada um. É item de **nomes**: uma resposta que fala de AIC, RMSE e máxima verossimilhança, sem nomear um teste, vale zero.

**A ideia.** Cada etapa do ciclo faz uma pergunta, e cada teste responde uma delas:

| A pergunta | O teste |
|---|---|
| preciso diferenciar a série? | ADF |
| sobrou memória nos resíduos? | Ljung-Box |
| os intervalos de previsão valem? | Jarque-Bera |
| a variância dos resíduos é constante? | ARCH-LM |

**A resposta completa, como vai na folha.** Uma tabela e uma frase embaixo:

| Teste | Etapa | $H_0$ | $H_1$ | Objetivo |
|---|---|---|---|---|
| ADF (Dickey-Fuller aumentado) | identificação | a série tem raiz unitária, $\gamma=0$ | a série é estacionária, $\gamma\lt0$ | decidir o $d$ |
| Ljung-Box | diagnóstico | resíduos sem autocorrelação, $\rho_1=\dots=\rho_K=0$ | alguma $\rho_k\ne0$ | conferir se o modelo captou toda a dinâmica |
| Jarque-Bera | diagnóstico | resíduos normais | resíduos não normais | validar os intervalos de previsão |
| ARCH-LM | diagnóstico | resíduos homocedásticos | variância condicional muda no tempo | conferir a variância constante |

> No ADF, **rejeitar** $H_0$ indica série estacionária, $d=0$; não rejeitar indica $d=1$. Nos três testes de diagnóstico, o que se quer é **não rejeitar** $H_0$: o modelo é adequado quando os resíduos passam nos três.

**Para completar, se sobrar tempo.** A prova nota 7 listou também o Phillips-Perron e o KPSS, e ganhou o item inteiro:

| Teste | $H_0$ | $H_1$ | Para quê |
|---|---|---|---|
| Phillips-Perron | raiz unitária | estacionária | o mesmo do ADF, corrigindo a autocorrelação sem defasagens |
| KPSS | **estacionária** | raiz unitária | confirmar o ADF com a hipótese nula invertida |

**A regra de decisão de cada um**, caso o item peça "como se decide":

| Teste | Estatística | Rejeita $H_0$ quando |
|---|---|---|
| ADF | $\tau$, a razão $t$ de $\widehat\gamma$ | $\tau$ é **menor** que o crítico de Dickey-Fuller |
| Ljung-Box | $Q=T(T+2)\sum_{k=1}^{K}\dfrac{\widehat\rho_k^{\,2}}{T-k}$ | $Q$ é maior que o crítico da $\chi^2_{K-p-q}$ |
| Jarque-Bera | $JB=\dfrac{T}{6}\Big(S^2+\dfrac{(C-3)^2}{4}\Big)$, com assimetria $S$ e curtose $C$ | $JB$ é maior que o crítico da $\chi^2_2$ |
| ARCH-LM | $T\cdot R^2$ da regressão de $\widehat\varepsilon_t^{\,2}$ em $m$ defasagens suas | $T\cdot R^2$ é maior que o crítico da $\chi^2_m$ |

**O esqueleto:** quatro linhas, **ADF, Ljung-Box, Jarque-Bera, ARCH**; o primeiro na identificação, os outros três nos resíduos; em cada linha, $H_0$, $H_1$ e para quê.

### c) A escolha do modelo (0,75)

**O que o item pede.** *Escolher e justificar.* A justificativa vale mais que a escolha.

**A ideia.** O AIC responde "qual destes modelos descreve melhor **esta** série?". Modelos com $d$ diferente não descrevem a mesma série: com $d=0$ modela-se o nível $y_t$; com $d=1$, a variação $\Delta y_t$. As verossimilhanças são de dados diferentes, e os AIC não se comparam. Por isso a ordem é fixa: **primeiro o enunciado e os testes decidem $d$ e $D$; só depois o AIC desempata entre os que sobraram.**

**A resposta completa, como vai na folha:**

> O modelo escolhido é o **B, SARIMA$(1,1,1)(1,0,0)_{12}$**.
>
> 1. A série tem raiz unitária na parte regular: o modelo precisa de $d=1$. Isso elimina A e C, que têm $d=0$. Aplicados a uma série com raiz unitária, eles tratariam como estacionária uma série que não é.
> 2. A série tem padrão sazonal estacionário: o modelo precisa de parte sazonal, com $D=0$. Isso elimina D, que não tem nenhum termo sazonal ($P=D=Q=0$) e deixaria a sazonalidade nos resíduos.
> 3. Resta o modelo B: $d=1$ para a raiz unitária, e $P=1$ com $D=0$ para a sazonalidade estacionária.
> 4. O menor AIC é o do modelo C, $-60$, mas ele **não é comparável** com o de B: com $d$ diferente, a série modelada não é a mesma. O AIC só ordena modelos com o mesmo $d$ e o mesmo $D$.

**O quadro que resume a eliminação:**

| Modelo | $d=1$? | Parte sazonal com $D=0$? | Fica? |
|---|---|---|---|
| A, $-50$ | não | sim | sai |
| B, $-45$ | sim | sim | **fica** |
| C, $-60$ | não | sim | sai |
| D, $-40$ | sim | não tem parte sazonal | sai |

**O esqueleto:** *$d=1$ tira A e C; a sazonalidade tira D; sobra B; o AIC de C não se compara.*

> [!CAUTION]
> **A armadilha da questão**
> O menor AIC foi posto num modelo que contraria o enunciado. Quem responde "o de menor AIC" cai nela, e foi o que a minha folha fez. Na aula prática do café a armadilha volta com o sinal trocado: o menor AIC é o do modelo com $d=1$, e os testes dão $d=0$. Ver [o código do professor, seção 6](codigo_professor.md).

### d) A equação (0,5)

**O que o item pede.** *Escrever* a equação do modelo escolhido, **com os polinômios por extenso**. A forma compacta $\phi(B)\Phi(B)(1-B)y_t=\theta(B)a_t$ valeu 0,1 de 0,5 na prova nota 7, com a anotação "Definir…".

**A ideia.** Cada número não nulo do nome do modelo vira **um fator**. Tudo o que é AR e diferença multiplica o $y_t$, à esquerda. Tudo o que é MA multiplica o choque, à direita.

$$
\underbrace{\phi(L)}_{p}\ \underbrace{\Phi(L^s)}_{P}\ \underbrace{(1-L)^d}_{d}\ \underbrace{(1-L^s)^D}_{D}\ y_t=\underbrace{\theta(L)}_{q}\ \underbrace{\Theta(L^s)}_{Q}\ \varepsilon_t
$$

**A tradução do SARIMA$(1,1,1)(1,0,0)_{12}$, letra por letra:**

| Letra | Valor | Fator | Lado |
|---|---|---|---|
| $p$ | 1 | $(1-\phi_1L)$ | esquerdo |
| $d$ | 1 | $(1-L)$ | esquerdo |
| $q$ | 1 | $(1+\theta_1L)$ | direito |
| $P$ | 1 | $(1-\Phi_1L^{12})$ | esquerdo |
| $D$ | 0 | nenhum | — |
| $Q$ | 0 | nenhum | — |

**A resposta completa, como vai na folha:**

> Com $L$ o operador de defasagem, $L^ky_t=y_{t-k}$, e $\varepsilon_t\sim RB(0,\sigma^2)$, o SARIMA$(1,1,1)(1,0,0)_{12}$ é

$$
\begin{aligned}
\text{(1)}\quad & (1-\phi_1L)(1-\Phi_1L^{12})(1-L)\,y_t=(1+\theta_1L)\,\varepsilon_t && [\text{um fator por letra}]\\
\text{(2)}\quad & (1-\phi_1L)(1-L)=1-(1+\phi_1)L+\phi_1L^2 && [\text{multiplica dois a dois}]\\
\text{(3)}\quad & \big(1-(1+\phi_1)L+\phi_1L^2\big)(1-\Phi_1L^{12}) && [\text{falta o fator sazonal}]\\
\text{(4)}\quad & =1-(1+\phi_1)L+\phi_1L^2-\Phi_1L^{12}+\Phi_1(1+\phi_1)L^{13}-\phi_1\Phi_1L^{14} && [\text{os expoentes somam}]\\
\text{(5)}\quad & y_t=(1+\phi_1)y_{t-1}-\phi_1y_{t-2}+\Phi_1y_{t-12}-\Phi_1(1+\phi_1)y_{t-13} && [\text{isola: troca os sinais}]\\
& \phantom{y_t=}+\phi_1\Phi_1y_{t-14}+\varepsilon_t+\theta_1\varepsilon_{t-1} &&
\end{aligned}
$$

> em que $\phi_1$ é o coeficiente autorregressivo regular, $\Phi_1$ o autorregressivo sazonal e $\theta_1$ o de médias móveis, com $\lvert\phi_1\rvert\lt1$, $\lvert\Phi_1\rvert\lt1$ e $\lvert\theta_1\rvert\lt1$.

**Como se lê a linha (1).** $(1-L)y_t$ é a **variação mensal** do consumo. O fator $(1-\phi_1L)$ diz que a variação deste mês depende da do mês passado. O fator $(1-\Phi_1L^{12})$ diz que ela depende também da do mesmo mês do ano anterior. À direita, $\theta_1$ diz que o choque do mês passado ainda pesa.

**A conferência, em dez segundos.** Com $d=1$, os coeficientes de $y$ na linha (5) somam 1:

$$
(1+\phi_1)-\phi_1+\Phi_1-\Phi_1(1+\phi_1)+\phi_1\Phi_1=1
$$

Com $\phi_1=0{,}5$ e $\Phi_1=0{,}4$: $1{,}5-0{,}5+0{,}4-0{,}6+0{,}2=1$. Se a soma não der 1, há sinal trocado na expansão.

**Se o tempo estiver curto,** a linha (1) com a frase que define os símbolos já é a resposta. As linhas (2) a (5) são a forma expandida, que mostra as defasagens $1$, $2$, $12$, $13$ e $14$.

**Sobre a notação.** O enunciado pode usar $B$ no lugar de $L$ e $a_t$ no lugar de $\varepsilon_t$: copie a dele. O sinal do MA também pode vir como $(1-\theta_1L)$; o que importa é dizer qual se usa e manter até o fim.

**O esqueleto:** *AR regular × AR sazonal × diferença, no $y$; MA no choque; defina os símbolos.*

> [!WARNING]
> **O erro da minha folha**
> Escrevi $(1-L\theta)(1-L^{12}\phi)y_t=(1-L)\varepsilon_t$: o $\theta$ foi para o lado do $y$, e a diferença foi para o lado do choque. A diferença **sempre** fica no $y$: é a série que se diferencia, não o choque.

## 3. Questão 4 (2,5): Dickey-Fuller no log do consumo trimestral

**O enunciado, em resumo.** Para o log do consumo trimestral, com $T=100$, aplicou-se o ADF com $p=2$ defasagens, escolhidas pelo AIC, e o Ljung-Box não rejeitou a ausência de autocorrelação nos resíduos. A tabela traz:

| Modelo | Estatística | Valor | Crítico de 5% |
|---|---|---|---|
| III, constante e tendência | $\tau_3$; $\phi_3$ | $-2{,}10$; $2{,}40$ | $-3{,}45$; $6{,}49$ |
| II, só constante | $\tau_2$; $\phi_1$ | $-1{,}20$; $5{,}80$ | $-2{,}89$; $4{,}71$ |
| I, sem nada | $\tau_1$ | $0{,}85$ | $-1{,}95$ |

Pede-se: a) por que entram as defasagens $\Delta y_{t-i}$ e o que acontece se forem omitidas; b) pelo procedimento sequencial, se há raiz unitária e que termos determinísticos ficam.

**A regressão do teste**, que se escreve no topo da folha antes de qualquer item:

$$
\Delta y_t=a_0+\gamma\,y_{t-1}+a_2\,t+\sum_{i=1}^{p}\beta_i\,\Delta y_{t-i}+\varepsilon_t
$$

| Termo | Nome | O que representa |
|---|---|---|
| $a_0$ | constante | com raiz unitária, é o drift; sem raiz unitária, carrega a média |
| $\gamma\,y_{t-1}$ | o termo do teste | $\gamma=0$ é a raiz unitária; $\gamma\lt0$ é a estacionariedade |
| $a_2\,t$ | tendência determinística | crescimento ao longo de uma reta fixa |
| $\sum\beta_i\Delta y_{t-i}$ | defasagens aumentadas | a dinâmica de curto prazo: é o "A" do ADF |

Os três modelos da tabela são a mesma regressão com termos a menos: o III tem tudo; o II não tem $a_2t$; o I não tem $a_0$ nem $a_2t$.

### a) As defasagens (cerca de 1,0)

**O que o item pede.** *Explicar* duas coisas: **por que** as defasagens entram e **o que acontece** sem elas. É item de definição, sem conta. A conclusão da cadeia ("a série é I(1)…") **não** responde este item: ela é do item b).

**A ideia.** A tabela de Dickey-Fuller é uma régua construída supondo que o erro da regressão é ruído branco. Se a série tem mais dinâmica do que um AR(1), essa dinâmica sobra no erro, e a régua deixa de servir. As defasagens entram para **absorver essa dinâmica**. Elas não são o objeto do teste: são a limpeza que torna o teste válido.

**De onde elas vêm, numa conta de três linhas.** Tome um AR(2), para ver que a defasagem aparece sozinha:

$$
\begin{aligned}
\text{(1)}\quad & y_t=\phi_1y_{t-1}+\phi_2y_{t-2}+\varepsilon_t && [\text{o AR(2)}]\\
\text{(2)}\quad & \Delta y_t=(\phi_1-1)\,y_{t-1}+\phi_2y_{t-2}+\varepsilon_t && [\text{subtrai } y_{t-1} \text{ dos dois lados}]\\
\text{(3)}\quad & \Delta y_t=(\phi_1+\phi_2-1)\,y_{t-1}-\phi_2\,\Delta y_{t-1}+\varepsilon_t && [y_{t-2}=y_{t-1}-\Delta y_{t-1}]
\end{aligned}
$$

A linha (3) é a regressão do ADF com uma defasagem: $\gamma=\phi_1+\phi_2-1$ e $\beta_1=-\phi_2$. Tira-se daí:
- a raiz unitária, $\phi_1+\phi_2=1$, é exatamente $\gamma=0$;
- se a regressão for rodada **sem** o $\Delta y_{t-1}$, o termo $-\phi_2\Delta y_{t-1}$ não some: ele vai para dentro do erro, que fica autocorrelacionado;
- no caso geral, um AR($p+1$) em nível pede $p$ defasagens de $\Delta y_t$. Com $p=2$, a prova trata a série como um AR(3).

**A resposta completa, como vai na folha.** São as seis frases do quadro do professor, três e três:

> **As defasagens $\Delta y_{t-i}$ entram porque:**
> 1. os valores críticos de Dickey-Fuller, do $\tau$ e do $\phi$, foram construídos supondo que o erro $\varepsilon_t$ da regressão é ruído branco;
> 2. se $y_t$ é um AR de ordem maior que 1, a dinâmica que a regressão não modela fica em $\varepsilon_t$, que sai autocorrelacionado;
> 3. as defasagens $\sum_{i=1}^{p}\beta_i\Delta y_{t-i}$ absorvem essa dinâmica e devolvem $\varepsilon_t\sim RB$. Confere-se com o Ljung-Box nos resíduos, e escolhe-se o $p$ por AIC ou BIC. Aqui, $p=2$ bastou: o Ljung-Box não rejeitou.
>
> **Se forem omitidas:**
> 1. o erro $\varepsilon_t$ fica autocorrelacionado;
> 2. a estatística $\tau$ deixa de seguir a distribuição tabelada de Dickey-Fuller;
> 3. a inferência sobre $\gamma$ fica invalidada: o teste rejeita, ou deixa de rejeitar, com a probabilidade errada, e a conclusão sobre a raiz unitária não é confiável.

**Uma frase a mais, que mostra domínio:** defasagens de menos distorcem o tamanho do teste; defasagens demais gastam graus de liberdade e tiram poder. Por isso o $p$ se escolhe por critério de informação, conferindo os resíduos.

**O esqueleto:** *tabela supõe RB → AR maior deixa dinâmica no erro → defasagens absorvem (Ljung-Box)*; *sem elas: erro autocorrelacionado → $\tau$ fora da tabela → inferência inválida.*

### b) A cadeia sequencial (cerca de 1,5)

**O que o item pede.** *Concluir*, pelo procedimento sequencial: há raiz unitária? Que termos determinísticos ficam? Cada passo com a **hipótese**, a **comparação** e a **decisão**, e no fim o **modelo**.

**A ideia.** São duas perguntas misturadas, e a cadeia existe para separá-las:
- os $\tau$ perguntam **"há raiz unitária?"**: testam $\gamma=0$;
- os $\phi$ perguntam **"este termo determinístico faz falta?"**: testam $\gamma=0$ junto com o termo.

Começa-se pelo modelo mais geral, o III, porque deixar de fora um termo que existe estraga o teste. E vai-se tirando o que não faz falta, porque termo sobrando tira poder: o crítico fica mais exigente ($-3{,}45$, depois $-2{,}89$, depois $-1{,}95$).

**As duas regras de decisão.** Erre uma e a cadeia inteira sai errada:

| Estatística | Tipo | Rejeita $H_0$ quando | Por quê |
|---|---|---|---|
| $\tau$ | razão $t$, unicaudal à esquerda | $\tau$ é **menor** que o crítico (mais negativo) | a alternativa é $\gamma\lt0$ |
| $\phi$ | tipo $F$ | $\phi$ é **maior** que o crítico | um $F$ só rejeita para valores grandes |

Os críticos são os de Dickey-Fuller, nunca os da $t$ e da $F$ comuns: sob raiz unitária, a razão $t$ não tem distribuição $t$.

**A resposta completa, como vai na folha:**

| Passo | Modelo | $H_0$ | Comparação | Decisão |
|---|---|---|---|---|
| 1, $\tau_3$ | III | $\gamma=0$ | $-2{,}10\gt-3{,}45$ | não rejeita a raiz unitária |
| 2, $\phi_3$ | III | $\gamma=a_2=0$ | $2{,}40\lt6{,}49$ | não rejeita: a tendência sai; vai-se ao modelo II |
| 3, $\tau_2$ | II | $\gamma=0$ | $-1{,}20\gt-2{,}89$ | não rejeita a raiz unitária |
| 4, $\phi_1$ | II | $a_0=\gamma=0$ | $5{,}80\gt4{,}71$ | **rejeita**: a constante fica; para-se no modelo II |

> **Conclusão.** O log do consumo **tem raiz unitária**: o $\tau$ não rejeita $\gamma=0$ no modelo III nem no II. **Não há tendência determinística**: o $\phi_3$ não rejeita $\gamma=a_2=0$. **Há constante**: o $\phi_1$ rejeita $a_0=\gamma=0$ e, como o $\tau_2$ não rejeitou $\gamma=0$, o que derruba a hipótese conjunta é $a_0\ne0$. A série é um processo I(1) com drift, isto é, diferença-estacionária, e deve ser diferenciada uma vez. O modelo que fica é

$$
\Delta y_t=a_0+\sum_{i=1}^{2}\beta_i\,\Delta y_{t-i}+\varepsilon_t,\qquad a_0\ne0
$$

> O modelo I, com $\tau_1$, não é usado: a cadeia parou no II, porque a constante ficou.

**As três conferências do modelo final**, antes de entregar:

| Confira | Por quê |
|---|---|
| tem $a_0$ | o passo 4 manteve a constante |
| **não** tem $\gamma\,y_{t-1}$ | a cadeia concluiu $\gamma=0$ |
| **não** tem $a_2\,t$ | o passo 2 tirou a tendência |

Na minha folha, o modelo final saiu como $\Delta y_t=\gamma y_{t-1}+\sum\beta_i\Delta y_{t-i}$: sem a constante que a cadeia manteve e com o $\gamma y_{t-1}$ que ela zerou. As três conferências pegam esse erro.

**Como se interpreta a conclusão**, em três frases que valem escrever:
1. **Raiz unitária:** os choques no consumo têm efeito **permanente** sobre o nível; a série não volta a uma média nem a uma reta fixa.
2. **Drift:** com $a_0\ne0$, o nível cresce em média a cada trimestre. Como a série está em log, $\Delta y_t$ é aproximadamente a taxa de crescimento trimestral do consumo, e a média dela é $a_0/(1-\beta_1-\beta_2)$.
3. **Para a Q1:** o resultado dá $d=1$. Com $p=2$, o modelo final é um ARIMA$(2,1,0)$ com constante para o log do consumo.

**O refino, numa linha.** Depois que o $\phi_1$ mantém a constante, o $\gamma$ pode ser testado pela normal: $-1{,}20\gt-1{,}645$, e continua sem rejeitar. A conclusão não muda. Use só se o enunciado pedir "todos os passos".

**O esqueleto:** *$\tau_3$ não rejeita → $\phi_3$ não rejeita, sai a tendência → $\tau_2$ não rejeita → $\phi_1$ rejeita, fica a constante → I(1) com drift → $\Delta y_t=a_0+\sum\beta_i\Delta y_{t-i}+\varepsilon_t$.*

### O mapa completo da cadeia

A prova original percorre um só caminho. A substitutiva pode sair por outro, e na aula prática do café o caminho foi diferente. Este é o mapa inteiro:

| Passo | Teste | Se **rejeita** | Se **não rejeita** |
|---|---|---|---|
| 1 | $\tau_3$ | **fim:** estacionária em torno de uma tendência; $d=0$, com tendência no modelo | vai ao passo 2 |
| 2 | $\phi_3$ | a tendência fica; a raiz unitária se confere pela normal | a tendência sai; vai ao passo 3 |
| 3 | $\tau_2$ | **fim:** estacionária em torno da média; $d=0$, com constante | vai ao passo 4 |
| 4 | $\phi_1$ | **fim:** raiz unitária **com drift**; $d=1$, com constante | a constante sai; vai ao passo 5 |
| 5 | $\tau_1$ | **fim:** estacionária de média zero; $d=0$ | **fim:** raiz unitária sem drift; $d=1$, sem constante |

A P1 termina no passo 4, rejeitando. O café termina no passo 3, rejeitando: $\tau_2=-2{,}93$ contra $-2{,}88$. Ver [o código do professor, seção 3](codigo_professor.md).

## 4. A escada de treino

Para cada um dos seis itens (Q1 a, b, c, d; Q4 a, b), suba os degraus em ordem. Só passe ao seguinte quando o anterior sair sem travar.

| Degrau | O que fazer | Pronto quando |
|---|---|---|
| 1. Copiar | copiar a "resposta completa" à mão, lendo em voz alta o porquê de cada frase | copiou inteira, sem pular linha |
| 2. Com o esqueleto | fechar a nota; escrever a resposta olhando só a linha do esqueleto | todas as frases saíram, em qualquer redação |
| 3. Folha branca | só o enunciado na mesa; escrever a resposta | passou na lista da seção 6 |
| 4. Com relógio | Q1 inteira em 20 minutos; Q4 inteira em 15 | no tempo e passando na lista |
| 5. Com torção | responder as variações da seção 5 | acertou o caminho sem olhar o mapa |

**A ordem que recomendo:** Q4 a), Q1 b), Q4 b), Q1 c), Q1 d), Q1 a). Os dois primeiros são os que valeram zero e se resolvem só com memória: seis frases e uma tabela.

**Todos os esqueletos juntos**, para copiar num cartão:

| Item | Esqueleto |
|---|---|
| Q1 a) | identificação (gráfico, ADF, FAC e FACP) → estimação (MV, AIC e BIC) → diagnóstico (resíduos RB; senão volta) → previsão (RMSE e MAPE) |
| Q1 b) | ADF, Ljung-Box, Jarque-Bera, ARCH: etapa, $H_0$, $H_1$, objetivo |
| Q1 c) | $d=1$ tira os de $d=0$; a sazonalidade tira o sem parte sazonal; sobra um; AIC não compara $d$ diferentes |
| Q1 d) | AR regular × AR sazonal × diferença no $y$; MA no choque; definir os símbolos; expandir |
| Q4 a) | tabela supõe RB → dinâmica no erro → defasagens absorvem; sem elas: autocorrelação → $\tau$ fora da tabela → inferência inválida |
| Q4 b) | $\tau_3$, $\phi_3$, $\tau_2$, $\phi_1$: hipótese, comparação, decisão; conclusão; modelo final com as três conferências |

## 5. Como o professor pode torcer

A substitutiva tende a repetir a estrutura com outros dados. Para cada variação, responda antes de ler a resposta.

### Na Q1

**V1. O enunciado diz "série trimestral, estacionária na parte regular, com raiz unitária sazonal".** Que ordens ele fixa?
- $s=4$, $d=0$ e $D=1$. O filtro do item c) passa a eliminar os modelos com $d=1$ e os com $D=0$.

**V2. Dois modelos sobrevivem ao filtro, com AIC $-45$ e $-48$.** Qual fica?
- O de $-48$. Com o mesmo $d$ e o mesmo $D$, o AIC compara, e o menor ganha. Diga isso: "entre os que atendem ao enunciado, o de menor AIC".

**V3. Pede-se a equação do SARIMA$(0,1,1)(0,1,1)_{12}$.**

$$
\begin{aligned}
\text{(1)}\quad & (1-L)(1-L^{12})\,y_t=(1+\theta_1L)(1+\Theta_1L^{12})\,\varepsilon_t && [\text{um fator por letra}]\\
\text{(2)}\quad & (1-L-L^{12}+L^{13})\,y_t=(1+\theta_1L+\Theta_1L^{12}+\theta_1\Theta_1L^{13})\,\varepsilon_t && [\text{multiplica}]\\
\text{(3)}\quad & y_t=y_{t-1}+y_{t-12}-y_{t-13}+\varepsilon_t+\theta_1\varepsilon_{t-1}+\Theta_1\varepsilon_{t-12}+\theta_1\Theta_1\varepsilon_{t-13} && [\text{isola}]
\end{aligned}
$$

- A conferência: com duas diferenças, os coeficientes de $y$ somam $1+1-1=1$.

**V4. O Ljung-Box dos resíduos rejeita $H_0$.** O que se faz?
- O modelo não captou toda a dinâmica. Volta-se à identificação e revêem-se as ordens, olhando em que defasagens a FAC dos resíduos sai da banda.

**V5. O Jarque-Bera rejeita, e o Ljung-Box não.** O modelo serve?
- Serve para a previsão pontual: a dinâmica está captada. Os **intervalos** de previsão, que supõem normalidade, ficam sob suspeita. No café foi exatamente assim.

### Na Q4

Use os críticos de $T=100$ da tabela da prova. Em cada caso, diga o caminho, a conclusão e o modelo.

**V6. $\tau_3=-3{,}80$.**
- $-3{,}80\lt-3{,}45$: rejeita no passo 1. Fim. A série é estacionária em torno de uma tendência determinística; $d=0$, e modela-se o nível com constante e tendência.

**V7. $\tau_3=-2{,}50$; $\phi_3=3{,}10$; $\tau_2=-3{,}20$.**
- $\tau_3$ não rejeita; $\phi_3\lt6{,}49$ tira a tendência; $-3{,}20\lt-2{,}89$ **rejeita** no passo 3. Fim. Estacionária em torno da média; $d=0$. O $\phi_1$ não é consultado, e a constante **não** é drift: ela carrega a média, $a_0=-\gamma\mu$. É o caminho do café.

**V8. $\tau_3=-1{,}90$; $\phi_3=2{,}20$; $\tau_2=-1{,}50$; $\phi_1=3{,}00$; $\tau_1=-0{,}60$.**
- Nada rejeita: $\phi_1\lt4{,}71$ tira a constante, e $-0{,}60\gt-1{,}95$ não rejeita no modelo I. Raiz unitária **sem** drift: $\Delta y_t=\sum\beta_i\Delta y_{t-i}+\varepsilon_t$.

**V9. Igual à V8, mas com $\tau_1=-2{,}40$.**
- $-2{,}40\lt-1{,}95$: rejeita no passo 5. Estacionária, de média zero; $d=0$.

**V10. "O teste foi feito sem defasagens e o Ljung-Box rejeitou."** O que se conclui?
- Nada sobre a raiz unitária: o erro está autocorrelacionado, e o $\tau$ não segue a tabela. Refaz-se o teste com defasagens, até o Ljung-Box não rejeitar.

**V11. "O teste diz que há raiz unitária. E a primeira diferença?"**
- Aplica-se o ADF a $\Delta y_t$. Se rejeitar, $\Delta y_t$ é estacionária e $y_t$ é I(1). Se não rejeitar, a série pode ser I(2).

## 6. A lista de conferência

Depois de escrever em folha branca, marque o que está na sua folha. Cada linha é um pedaço de ponto.

**Q1**

| Item | Está na folha? |
|---|---|
| a) | as quatro etapas, com o nome de cada uma |
| a) | o ADF e a FAC e FACP **na identificação** |
| a) | o diagnóstico dos resíduos, com a volta à identificação |
| a) | a previsão com avaliação do erro |
| b) | os quatro testes **pelo nome** |
| b) | $H_0$ e $H_1$ de cada um |
| b) | o objetivo e a etapa de cada um |
| c) | o modelo B, nomeado |
| c) | $d=1$ pela raiz unitária, eliminando A e C |
| c) | a parte sazonal com $D=0$, eliminando D |
| c) | a frase: o AIC não compara modelos com $d$ diferente |
| d) | os polinômios **por extenso**, não só $\phi(L)$ |
| d) | AR e diferença no $y$; MA no choque |
| d) | os símbolos definidos e $\varepsilon_t\sim RB$ |
| d) | a forma expandida, com a soma dos coeficientes igual a 1 |

**Q4**

| Item | Está na folha? |
|---|---|
| a) | a resposta fala **das defasagens**, não da conclusão do teste |
| a) | os críticos supõem erro ruído branco |
| a) | a dinâmica não modelada vai para o erro |
| a) | as defasagens absorvem; confere-se pelo Ljung-Box |
| a) | sem elas: autocorrelação, $\tau$ fora da tabela, inferência inválida |
| b) | a hipótese nula de **cada** passo |
| b) | a comparação com o número e o crítico, e a decisão |
| b) | a tendência sai, pelo $\phi_3$ |
| b) | a constante fica, pelo $\phi_1$, com o porquê |
| b) | "raiz unitária com drift; I(1); diferenciar uma vez" |
| b) | o modelo final **com** $a_0$, **sem** $\gamma y_{t-1}$ e **sem** $a_2t$ |

<!-- conferência numérica
| chave_R | nota |
|---|---|
| pv_p1_q1_c1 | 1,5 |
| pv_p1_q1_c2 | -0,5 |
| pv_p1_q1_c12 | 0,4 |
| pv_p1_q1_c13 | -0,6 |
| pv_p1_q1_c14 | 0,2 |
| pv_df_tau3_5 | -3,45 |
| pv_df_phi3_5 | 6,49 |
| pv_df_tau2_5 | -2,89 |
| pv_df_phi1_5 | 4,71 |
| pv_df_tau1_5 | -1,95 |
| pv_df_normal_5 | -1,645 |
| pv_p1_q4_decisao | 2 |
| pv_cafe_tau2 | -2,93 |
| pv_cafe_tau2_c5 | -2,88 |
| pv_q14_var_a | 1 |
| pv_q14_var_b | 1 |
| pv_q14_var_c | 2 |
| pv_q14_var_d | 1 |
-->
