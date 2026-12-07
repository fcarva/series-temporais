---
title: "P1 — o material completo: a prova, a correção, a resolução de cada questão e o treino para 09/12"
disciplina: Econometria II (PPGEco/UFES)
professor: Guilherme Pereira
periodo: 2026
prova: "09/12/2026"
lista: LST
aulas: "AU02; AU03; AU04; AU05; aula prática de 01/12"
status: verificado
verificacao:
  derivacao: ok
  numerica: ok
tags:
  - series-temporais
  - mestrado/ppgeco
  - prova
aliases:
  - P1 — material completo
---

# P1: o material completo

Este é o ponto de entrada de tudo o que existe sobre a P1 de 05/11 e a substitutiva de 09/12. Ele junta, questão por questão, **o que se pediu, a resposta como vai na folha, a resolução do quadro do professor, o que a minha folha tinha e a regra que impede o erro de voltar**. As duas questões de conta têm a derivação inteira, sem pulo, em notas próprias: a [Q2](q2_derivacao_completa.md) e a [Q3](q3_derivacao_completa.md). As duas questões de texto, Q1 e Q4, estão aqui na versão curta, têm a [resposta completa, com a escada de treino](q1_q4_resposta_completa.md), e aparecem feitas no R em [o código do professor](codigo_professor.md).

## 1. Como usar

| Se você tem | Faça |
|---|---|
| 10 minutos | a seção 2 (o quadro da prova) e a seção 7 (as cinco regras) |
| 1 hora | as seções 3 e 6: Q1 e Q4, que somam 5,0 pontos e dos quais vieram 0,6 |
| uma tarde | Q2 e Q3 nas notas próprias, cobrindo e refazendo; depois a [prova gêmea](substitutiva.md) |
| a véspera | só as "respostas como vão na folha" das seções 3 a 6, em folha branca |

No papel, tudo isto está num volume só, `caderno_p1_material_completo.pdf`, na pasta `caderno/pdf/`.

## 2. A prova num quadro

Quatro questões, 10 pontos. **Nota: 4,0.**

| Questão | Tema | Vale | Nota | O que faltou | Onde está a resolução |
|---|---|---|---|---|---|
| Q1 | Box-Jenkins e SARIMA para consumo mensal | 2,5 | 0,6 | os testes nomeados; o filtro pelo enunciado antes do AIC; o molde da equação | seção 3 |
| Q2 | ARMA(1,2): raízes e autocovariâncias | 3,0 | 2,5 | dois termos zerados sem poder | seção 4 e [Q2 completa](q2_derivacao_completa.md) |
| Q3 | $z_t=x_t+2v_t$: autocovariância e estacionariedade | 3,0 | 0,9 | os números depois da fórmula; as três condições de $z_t$ | seção 5 e [Q3 completa](q3_derivacao_completa.md) |
| Q4 | Dickey-Fuller no log do consumo | 2,5 | 0 | responder o que cada item pergunta | seção 6 |

**O que a correção mostrou.** Dos 6,0 pontos perdidos, só 0,5 foi erro de conta. Cerca de 4,5 foram itens em que a folha tinha o raciocínio e **não tinha a resposta ao que o item pergunta**. O treino, então, é de resposta, não de matéria nova.

### De onde vem cada parte deste material

| Fonte | O que entrou | Onde |
|---|---|---|
| a folha devolvida, com as marcas do professor | a nota por item e a primeira linha errada de cada questão | [correção definitiva](correcao_p1.md) |
| o quadro da correção em sala e as anotações de um colega | a resposta do professor para Q4 a), Q1 a) e b), Q2 b) e Q3 | seções 3 a 6, nos blocos "A resolução do quadro" |
| a prova de um colega que tirou 7 | os pesos por item da Q1 e da Q4 | [correção, seção 6](correcao_p1.md) |
| a aula prática de 01/12, do café | o ciclo e a cadeia feitos no R | [o código do professor](codigo_professor.md) |
| os slides e a lista | a notação e as demonstrações | [apostila](../apostila/README.md) e [lista comentada](../lista_comentada/README.md) |

