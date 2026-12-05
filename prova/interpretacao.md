---
title: "Entender e dizer — definição e interpretação de cada item da P1"
disciplina: Econometria II (PPGEco/UFES)
professor: Guilherme Pereira
periodo: 2026
prova: "09/12/2026"
lista: LST
status: verificado
verificacao:
  derivacao: ok
  numerica: ok
tags:
  - series-temporais
  - mestrado/ppgeco
  - prova
aliases:
  - Entender e dizer — definição e interpretação
---

# Entender e dizer: definição e interpretação de cada item

A [correção da P1](correcao_p1.md) mostrou que a conta não foi o problema: cerca de 4,5 dos 6 pontos perdidos estavam em itens que pedem **dizer o que uma coisa é** (definição) ou **dizer o que um resultado significa** (interpretação). Este guia trata só disso. Para cada item da prova, ele explica a ideia, mostra como se lê o resultado e dá a resposta escrita por extenso.

A ordem de leitura:
1. o método de três linhas (seção 1);
2. o vocabulário, com a definição para escrever e o sentido de cada termo (seção 2);
3. os dez itens da P1, um por um (seção 3);
4. a tabela "saiu isto, escreva isto" (seção 4);
5. o treino de 15 minutos por dia e as perguntas de arguição (seções 5 e 6).

## 1. O método: três linhas por item

Toda resposta de definição ou de interpretação cabe no mesmo esqueleto. Chame de **D-N-S**:

| Linha | O que é | Exemplo, com o $\tau_3$ da P1 |
|---|---|---|
| **D**, definição | o que o objeto é, ou o que o teste testa, com $H_0$ | "O $\tau_3$ testa $H_0:\gamma=0$, raiz unitária, no modelo com constante e tendência." |
| **N**, números | a comparação ou a conta, com a regra | "$-2{,}10\gt-3{,}45$: a estatística não está abaixo do crítico, não rejeito $H_0$." |
| **S**, sentido | o que isso quer dizer sobre a série, em português | "Não há evidência contra a raiz unitária: os choques no consumo parecem permanentes." |

Na P1, a sua folha tinha quase sempre a linha **N** e parava. A linha **D** vale ponto porque mostra que você sabe o que está testando. A linha **S** vale ponto porque é a resposta à pergunta.

> [!IMPORTANT]
> **Três perguntas antes de passar ao item seguinte**
> 1. Eu disse **o que é** o objeto de que estou falando?
> 2. Eu mostrei **o número e a regra**?
> 3. Eu terminei com uma frase que **responde ao verbo** do item, sobre a série e não sobre a estatística?

**Dois hábitos de escrita que mudam a nota:**
- **Comece repetindo o item.** "a) As defasagens entram para…". Isso obriga a responder o que foi perguntado.
- **Termine falando da série.** "Rejeito $H_0$" é sobre o teste. "A série tem raiz unitária com drift e deve ser diferenciada uma vez" é sobre a série. A segunda é a resposta.

## 2. O vocabulário: definição para escrever e o que quer dizer

A coluna do meio é a frase que vai para a prova. A da direita é a ideia que você precisa ter na cabeça para conseguir interpretar.

### Processos e momentos

| Termo | Definição para escrever | O que quer dizer |
|---|---|---|
| ruído branco | $E(\varepsilon_t)=0$, $\operatorname{Var}(\varepsilon_t)=\sigma^2$, $\operatorname{Cov}(\varepsilon_t,\varepsilon_s)=0$ para $t\ne s$ | o choque puro: novidade sem memória, impossível de prever pelo passado |
| estacionariedade fraca | média constante, variância finita e constante, $\operatorname{Cov}(y_t,y_{t-k})$ que depende só de $k$ | as regras do processo não mudam com o tempo; por isso uma só trajetória serve para estimar |
| autocovariância $\gamma_k$ | $\gamma_k=\operatorname{Cov}(y_t,y_{t-k})$; $\gamma_0$ é a variância | o quanto o valor de hoje anda junto com o de $k$ períodos atrás |
| autocorrelação $\rho_k$ | $\rho_k=\gamma_k/\gamma_0$, entre $-1$ e 1 | a mesma coisa sem unidade: é a memória da série |
| FAC e FACP | FAC: $\rho_k$ em função de $k$. FACP: a correlação entre $y_t$ e $y_{t-k}$ descontados os valores do meio | a FAC mostra a memória total; a FACP, a memória direta. MA corta na FAC, AR corta na FACP |
| operador $L$ | $Ly_t=y_{t-1}$, $L^ky_t=y_{t-k}$ | um jeito de escrever defasagens como álgebra de polinômios |