## 3. Questão 1 (2,5): Box-Jenkins para consumo mensal

**O enunciado, em resumo.** Uma série mensal de consumo tem **raiz unitária na parte regular** e **padrão sazonal estacionário**. O objetivo é acompanhar e prever. Pede-se: a) as etapas do ciclo; b) os testes, com $H_0$, $H_1$ e objetivo; c) a escolha entre quatro SARIMA, dados os AIC; d) a equação do modelo escolhido.

| Modelo | AIC |
|---|---|
| $(1,0,1)(1,0,0)_{12}$ | $-50$ |
| $(1,1,1)(1,0,0)_{12}$ | $-45$ |
| $(0,0,1)(1,0,0)_{12}$ | $-60$ |
| $(0,1,1)(0,0,0)_{12}$ | $-40$ |

Os pesos, lidos de uma prova corrigida: 0,5; 0,75; 0,75; 0,5.

### a) As etapas (0,5)

**A resposta como vai na folha:**
1. **Identificação:** gráfico da série, teste de raiz unitária para o $d$ e para o $D$, FAC e FACP da série diferenciada para $p$, $q$, $P$ e $Q$.
2. **Estimação:** máxima verossimilhança dos modelos candidatos; comparação por AIC e BIC.
3. **Diagnóstico:** os resíduos precisam ser ruído branco: sem autocorrelação, com variância constante e, para os intervalos, normais.
4. **Previsão:** prever os próximos meses e avaliar fora da amostra, por RMSE e MAPE.
5. **A volta:** se o diagnóstico falha, volta-se à identificação. É um ciclo.

**A resolução do quadro.** I identificação ($p,d,q$ e $P,D,Q$); II estimação; III diagnóstico; IV previsão.

**Na minha folha (0,4).** Faltaram o diagnóstico, a previsão como etapa e a volta. As estatísticas de Dickey-Fuller apareceram na estimação; o lugar delas é a identificação.

### b) Os testes (0,75)

**A resposta como vai na folha.** Uma tabela, que é como o item foi respondido na prova nota 7:

| Teste | Etapa | $H_0$ | $H_1$ | Objetivo |
|---|---|---|---|---|
| ADF | identificação | a série tem raiz unitária | é estacionária | decidir o $d$ |
| Ljung-Box | diagnóstico | resíduos sem autocorrelação, $\rho_1=\dots=\rho_K=0$ | alguma $\rho_k\ne0$ | validar a dinâmica do modelo |
| Jarque-Bera | diagnóstico | resíduos normais | não normais | validar os intervalos de previsão |
| ARCH-LM | diagnóstico | resíduos homocedásticos | variância condicional muda | validar a variância constante |

**A resolução do quadro.** Os mesmos quatro: a) raiz unitária, ADF; b) autocorrelação, Ljung-Box; c) normalidade, Jarque-Bera; d) heterocedasticidade, ARCH. O primeiro pertence à identificação e os outros três ao diagnóstico.

**Na minha folha (0).** A resposta falou de máxima verossimilhança, AIC, RMSE e MAPE, e não nomeou nenhum teste. O item pedia testes.

**No código.** Os quatro, aplicados ao café, com a regra de decisão de cada um, estão em [o código do professor, seção 7](codigo_professor.md).

### c) A escolha do modelo (0,75)

**A resposta como vai na folha:**
1. O enunciado dá raiz unitária na parte regular: $d=1$. Saem os dois modelos com $d=0$, o de $-50$ e o de $-60$.
2. O enunciado dá sazonalidade estacionária: $D=0$, com parte sazonal. Sai o $(0,1,1)(0,0,0)_{12}$, que não tem parte sazonal.
3. Sobra o SARIMA$(1,1,1)(1,0,0)_{12}$, de AIC $-45$.
4. O AIC não compara modelos com $d$ diferente: a série modelada não é a mesma.

**Na minha folha (0,2).** "$(0,0,1)(1,0,0)_{12}$, pois apresenta o menor AIC." É a armadilha da questão: o menor AIC é de um modelo que contraria o enunciado.

**No código.** O café repete a armadilha com sinal trocado: o menor AIC é do modelo com $d=1$, e os testes dão $d=0$. Ver [o código do professor, seção 6](codigo_professor.md).

### d) A equação (0,5)

**O molde**, que serve para qualquer SARIMA$(p,d,q)(P,D,Q)_s$:

$$
\underbrace{\phi(L)}_{p}\ \underbrace{\Phi(L^s)}_{P}\ \underbrace{(1-L)^d}_{d}\ \underbrace{(1-L^s)^D}_{D}\ y_t=\underbrace{\theta(L)}_{q}\ \underbrace{\Theta(L^s)}_{Q}\ \varepsilon_t
$$

Tudo o que é AR e diferença fica à **esquerda**, multiplicando $y_t$. Tudo o que é MA fica à **direita**, multiplicando o choque. Um fator por letra não nula.

**A resposta como vai na folha:**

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

**A conferência:** com $d=1$, os coeficientes de $y$ na linha (5) somam 1. Com $\phi_1=0{,}5$ e $\Phi_1=0{,}4$: $1{,}5-0{,}5+0{,}4-0{,}6+0{,}2=1$.

**Na minha folha (0).** $(1-L\theta)(1-L^{12}\phi)y_t=(1-L)\varepsilon_t$: o $\theta$ foi para o lado do $y$ e a diferença para o lado do choque. Na prova nota 7, a forma compacta $\phi(B)\Phi(B)(1-B)y_t=\theta(B)a_t$ valeu 0,1, com a anotação "Definir…": o professor quer os polinômios **por extenso**.

## 4. Questão 2 (3,0): o ARMA(1,2)

**O enunciado, em resumo.** $y_t=0{,}8y_{t-1}+\varepsilon_t-0{,}3\varepsilon_{t-1}-0{,}1\varepsilon_{t-2}$, com $\varepsilon_t\sim RB(0,\sigma^2)$. Pede-se: a) polinômios, raízes, estacionariedade e invertibilidade; b) $\gamma_1$, $\gamma_2$ e $\gamma_3$.

**A derivação inteira, em 89 linhas numeradas, está na [Q2 completa](q2_derivacao_completa.md).** Aqui fica o esqueleto.

**A resposta como vai na folha:**

$$
\begin{aligned}
\text{(1)}\quad & \phi(z)=1-0{,}8z=0\Rightarrow z=1{,}25,\ \lvert z\rvert\gt1 && [\text{estacionário}]\\
\text{(2)}\quad & \theta(z)=0\iff-0{,}1z^2-0{,}3z+1=0;\ \Delta=0{,}49;\ z=-5,\ z=2 && [\text{invertível}]\\
\text{(3)}\quad & E(y_t\varepsilon_t)=\sigma^2 && [\text{auxiliar } 0]\\
\text{(4)}\quad & E(y_t\varepsilon_{t-1})=0{,}8\sigma^2-0{,}3\sigma^2=0{,}5\sigma^2 && [\text{auxiliar } 1]\\
\text{(5)}\quad & E(y_t\varepsilon_{t-2})=0{,}8\,(0{,}5\sigma^2)-0{,}1\sigma^2=0{,}3\sigma^2 && [\text{auxiliar } 2]\\
\text{(6)}\quad & \gamma_0=0{,}8\gamma_1+\sigma^2-0{,}3\,(0{,}5\sigma^2)-0{,}1\,(0{,}3\sigma^2)=0{,}8\gamma_1+0{,}82\sigma^2 && [\times y_t]\\
\text{(7)}\quad & \gamma_1=0{,}8\gamma_0-0{,}3\sigma^2-0{,}1\,(0{,}5\sigma^2)=0{,}8\gamma_0-0{,}35\sigma^2 && [\times y_{t-1}]\\
\text{(8)}\quad & 0{,}36\gamma_0=0{,}54\sigma^2\Rightarrow\gamma_0=1{,}5\sigma^2;\quad\gamma_1=0{,}85\sigma^2 && [\text{sistema}]\\
\text{(9)}\quad & \gamma_2=0{,}8\gamma_1-0{,}1\sigma^2=0{,}58\sigma^2 && [\times y_{t-2}]\\
\text{(10)}\quad & \gamma_k=0{,}8\gamma_{k-1},\ k\ge3:\ \gamma_3=0{,}464\sigma^2 && [\text{só o AR sobra}]
\end{aligned}
$$