### ARMA

| Termo | Definição para escrever | O que quer dizer |
|---|---|---|
| AR($p$) | $y_t$ depende dos seus $p$ valores passados mais um choque | a série carrega o próprio passado: inércia |
| MA($q$) | $y_t$ é combinação do choque de hoje e dos $q$ choques anteriores | o choque dura $q$ períodos e some |
| estacionário (AR) | todas as raízes de $\phi(z)=0$ têm módulo maior que 1 | o efeito de um choque **morre** com o tempo: $\psi_j\to0$ |
| invertível (MA) | todas as raízes de $\theta(z)=0$ têm módulo maior que 1 | dá para recuperar o choque a partir dos $y$ passados, com pesos que decaem; e a representação MA é única |
| causalidade | $y_t$ depende só de choques presentes e passados | por isso $E(y_{t-1}\varepsilon_t)=0$: o choque de hoje não está no $y$ de ontem |
| pesos $\psi_j$ | $y_t=\sum_{j\ge0}\psi_j\varepsilon_{t-j}$, $\psi_0=1$ | o quanto do choque de $j$ períodos atrás ainda está em $y_t$; $E(y_t\varepsilon_{t-j})=\psi_j\sigma^2$ |

### Raiz unitária e tendência

| Termo | Definição para escrever | O que quer dizer |
|---|---|---|
| raiz unitária | $\phi(z)=0$ tem uma raiz $z=1$; no Dickey-Fuller, $\gamma=\rho-1=0$ | o choque **não morre**: tem efeito permanente no nível |
| I($d$) | a série precisa de $d$ diferenças para ficar estacionária | I(1): o nível passeia, a variação é estável |
| tendência determinística | $y_t=a_0+a_2t+u_t$, com $u_t$ estacionário | a série volta para uma reta; tira-se a tendência por regressão |
| tendência estocástica | a soma acumulada dos choques, $\sum\varepsilon_i$ | não há reta para onde voltar; tira-se por diferença |
| drift | a constante $a_0$ num processo **com raiz unitária** | o crescimento médio por período; no log, a taxa média de crescimento |
| diferença | $\Delta y_t=(1-L)y_t=y_t-y_{t-1}$ | troca o nível pela variação |

### SARIMA e seleção

| Termo | Definição para escrever | O que quer dizer |
|---|---|---|
| SARIMA | de ordens $(p,d,q)(P,D,Q)_s$: $\phi(L)\Phi(L^s)(1-L)^d(1-L^s)^Dy_t=\theta(L)\Theta(L^s)\varepsilon_t$ | a parte minúscula liga meses vizinhos; a maiúscula liga o mesmo mês de anos vizinhos |
| sazonalidade estacionária | padrão que se repete a cada $s$ períodos, sem raiz unitária sazonal: $D=0$ | o padrão sazonal é estável; modela-se com $P$ ou $Q$, sem diferença sazonal |
| máxima verossimilhança | os parâmetros que tornam a amostra observada a mais provável | o método de estimação do ciclo |
| AIC e BIC | $-2\ln L$ mais uma penalidade pelo número de parâmetros; menor é melhor | ajuste contra parcimônia; só compara modelos da **mesma série** (mesmos $d$ e $D$) |
| RMSE e MAPE | raiz do erro quadrático médio; erro percentual absoluto médio | o tamanho do erro de previsão, fora da amostra |

### Testes

| Termo | Definição para escrever | O que quer dizer |
|---|---|---|
| $H_0$ e $H_1$ | a hipótese mantida até prova em contrário, e a alternativa | não rejeitar **não é** aceitar: é falta de evidência contra |
| valor crítico | o limite da região de rejeição ao nível escolhido | a régua; cada estatística tem a sua |
| ADF | $H_0$: raiz unitária; $H_1$: estacionária. Rejeita se $\tau$ é **menor** que o crítico | serve para escolher o $d$ |
| estatísticas $\phi$ | testes conjuntos, tipo F. Rejeita se $\phi$ é **maior** que o crítico | servem para decidir que termos determinísticos ficam |
| KPSS | $H_0$: estacionária; $H_1$: raiz unitária. Rejeita se a estatística é **maior** | a contraprova do ADF, com a nula invertida |
| Ljung-Box | $H_0:\rho_1=\dots=\rho_K=0$ nos resíduos | aqui se **quer** não rejeitar: resíduo sem memória é modelo bom |
| Jarque-Bera | $H_0$: resíduos normais | importa para os intervalos de previsão |
| ARCH | $H_0$: resíduos homocedásticos | variância condicional constante |