**A resolução do quadro.** $E(\varepsilon_{t-1}y_{t-1})=\sigma^2$; $E(\varepsilon_{t-2}y_{t-1})=0{,}8\sigma^2-0{,}3\sigma^2=0{,}5\sigma^2$; $\gamma_1=0{,}8\gamma_0-0{,}3\sigma^2-0{,}05\sigma^2$; $\gamma_k=0{,}8\gamma_{k-1}$ para $k\ge3$.

**Na minha folha (2,5).** O item a) completo. No b), dois termos zerados:

| Linha | Na folha | Certo | Por quê |
|---|---|---|---|
| (5) | $E(y_t\varepsilon_{t-2})=-0{,}1\sigma^2$ | $0{,}3\sigma^2$ | $0{,}8E(y_{t-1}\varepsilon_{t-2})$ não zera: o choque é mais velho que o $y$ |
| (7) | $\gamma_1=0{,}8\gamma_0-0{,}3\sigma^2$ | $0{,}8\gamma_0-0{,}35\sigma^2$ | $-0{,}1E(\varepsilon_{t-2}y_{t-1})$ não zera, pelo mesmo motivo |

**A regra:** só zera o choque **mais novo** que o $y$. Antes de escrever "= 0", compare os dois índices.

## 5. Questão 3 (3,0): a soma $z_t=x_t+2v_t$

**O enunciado, em resumo.** $x_t=0{,}5x_{t-1}+\varepsilon_t$, com $\varepsilon_t\sim RB(0,1)$; $v_t\sim RB(0,1)$, não correlacionado com $\varepsilon$ em nenhuma data; observa-se $z_t=x_t+2v_t$. Pede-se: a) a autocovariância de $z_t$; b) se $z_t$ é estacionário.

**A derivação inteira, em 63 linhas numeradas, está na [Q3 completa](q3_derivacao_completa.md).** Aqui fica o esqueleto.

**A resposta como vai na folha:**

$$
\begin{aligned}
\text{(1)}\quad & \gamma_z(k)=E\big((x_t+2v_t)(x_{t-k}+2v_{t-k})\big) && [E(z_t)=0]\\
\text{(2)}\quad & =\gamma_x(k)+2E(x_tv_{t-k})+2E(v_tx_{t-k})+4\gamma_v(k) && [\text{quatro produtos}]\\
\text{(3)}\quad & E(x_tv_{t-k})=E(v_tx_{t-k})=0 && [x \text{ só tem } \varepsilon;\ \varepsilon \text{ e } v \text{ não correl.}]\\
\text{(4)}\quad & \gamma_z(k)=\gamma_x(k)+4\gamma_v(k) && [\text{junta}]\\
\text{(5)}\quad & \gamma_x(0)=0{,}25\gamma_x(0)+1\Rightarrow\gamma_x(0)=\tfrac43;\quad\gamma_x(k)=0{,}5^k\cdot\tfrac43 && [\text{AR(1)}]\\
\text{(6)}\quad & \gamma_v(0)=1;\quad\gamma_v(k)=0,\ k\ge1 && [\text{ruído branco}]\\
\text{(7)}\quad & \gamma_z(0)=\tfrac43+4=\tfrac{16}{3} && [k=0]\\
\text{(8)}\quad & \gamma_z(k)=\tfrac43\,0{,}5^k,\ k\ge1:\ \tfrac23;\ \tfrac13;\ \tfrac16 && [k\ge1]\\
\text{(9)}\quad & E(z_t)=0;\ \operatorname{Var}(z_t)=\tfrac{16}{3};\ \operatorname{Cov}(z_t,z_{t-k})=\tfrac43\,0{,}5^k && [\text{nada depende de } t]\\
\text{(10)}\quad & \text{logo } z_t \text{ é fracamente estacionário} && [\text{definição}]
\end{aligned}
$$