## 3. Os dez itens da P1, um por um

Em cada item: o que ele pergunta, a ideia por trás, como se interpreta e a resposta por extenso.

### Q1 a) As etapas do ciclo

**O que pergunta.** *Descreva*: uma lista ordenada, ligada ao objetivo (prever).

**A ideia.** Box-Jenkins é um ciclo de tentativa e conferência. Propõe-se um modelo olhando os dados, estima-se, **confere-se se sobrou algo nos resíduos** e, se sobrou, volta-se ao início. Só um modelo aprovado no diagnóstico serve para prever. O que faz dele um ciclo é a volta.

**Resposta por extenso.**
1. **Identificação:** gráfico da série; teste de raiz unitária para escolher $d$ (e $D$); FAC e FACP da série já estacionária para propor $p$, $q$, $P$ e $Q$.
2. **Estimação:** máxima verossimilhança dos modelos candidatos; AIC e BIC para comparar.
3. **Diagnóstico:** os resíduos devem ser ruído branco (Ljung-Box), de preferência normais (Jarque-Bera) e homocedásticos (ARCH). Se não forem, volta-se à identificação.
4. **Previsão:** com o modelo aprovado, prever e avaliar fora da amostra (RMSE, MAPE).

**Erro típico.** Pôr o Dickey-Fuller na estimação e esquecer o diagnóstico e a volta.

### Q1 b) Os testes

**O que pergunta.** *Cite e explique*: cada teste com $H_0$, $H_1$ e para que serve.

**A ideia.** Cada etapa do ciclo tem a sua pergunta, e cada teste responde uma: "preciso diferenciar?" (ADF); "sobrou memória nos resíduos?" (Ljung-Box); "os intervalos de previsão valem?" (Jarque-Bera); "a variância é constante?" (ARCH).

**Resposta por extenso.** Uma tabela, como fez o colega que ganhou o item inteiro:

| Teste | $H_0$ | $H_1$ | Para quê |
|---|---|---|---|
| ADF | raiz unitária | estacionária | escolher $d$, na identificação |
| Ljung-Box | resíduos sem autocorrelação | alguma $\rho_k\ne0$ | validar o modelo |
| Jarque-Bera | resíduos normais | não normais | validar os intervalos de previsão |
| ARCH | homocedásticos | heterocedásticos | variância condicional constante |

**Como se interpreta.** No ADF, **rejeitar** é a boa notícia para quem quer $d=0$. No Ljung-Box, **não rejeitar** é a boa notícia. Saber de que lado está a boa notícia é metade da interpretação.

### Q1 c) A escolha do modelo

**O que pergunta.** *Escolha e justifique*.

**A ideia.** O AIC responde "qual destes modelos descreve melhor **esta** série?". Modelos com $d$ diferente descrevem séries diferentes: um explica o nível, o outro a variação. Comparar o AIC deles é comparar notas de provas diferentes. Por isso a ordem é: **primeiro a teoria e os testes decidem $d$ e $D$; depois o AIC desempata**.

**Como se interpreta o enunciado.**
- "tendência estocástica" ou "raiz unitária na parte regular" quer dizer $d=1$;
- "padrão sazonal estacionário" quer dizer que há sazonalidade ($P$ ou $Q$ diferente de zero) e $D=0$.

**Resposta por extenso.** "A raiz unitária regular exige $d=1$, o que elimina os dois modelos com $d=0$, inclusive o de menor AIC. A sazonalidade estacionária exige parte sazonal com $D=0$, o que elimina o $(0,1,1)(0,0,0)_{12}$. Resta o SARIMA$(1,1,1)(1,0,0)_{12}$. O AIC de $-60$ não é comparável, porque aquele modelo é ajustado à série em nível."

### Q1 d) A equação

**O que pergunta.** *Escreva*: os polinômios por extenso e a forma expandida. A forma compacta $\phi(B)\Phi(B^{12})(1-B)y_t=\theta(B)a_t$ valeu 0,1.

**A ideia.** Cada letra não nula do nome do modelo vira um fator. AR e diferenças multiplicam o $y$; MA multiplica o choque.

**Resposta por extenso.**

$$
(1-\phi_1L)(1-\Phi_1L^{12})(1-L)\,y_t=(1+\theta_1L)\,\varepsilon_t
$$

**Como se interpreta.** Leia da direita para a esquerda do lado do $y$: $(1-L)y_t$ é a **variação mensal**; $(1-\phi_1L)$ diz que a variação deste mês depende da do mês passado; $(1-\Phi_1L^{12})$ diz que depende também da do mesmo mês do ano passado. Do lado do choque, $\theta_1$ diz que o choque do mês passado ainda pesa. Por isso a forma expandida tem $y_{t-1}$, $y_{t-2}$, $y_{t-12}$, $y_{t-13}$ e $y_{t-14}$.

### Q2 a) Raízes, estacionariedade e invertibilidade

**O que pergunta.** *Verifique*: polinômios, raízes, critério, conclusão.

**A ideia.** A raiz é só o instrumento. O que se quer saber é:
- **estacionário:** o efeito de um choque some? No AR(1), o choque de $j$ períodos atrás pesa $0{,}8^j$, que vai a zero porque $0{,}8\lt1$. Dizer "a raiz $1/0{,}8=1{,}25$ está fora do círculo" é dizer a mesma coisa;
- **invertível:** dá para escrever o choque de hoje em função dos $y$ passados, com pesos que decaem? Se sim, o choque é recuperável dos dados e o modelo é o único com aquela FAC.

**Resposta por extenso, com as três linhas.**
- **D:** "O processo é estacionário se as raízes de $\phi(z)=0$ ficam fora do círculo unitário, e invertível se as de $\theta(z)=0$ ficam fora."
- **N:** "$\phi(z)=1-0{,}8z$ tem raiz 1,25. $\theta(z)=1-0{,}3z-0{,}1z^2$ tem raízes 2 e $-5$."
- **S:** "Todas têm módulo maior que 1: o processo é estacionário, os choques têm efeito transitório, e é invertível, admite representação AR($\infty$)."

Esta você acertou. A linha S a mais é o que diferencia a resposta completa da correta.

### Q2 b) As autocovariâncias

**O que pergunta.** *Derive*: $\gamma_0$, $\gamma_1$, $\gamma_2$ e a regra geral.

**A ideia.** $\gamma_k$ mede o quanto $y_t$ e $y_{t-k}$ têm **em comum**. Eles têm em comum duas coisas: a inércia do AR e os choques que aparecem nos dois. Os auxiliares $E(y_t\varepsilon_{t-j})$ medem exatamente o quanto de cada choque antigo ainda está em $y_t$:

| Auxiliar | Valor | Leitura |
|---|---|---|
| $E(y_t\varepsilon_t)$ | $\sigma^2$ | o choque de hoje entra inteiro |
| $E(y_t\varepsilon_{t-1})$ | $0{,}5\sigma^2$ | o de ontem: $0{,}8$ pela inércia, menos $0{,}3$ pelo MA |
| $E(y_t\varepsilon_{t-2})$ | $0{,}3\sigma^2$ | o de anteontem: $0{,}8\times0{,}5$ pela inércia, menos $0{,}1$ pelo MA |
| $E(y_{t-1}\varepsilon_t)$ | 0 | o choque de hoje não está no $y$ de ontem (causalidade) |

Os dois termos que você zerou na prova eram choques **mais velhos** que o $y$. Só o choque **mais novo** que o $y$ dá zero.

**Como se interpreta o resultado.**
- $\gamma_0=1{,}5\sigma^2$: a variância de $y$ é uma vez e meia a do choque, porque a inércia acumula choques.
- $\rho_1=0{,}5667$, $\rho_2=0{,}3867$, $\rho_3=0{,}3093$: a memória cai, e **a partir da defasagem 3 cai à taxa fixa de 0,8**. O MA(2) só mexe nas duas primeiras autocovariâncias; depois sobra o AR. É a assinatura de um ARMA(1,2).

**Frase de fecho.** "A FAC decai exponencialmente a partir de $k=3$, à taxa $\phi=0{,}8$; os dois primeiros valores são alterados pela parte MA."

### Q3 a) A autocovariância da soma

**O que pergunta.** *Derive e calcule*: a fórmula e os números.