**De onde vem o $\tfrac43$.** Da linha (5): a variância de hoje é $0{,}25$ da de ontem mais 1, a variância do choque novo. Como o processo é estacionário, a de ontem é o mesmo número que a de hoje, e a equação $u=0{,}25u+1$ dá $u=\tfrac43$.

**A resolução do quadro.** $\gamma_x(0)=\tfrac43$, pela equação $\gamma_x(0)=0{,}25\gamma_x(0)+1$; $\gamma_z(0)=\gamma_x(0)+4$; $\gamma_z(k)=\gamma_x(k)$ para $k\ge1$, porque os cruzados zeram e $E(v_tv_{t-k})=0$. No b), as três condições, com $E(z_t)=0$ saindo de $\mu_x=0{,}5\mu_x$.

**Na minha folha (0,9).**
- a) A folha chegou à linha (4), que está certa, e **parou**. Faltaram as linhas (5) a (8). O enunciado deu números; a resposta termina em números.
- b) A folha mostrou a raiz $\lvert z\rvert=2$ e escreveu "é estacionário, pois as covariâncias cruzadas se anulam". A raiz prova a estacionariedade de $x_t$. A pergunta é sobre $z_t$: faltaram as três condições da linha (9).

## 6. Questão 4 (2,5): Dickey-Fuller no log do consumo

**O enunciado, em resumo.** Com $T=100$ e o ADF com $p=2$ defasagens, escolhidas pelo AIC e com o Ljung-Box sem rejeitar, a tabela traz:

| Modelo | Estatística | Valor | Crítico de 5% |
|---|---|---|---|
| III, constante e tendência | $\tau_3$; $\phi_3$ | $-2{,}10$; $2{,}40$ | $-3{,}45$; $6{,}49$ |
| II, só constante | $\tau_2$; $\phi_1$ | $-1{,}20$; $5{,}80$ | $-2{,}89$; $4{,}71$ |
| I, nada | $\tau_1$ | $0{,}85$ | $-1{,}95$ |

Pede-se: a) por que entram as defasagens $\Delta y_{t-i}$ e o que acontece se forem omitidas; b) a cadeia sequencial: se há raiz unitária e que termos determinísticos ficam.

### a) As defasagens (cerca de 1,0)

**A resposta como vai na folha**, que é **a resolução do quadro**, em seis frases:

*As defasagens $\Delta y_{t-i}$ entram porque:*
1. as tabelas de Dickey-Fuller, do $\tau$ e do $\phi$, foram construídas supondo $\varepsilon_t\sim RB$;
2. se $y_t$ é um AR de ordem maior que 1, a dinâmica não modelada fica no $\varepsilon_t$, que sai autocorrelacionado;
3. as defasagens $\sum\beta_i\Delta y_{t-i}$ absorvem essa dinâmica e devolvem $\varepsilon_t\sim RB$, o que se confere com o Ljung-Box.

*Se forem omitidas:*
1. $\varepsilon_t$ fica autocorrelacionado;
2. a estatística $\tau$ deixa de seguir a distribuição tabelada de Dickey-Fuller;
3. a inferência sobre $\gamma$ fica invalidada.