**A ideia.** $z_t=x_t+2v_t$ é um **sinal** persistente observado com **ruído** de medida. O ruído não tem memória. Então ele aumenta a variância (defasagem 0) e não aparece em nenhuma outra defasagem:

$$
\gamma_z(0)=\gamma_x(0)+4\gamma_v(0)=\tfrac43+4=\tfrac{16}{3},\qquad \gamma_z(k)=\gamma_x(k)=\tfrac43\,0{,}5^k\ \ (k\ge1)
$$

O 4 é $2^2$: a variância de $2v_t$ é quatro vezes a de $v_t$. Os termos cruzados zeram **porque o enunciado diz** que $\varepsilon$ e $v$ não se correlacionam; a frase precisa aparecer.

**Como se interpreta.** $\rho_1$ de $x$ é 0,5; $\rho_1$ de $z$ é 0,125. O ruído **dilui a memória**: a série observada parece muito menos persistente que o processo verdadeiro. Daí em diante, a FAC de $z$ decai à mesma taxa 0,5.

**Frase de fecho.** "O ruído de medida soma $4\sigma_v^2$ à variância e não altera as autocovariâncias para $k\ge1$; por isso a autocorrelação de $z$ é a de $x$ achatada."

### Q3 b) $z_t$ é estacionário?

**O que pergunta.** *Verifique e justifique*, sobre $z_t$.

**A ideia.** Estacionariedade é uma **definição com três condições**. A resposta é conferir as três no processo perguntado. A raiz do AR prova que $x_t$ é estacionário, e isso é um passo, não a resposta.

**Resposta por extenso.**
- **D:** "$z_t$ é fracamente estacionário se a média é constante, a variância é finita e constante e a autocovariância depende só de $k$."
- **N:** "$E(z_t)=E(x_t)+2E(v_t)=0$. $\operatorname{Var}(z_t)=16/3$. $\gamma_z(k)=\frac43\,0{,}5^k$ para $k\ge1$."
- **S:** "Nada depende de $t$: $z_t$ é estacionário. É a soma de dois processos estacionários não correlacionados."

### Q4 a) Por que as defasagens de $\Delta y_t$

**O que pergunta.** *Explique* uma razão e uma consequência. É item só de definição: não tem conta.

**A ideia.** A tabela de Dickey-Fuller é uma régua construída supondo que o erro da regressão é ruído branco. Se a série tem mais dinâmica do que um AR(1), essa dinâmica sobra no erro, e a régua deixa de servir. As defasagens de $\Delta y_t$ entram na regressão para **absorver essa dinâmica** e devolver um erro sem memória. Elas não são o objeto do teste: são a limpeza que torna o teste válido.

**Resposta por extenso**, as seis frases do quadro:
1. As tabelas de Dickey-Fuller supõem $\varepsilon_t$ ruído branco.
2. Se $y_t$ é um AR de ordem maior que 1, a dinâmica não modelada fica em $\varepsilon_t$, que sai autocorrelacionado.
3. As defasagens $\sum\beta_i\Delta y_{t-i}$ absorvem essa dinâmica; confere-se com o Ljung-Box.
4. Sem elas, $\varepsilon_t$ é autocorrelacionado.
5. A estatística $\tau$ deixa de seguir a distribuição tabelada.
6. A inferência sobre $\gamma$ fica inválida.

### Q4 b) A cadeia sequencial

**O que pergunta.** *Conclua*: há raiz unitária? que termos determinísticos ficam? E **por quê**.

**A ideia.** São duas perguntas misturadas, e a cadeia existe para separá-las:
- os $\tau$ perguntam "**há raiz unitária?**" ($\gamma=0$);
- os $\phi$ perguntam "**este termo determinístico faz falta?**".

Começa-se pelo modelo mais geral porque omitir um termo que existe estraga o teste; e vai-se tirando o que sobra porque termo demais tira poder. Cada passo é uma linha D-N-S:

| Passo | D: o que testa | N: comparação | S: o que quer dizer |
|---|---|---|---|
| $\tau_3$ | $H_0:\gamma=0$, com constante e tendência | $-2{,}10\gt-3{,}45$, não rejeita | sem evidência contra a raiz unitária |
| $\phi_3$ | $H_0:\gamma=a_2=0$ | $2{,}40\lt6{,}49$, não rejeita | a tendência determinística não faz falta: sai |
| $\tau_2$ | $H_0:\gamma=0$, só com constante | $-1{,}20\gt-2{,}89$, não rejeita | continua sem evidência contra a raiz unitária |
| $\phi_1$ | $H_0:a_0=\gamma=0$ | $5{,}80\gt4{,}71$, rejeita | raiz unitária **sem** constante não se sustenta: a constante fica |