**Na minha folha (0).** O item recebeu a conclusão da cadeia, "a série é diferença estacionária…", que é a resposta do item b). A pergunta era sobre as defasagens.

### b) A cadeia (cerca de 1,5)

A regressão do teste, para ter na cabeça:

$$
\Delta y_t=a_0+\gamma\,y_{t-1}+a_2\,t+\sum_{i=1}^{p}\beta_i\,\Delta y_{t-i}+\varepsilon_t
$$

**As duas regras:** o $\tau$ rejeita quando é **menor** que o crítico; o $\phi$ rejeita quando é **maior**.

**A resposta como vai na folha:**

| Passo | $H_0$ | Comparação | Decisão |
|---|---|---|---|
| 1, $\tau_3$ | $\gamma=0$ | $-2{,}10\gt-3{,}45$ | não rejeita a raiz unitária |
| 2, $\phi_3$ | $\gamma=a_2=0$ | $2{,}40\lt6{,}49$ | não rejeita: a tendência sai; vai-se ao modelo II |
| 3, $\tau_2$ | $\gamma=0$ | $-1{,}20\gt-2{,}89$ | não rejeita a raiz unitária |
| 4, $\phi_1$ | $a_0=\gamma=0$ | $5{,}80\gt4{,}71$ | **rejeita: a constante fica** |

**Conclusão:** há raiz unitária, com drift e sem tendência determinística. A série é I(1) e deve ser diferenciada uma vez. O modelo final é

$$
\Delta y_t=a_0+\sum_{i=1}^{2}\beta_i\,\Delta y_{t-i}+\varepsilon_t,\qquad a_0\ne0
$$

**Por que tem constante:** porque o $\phi_1$ rejeitou $a_0=\gamma=0$. Como o $\tau_2$ não rejeitou $\gamma=0$, o que derruba a hipótese conjunta é o $a_0$. Na prova nota 7, o professor escreveu na margem exatamente essa pergunta. O drift é o crescimento médio do log do consumo por trimestre.

**A resolução do quadro.** O ponto de chegada: $\gamma=0$ e $a_0\ne0$, sem tendência determinística e com a constante.

**Na minha folha (0).** No topo da folha, as cinco comparações estavam certas, e a conclusão "I(1), passeio com drift" também. No espaço do item, a resposta veio sem as hipóteses e terminou em $\Delta y_t=\gamma y_{t-1}+\sum\beta_i\Delta y_{t-i}$, **sem a constante** que a cadeia tinha acabado de manter, e com o $\gamma y_{t-1}$ que a cadeia tinha zerado.

### A variação que a aula prática traz

No café, a cadeia é igual até o passo 2 e muda no passo 3: $\tau_2=-2{,}93$ contra $-2{,}88$ **rejeita**. A série é estacionária em torno da média, $d=0$, e o $\phi_1$ nem é consultado. As duas cadeias, lado a lado, com a leitura da saída do R, estão em [o código do professor, seção 3](codigo_professor.md).

| | P1 | Café |
|---|---|---|
| passo que decide | $\phi_1$ rejeita | $\tau_2$ rejeita |
| conclusão | raiz unitária com drift | estacionária em torno da média |
| $d$ | 1 | 0 |
| o intercepto é | drift | $-\gamma\mu$: carrega a média |

## 7. As cinco regras que saem da correção

1. **Sublinhe o verbo e comece a resposta repetindo o que o item pede.** "a) As defasagens entram para…" A Q4 inteira e a Q1 b) foram perdidas aqui.
2. **O enunciado deu números: a resposta termina em números.** A Q3 a) parou na fórmula.
3. **"Verifique se é estacionário" pede as três condições do processo perguntado**, uma linha cada, e a frase final. A Q3 b) respondeu sobre $x_t$.
4. **Filtre os modelos pelo enunciado antes de olhar o AIC**, e não compare AIC entre $d$ diferentes. A Q1 c) caiu nisso.
5. **Antes de escrever "= 0", compare os índices**: só zera o choque mais novo que o $y$. Os dois erros da Q2 b).

## 8. O plano até quarta, 09/12

| Quando | O quê | Critério de pronto |
|---|---|---|
| seg 07/12 | ler este material; a [Q2 completa](q2_derivacao_completa.md) e a [Q3 completa](q3_derivacao_completa.md), cobrindo cada etapa e tentando antes de olhar | as duas "respostas como vão na folha" de memória |
| seg 07/12, noite | Q4 a) e b) e Q1 b), em folha branca, três vezes cada | as seis frases e as duas tabelas sem consulta |
| ter 08/12, manhã | a [prova gêmea](substitutiva.md) em 1h30, sem consulta; correção pelo [gabarito](substitutiva_gabarito.md) | nota pela rubrica |
| ter 08/12, tarde | refazer só os itens errados; ler [o código do professor](codigo_professor.md), seções 3 e 10 | ler uma saída do `ur.df` sem ajuda |
| ter 08/12, noite | a P1 original inteira, em 1 hora, em folha branca | conferir com as seções 3 a 6 |
| qua 09/12 | de manhã, só a seção 7 e as respostas-modelo; nada de questão nova | — |

A data de 09/12 é a que consta das anotações da substitutiva; se mudar, o plano desloca junto.

## 9. O mapa dos arquivos da P1

| Arquivo | O que é |
|---|---|
| [p1_resolucao.md](p1_resolucao.md) | a resolução feita no dia da prova, com rubrica por passo |
| [correcao_p1.md](correcao_p1.md) | a correção pela folha devolvida, o quadro do professor e a prova nota 7 |
| [q1_q4_resposta_completa.md](q1_q4_resposta_completa.md) | a Q1 e a Q4 por extenso: o que cada item pede, a resposta para copiar, o treino e as variações |
| [q2_derivacao_completa.md](q2_derivacao_completa.md) | a Q2 sem pulo |
| [q3_derivacao_completa.md](q3_derivacao_completa.md) | a Q3 sem pulo, com a origem do $\tfrac43$ |
| [contas_linha_a_linha.md](contas_linha_a_linha.md) | cada conta como algoritmo, com a lista de conferências |
| [interpretacao.md](interpretacao.md) | a definição e a interpretação de cada item, e as perguntas de arguição |
| [codigo_professor.md](codigo_professor.md) | a aula prática do café, ligada a cada item da prova |
| [substitutiva.md](substitutiva.md) · [gabarito](substitutiva_gabarito.md) | os moldes, o plano e a prova gêmea |
| [log_erros.md](log_erros.md) | os onze erros da P1, com a causa e a regra |

<!-- conferência numérica
| chave_R | nota |
|---|---|
| pv_p1_q1_c1 | 1,5 |
| pv_p1_q1_c2 | -0,5 |
| pv_p1_q1_c12 | 0,4 |
| pv_p1_q1_c13 | -0,6 |
| pv_p1_q1_c14 | 0,2 |
| pv_p1_q2_raiz_ar | 1,25 |
| pv_p1_q2_delta | 0,49 |
| pv_p1_q2_aux1 | 0,5 |
| pv_p1_q2_aux2 | 0,3 |
| pv_p1_q2_c0 | 0,82 |
| pv_p1_q2_c1 | -0,35 |
| pv_p1_q2_g0 | 1,5 |
| pv_p1_q2_g1 | 0,85 |
| pv_p1_q2_g2 | 0,58 |
| pv_p1_q2_g3 | 0,464 |
| pv_p1_q3_gx0 | 1,3333 |
| pv_p1_q3_gz0 | 5,3333 |
| pv_p1_q4_decisao | 2 |
| pv_cafe_tau2 | -2,93 |
| pv_cafe_tau2_c5 | -2,88 |
-->