**A resposta ao "por que tem constante?"**, que o professor cobrou na margem: "Porque o $\phi_1$ rejeita $a_0=\gamma=0$. Como o $\tau_2$ não rejeitou $\gamma=0$, o que derruba a hipótese conjunta é $a_0\ne0$."

**Como se interpreta a conclusão.** "O log do consumo tem raiz unitária com drift e sem tendência determinística. Os choques têm efeito permanente no nível, e a constante é o crescimento médio por trimestre. A série é I(1): modela-se a primeira diferença, com constante."

## 4. Saiu isto, escreva isto

A tabela de bolso para a linha **S**.

| Resultado | O que escrever sobre a série |
|---|---|
| raízes do AR fora do círculo | estacionário: o efeito dos choques desaparece com o tempo |
| raiz do AR igual a 1 | raiz unitária: choques permanentes; diferenciar |
| raízes do MA fora do círculo | invertível: o choque se recupera dos $y$ passados; representação única |
| $\gamma_k$ que não depende de $t$ | terceira condição da estacionariedade atendida |
| $\rho_k$ que decai devagar | memória longa, série persistente; suspeita de raiz unitária |
| FAC que corta em $q$ | MA($q$) |
| FACP que corta em $p$ | AR($p$) |
| $\tau$ maior que o crítico | não rejeita a raiz unitária: sem evidência de estacionariedade |
| $\tau$ menor que o crítico | rejeita: a série é estacionária (em torno da média ou da tendência do modelo) |
| $\phi_3$ menor que o crítico | a tendência determinística pode sair |
| $\phi_1$ maior que o crítico | com raiz unitária, a constante fica: há drift |
| $\tau_2$ rejeita, com constante | estacionária em torno da média; a constante **não** é drift, é $-\gamma\mu$ |
| KPSS maior que o crítico | rejeita a estacionariedade |
| ADF não rejeita e KPSS rejeita | os dois apontam raiz unitária |
| ADF rejeita e KPSS rejeita | conflito: persistência alta, quebra ou memória longa |
| Ljung-Box não rejeita | resíduos sem autocorrelação: o modelo captou a dinâmica |
| Ljung-Box rejeita | sobrou estrutura: voltar à identificação |
| Jarque-Bera rejeita | resíduos não normais: os intervalos de previsão ficam sob suspeita, os pontos não |
| menor AIC, mesmos $d$ e $D$ | melhor compromisso entre ajuste e parcimônia |
| menor AIC, $d$ diferente | não comparável: decidir por teste, diagnóstico e previsão fora da amostra |

## 5. Como treinar interpretação: 15 minutos por dia

Interpretação se treina **falando e escrevendo frases**, não refazendo contas.

1. **Cinco definições em voz alta (3 min).** Sorteie cinco termos da seção 2, tape a coluna do meio e diga a definição. Se travar, leia, feche e repita.
2. **A linha S de três resultados (5 min).** Pegue três linhas da seção 4, tape a direita e escreva a frase sobre a série.
3. **Um "por quê?" em cadeia (5 min).** Escolha uma afirmação e pergunte "por quê?" três vezes. Exemplo:
   - "A constante fica." Por quê? "Porque o $\phi_1$ rejeita."
   - Por quê isso mantém a constante? "Porque a nula é $a_0=\gamma=0$, e o $\tau_2$ não rejeitou $\gamma=0$."
   - E o que a constante significa aqui? "É o drift: o crescimento médio do log do consumo por trimestre."
4. **Uma resposta reescrita (2 min).** Pegue um item da sua prova e reescreva só a resposta em três linhas, D-N-S.

> [!TIP]
> **O teste do colega**
> Uma resposta de interpretação está pronta quando um colega que não viu a tabela consegue dizer, só lendo a sua última frase, o que fazer com a série: diferenciar ou não, que modelo usar, confiar ou não no modelo.

## 6. Perguntas de arguição

Responda por escrito, em três linhas, sem consultar. As respostas estão logo abaixo.

1. O que é um processo fracamente estacionário?
2. Por que a raiz do polinômio AR precisa ficar fora do círculo unitário?
3. O que a invertibilidade garante?
4. Por que $E(y_{t-1}\varepsilon_t)=0$ e $E(y_t\varepsilon_{t-1})\ne0$?
5. Num ARMA(1,2), a partir de que defasagem a FAC decai à taxa $\phi$, e por quê?
6. Somar um ruído branco a um AR(1) muda a FAC como?
7. O que é raiz unitária, em termos do efeito de um choque?
8. Qual a diferença entre tendência determinística e estocástica?
9. Quando a constante da regressão do Dickey-Fuller é um drift e quando não é?
10. Por que o $\tau$ se compara com a tabela de Dickey-Fuller e não com a $t$ de Student?
11. Por que se começa o Dickey-Fuller pelo modelo com tendência?
12. Por que não se pode escolher entre $d=0$ e $d=1$ pelo AIC?
13. No Ljung-Box dos resíduos, qual resultado se deseja e por quê?
14. O que "sazonalidade estacionária" impõe ao modelo?

**Respostas.**
1. Média constante, variância finita e constante e autocovariância que depende só da distância $k$. As regras do processo não mudam no tempo.
2. Porque só assim os pesos $\psi_j$ dos choques passados vão a zero. No AR(1), raiz fora do círculo equivale a $\lvert\phi\rvert\lt1$: o choque perde efeito a cada período.
3. Que o processo tem representação AR($\infty$) convergente: o choque atual se escreve em função dos $y$ passados. E que, entre os MA com a mesma FAC, o modelo é único.
4. Porque $y$ depende só de choques presentes e passados. O choque de hoje ainda não existia ontem; o de ontem está dentro do $y$ de hoje.
5. A partir de $k=3$. Para $k\gt q=2$, nenhum choque do MA alcança $y_{t-k}$, e sobra $\gamma_k=\phi\gamma_{k-1}$.
6. Aumenta $\gamma_0$ e não muda $\gamma_k$ para $k\ge1$. Todas as autocorrelações encolhem na mesma proporção: a série observada parece menos persistente.
7. Um choque muda o nível da série para sempre. Num processo estacionário, o efeito desaparece.
8. Na determinística, a série oscila em torno de uma reta e volta a ela; tira-se por regressão. Na estocástica, a tendência é a soma dos choques e não há para onde voltar; tira-se por diferença.
9. É drift quando há raiz unitária ($\gamma=0$): ela se acumula e vira crescimento. Se a série é estacionária ($\gamma\lt0$), a constante é $-\gamma\mu$ e só fixa a média.
10. Porque, sob $H_0$, o regressor $y_{t-1}$ não é estacionário, e a estatística não tem distribuição $t$. A tabela certa depende dos termos determinísticos do modelo.
11. Porque omitir um termo determinístico que existe distorce o teste. Parte-se do geral e retiram-se os termos que os $\phi$ mostram desnecessários, porque termo sobrando tira poder.
12. Porque os dois modelos são ajustados a séries diferentes, o nível e a variação, e as verossimilhanças não são comparáveis. Decide-se por teste de raiz unitária, diagnóstico e previsão fora da amostra.
13. Não rejeitar. A nula é ausência de autocorrelação nos resíduos, e resíduo sem memória significa que o modelo captou toda a dinâmica.
14. Parte sazonal presente ($P$ ou $Q$ maior que zero) e $D=0$, sem diferença sazonal.

**Para aprofundar cada bloco:** a [apostila](../apostila/README.md) tem um capítulo por bloco, com "perguntas em cadeia" no fim de cada um; o guia [não posso errar](nao_posso_errar.md) traz "o sentido de cada linha" nas nove questões-tipo.

<!-- conferência numérica
| chave_R | nota |
|---|---|
| pv_p1_q2_raiz_ar | 1,25 |
| pv_p1_q2_raiz_ma_pos | 2 |
| pv_p1_q2_raiz_ma_neg | -5 |
| pv_p1_q2_aux1 | 0,5 |
| pv_p1_q2_aux2 | 0,3 |
| pv_p1_q2_g0 | 1,5 |
| pv_p1_q2_rho1 | 0,5667 |
| pv_p1_q2_rho2 | 0,3867 |
| pv_p1_q2_rho3 | 0,3093 |
| pv_p1_q3_gx0 | 1,3333 |
| pv_p1_q3_gz0 | 5,3333 |
| pv_p1_q3_rho1 | 0,125 |
-->
