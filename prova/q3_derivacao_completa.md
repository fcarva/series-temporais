---
title: "Questão 3 da P1 — a derivação completa, linha por linha"
disciplina: Econometria II (PPGEco/UFES)
professor: Guilherme Pereira
periodo: 2026
prova: "05/11/2026"
lista: LST
aulas: "AU02"
status: verificado
verificacao:
  derivacao: ok
  numerica: ok
tags:
  - series-temporais
  - mestrado/ppgeco
  - prova
aliases:
  - Questão 3 da P1 — derivação completa
---

# Questão 3 da P1: a derivação completa

Esta é a Q3 inteira, sem nenhum pulo: cada linha faz **uma** operação, com o motivo entre colchetes. O objetivo é que não reste nenhum "de onde veio isso?", em especial o $\tfrac43$.

**O enunciado, em resumo.** $x_t=0{,}5x_{t-1}+\varepsilon_t$, com $\varepsilon_t\sim RB(0,1)$. O ruído $v_t\sim RB(0,1)$ não se correlaciona com $\varepsilon$ em nenhuma data. Observa-se só $z_t=x_t+2v_t$. Pede-se: a) a autocovariância de $z_t$; b) se $z_t$ é estacionário.

## O mapa da conta

A resposta do item a) é a fórmula $\gamma_z(k)=\gamma_x(k)+4\gamma_v(k)$ **com os números dentro**. Para isso são precisos três ingredientes, e cada um é uma conta separada:

| Etapa | O que se calcula | Resultado | Onde entra |
|---|---|---|---|
| 1 | o que o enunciado dá, escrito como momentos | tabela de hipóteses | em todas as linhas |
| 2 | média de $x_t$ | 0 | permite usar $\gamma=E(\text{produto})$ |
| 3 | variância de $x_t$ | $\gamma_x(0)=\tfrac43$ | **o $\tfrac43$** |
| 4 | autocovariâncias de $x_t$ | $\gamma_x(k)=\tfrac43\,0{,}5^k$ | o termo de $x$ |
| 5 | momentos de $v_t$ | $\gamma_v(0)=1$; $\gamma_v(k)=0$ | o termo de $v$ |
| 6 | a fórmula de $\gamma_z(k)$: os quatro termos | $\gamma_x(k)+4\gamma_v(k)$ | junta tudo |
| 7 | os números, com $k=0$ e $k\ge1$ separados | $\tfrac{16}{3}$; $\tfrac43\,0{,}5^k$ | a resposta de a) |
| 8 | as três condições de $z_t$ | estacionário | a resposta de b) |

Na prova, a sua folha fez a etapa 6 e parou. As etapas 3, 4, 5 e 7 são o que faltou.

## Etapa 1: o que o enunciado dá

Cada frase do enunciado vira uma igualdade que se pode usar numa linha.

| Rótulo | Do enunciado | Em símbolos |
|---|---|---|
| [RBε] | $\varepsilon_t\sim RB(0,1)$ | $E(\varepsilon_t)=0$; $E(\varepsilon_t^2)=1$; $E(\varepsilon_t\varepsilon_s)=0$ se $t\ne s$ |
| [RBv] | $v_t\sim RB(0,1)$ | $E(v_t)=0$; $E(v_t^2)=1$; $E(v_tv_s)=0$ se $t\ne s$ |
| [NC] | $\varepsilon$ e $v$ não correlacionados | $E(\varepsilon_tv_s)=0$ para **quaisquer** $t$ e $s$ |
| [E] | $x_t$ é AR(1) com $\lvert0{,}5\rvert\lt1$: estacionário | média, variância e autocovariâncias de $x$ não dependem de $t$ |
| [C] | $x_t$ só depende de choques presentes e passados | $E(x_{t-k}\varepsilon_t)=0$ para $k\ge1$ |
| [L] | linearidade | $E(aX+bY)=aE(X)+bE(Y)$ |

O [C] merece uma linha de justificativa. Substituindo o AR(1) nele mesmo:

$$
\begin{aligned}
\text{(1)}\quad & x_t=0{,}5x_{t-1}+\varepsilon_t && [\text{modelo}]\\
\text{(2)}\quad & x_t=0{,}5\,(0{,}5x_{t-2}+\varepsilon_{t-1})+\varepsilon_t && [\text{o modelo em } t-1]\\
\text{(3)}\quad & x_t=\varepsilon_t+0{,}5\varepsilon_{t-1}+0{,}25x_{t-2} && [\text{distribui}]\\
\text{(4)}\quad & x_t=\varepsilon_t+0{,}5\varepsilon_{t-1}+0{,}25\varepsilon_{t-2}+\dots=\sum_{j=0}^{\infty}0{,}5^j\varepsilon_{t-j} && [\text{repete; } 0{,}5^j\to0]
\end{aligned}
$$

$x_t$ é uma soma de choques $\varepsilon$ de hoje para trás. Duas consequências, usadas adiante:
- $x_{t-1}$ só contém $\varepsilon_{t-1},\varepsilon_{t-2},\dots$: não contém $\varepsilon_t$. Daí o [C].
- $x_t$ só contém choques $\varepsilon$, nenhum $v$. Daí os termos cruzados zerarem na etapa 6.

## Etapa 2: a média de $x_t$

$$
\begin{aligned}
\text{(5)}\quad & E(x_t)=E(0{,}5x_{t-1}+\varepsilon_t) && [\text{modelo}]\\
\text{(6)}\quad & E(x_t)=0{,}5E(x_{t-1})+E(\varepsilon_t) && [\text{L}]\\
\text{(7)}\quad & E(x_t)=E(x_{t-1})=\mu_x && [\text{E: média constante}]\\
\text{(8)}\quad & \mu_x=0{,}5\mu_x+0 && [\text{RBε}]\\
\text{(9)}\quad & \mu_x-0{,}5\mu_x=0 && [\text{passa } 0{,}5\mu_x]\\
\text{(10)}\quad & 0{,}5\mu_x=0\Rightarrow\mu_x=0 && [\text{divide por } 0{,}5]
\end{aligned}
$$

Como a média é zero, a covariância é a esperança do produto: $\gamma_x(k)=E(x_tx_{t-k})$, sem subtrair nada.

## Etapa 3: a variância de $x_t$, de onde vem o $\tfrac43$

$$
\begin{aligned}
\text{(11)}\quad & \gamma_x(0)=\operatorname{Var}(x_t)=E(x_t^2) && [\mu_x=0]\\
\text{(12)}\quad & \gamma_x(0)=E\big((0{,}5x_{t-1}+\varepsilon_t)^2\big) && [\text{troca } x_t \text{ pelo modelo}]\\
\text{(13)}\quad & (0{,}5x_{t-1}+\varepsilon_t)^2=(0{,}5x_{t-1})^2+2\,(0{,}5x_{t-1})(\varepsilon_t)+\varepsilon_t^2 && [(a+b)^2=a^2+2ab+b^2]\\
\text{(14)}\quad & \phantom{(0{,}5x_{t-1}+\varepsilon_t)^2}=0{,}25x_{t-1}^2+x_{t-1}\varepsilon_t+\varepsilon_t^2 && [0{,}5^2=0{,}25;\ 2\cdot0{,}5=1]\\
\text{(15)}\quad & \gamma_x(0)=0{,}25E(x_{t-1}^2)+E(x_{t-1}\varepsilon_t)+E(\varepsilon_t^2) && [\text{L}]\\
\text{(16)}\quad & E(x_{t-1}^2)=\gamma_x(0) && [\text{E: mesma variância em } t-1]\\
\text{(17)}\quad & E(x_{t-1}\varepsilon_t)=0 && [\text{C: } \varepsilon_t \text{ não está em } x_{t-1}]\\
\text{(18)}\quad & E(\varepsilon_t^2)=1 && [\text{RBε}]\\
\text{(19)}\quad & \gamma_x(0)=0{,}25\gamma_x(0)+0+1 && [(16),(17),(18)\text{ em }(15)]\\
\text{(20)}\quad & \gamma_x(0)-0{,}25\gamma_x(0)=1 && [\text{passa } 0{,}25\gamma_x(0)]\\
\text{(21)}\quad & (1-0{,}25)\gamma_x(0)=1 && [\text{evidência}]\\
\text{(22)}\quad & 0{,}75\gamma_x(0)=1 && [1-0{,}25=0{,}75]\\
\text{(23)}\quad & \gamma_x(0)=\frac{1}{0{,}75}=\frac{1}{3/4}=\frac43 && [0{,}75=\tfrac34;\ \text{inverte a fração}]
\end{aligned}
$$

> [!IMPORTANT]
> **O passo que parece estranho: a incógnita dos dois lados**
> Na linha (19), $\gamma_x(0)$ aparece à esquerda e à direita. Isso não é um círculo: é uma equação de primeiro grau, como $u=0{,}25u+1$. A linha (16) é o que permite isso: como o processo é estacionário, a variância de ontem é **o mesmo número** que a de hoje.

**As três peças da linha (15), em palavras:**
- $0{,}25\gamma_x(0)$: a parte da variância de hoje **herdada** de ontem. O $0{,}5$ entra ao quadrado.
- $0$: ontem e o choque de hoje não têm nada em comum.
- $1$: a variância **nova**, trazida pelo choque de hoje.

**Conferência por outro caminho.** Pela linha (4), $x_t=\sum0{,}5^j\varepsilon_{t-j}$, com choques não correlacionados de variância 1. A variância da soma é a soma das variâncias:

$$
\gamma_x(0)=\sum_{j=0}^{\infty}(0{,}5^j)^2=\sum_{j=0}^{\infty}0{,}25^j=1+0{,}25+0{,}0625+\dots=\frac{1}{1-0{,}25}=\frac43
$$

É a soma de uma progressão geométrica de razão $0{,}25$. Dá o mesmo $\tfrac43$.

**A fórmula para guardar:** num AR(1), $\gamma_x(0)=\dfrac{\sigma^2}{1-\phi^2}$. Aqui, $\dfrac{1}{1-0{,}5^2}$.

## Etapa 4: as autocovariâncias de $x_t$

Primeiro com $k=1$, para ver cada peça.

$$
\begin{aligned}
\text{(24)}\quad & \gamma_x(1)=E(x_tx_{t-1}) && [\mu_x=0]\\
\text{(25)}\quad & \gamma_x(1)=E\big((0{,}5x_{t-1}+\varepsilon_t)\,x_{t-1}\big) && [\text{troca } x_t \text{ pelo modelo}]\\
\text{(26)}\quad & \gamma_x(1)=0{,}5E(x_{t-1}^2)+E(\varepsilon_tx_{t-1}) && [\text{distribui; L}]\\
\text{(27)}\quad & \gamma_x(1)=0{,}5\gamma_x(0)+0 && [\text{E; C}]\\
\text{(28)}\quad & \gamma_x(1)=0{,}5\cdot\tfrac43=\tfrac46=\tfrac23 && [\text{conta}]
\end{aligned}
$$

Agora com $k$ qualquer, $k\ge1$:

$$
\begin{aligned}
\text{(29)}\quad & \gamma_x(k)=E(x_tx_{t-k})=E\big((0{,}5x_{t-1}+\varepsilon_t)\,x_{t-k}\big) && [\text{troca } x_t]\\
\text{(30)}\quad & \gamma_x(k)=0{,}5E(x_{t-1}x_{t-k})+E(\varepsilon_tx_{t-k}) && [\text{L}]\\
\text{(31)}\quad & E(x_{t-1}x_{t-k})=\gamma_x(k-1) && [\text{E: a distância entre } t-1 \text{ e } t-k \text{ é } k-1]\\
\text{(32)}\quad & E(\varepsilon_tx_{t-k})=0 && [\text{C}]\\
\text{(33)}\quad & \gamma_x(k)=0{,}5\gamma_x(k-1) && [\text{substitui}]\\
\text{(34)}\quad & \gamma_x(k)=0{,}5\cdot0{,}5\,\gamma_x(k-2)=\dots=0{,}5^k\gamma_x(0) && [\text{aplica (33) } k \text{ vezes}]\\
\text{(35)}\quad & \gamma_x(k)=\tfrac43\,0{,}5^k && [\gamma_x(0)=\tfrac43]
\end{aligned}
$$

| $k$ | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| $\gamma_x(k)$ | $\tfrac43$ | $\tfrac23$ | $\tfrac13$ | $\tfrac16$ |

Cada valor é metade do anterior.

## Etapa 5: os momentos de $v_t$

$v_t$ é ruído branco. Não há conta: é ler o [RBv].

$$
\begin{aligned}
\text{(36)}\quad & \gamma_v(0)=E(v_t^2)=1 && [\text{RBv}]\\
\text{(37)}\quad & \gamma_v(k)=E(v_tv_{t-k})=0,\quad k\ge1 && [\text{RBv: datas diferentes}]
\end{aligned}
$$

> [!CAUTION]
> **Esta é a linha que faltou para o item não levar o X**
> A fórmula $\gamma_z(k)=\gamma_x(k)+4\gamma_v(k)$ está certa, mas esconde que $\gamma_v(k)$ **é zero em toda defasagem menos a primeira**. Sem dizer isso, parece que o termo do ruído existe para todo $k$.

## Etapa 6: a fórmula de $\gamma_z(k)$

$$
\begin{aligned}
\text{(38)}\quad & E(z_t)=E(x_t+2v_t)=E(x_t)+2E(v_t)=0+2\cdot0=0 && [\text{L; etapa 2; RBv}]\\
\text{(39)}\quad & \gamma_z(k)=E(z_tz_{t-k}) && [\text{média zero}]\\
\text{(40)}\quad & \gamma_z(k)=E\big((x_t+2v_t)(x_{t-k}+2v_{t-k})\big) && [\text{troca } z \text{ nas duas datas}]\\
\text{(41)}\quad & (x_t+2v_t)(x_{t-k}+2v_{t-k})=x_tx_{t-k}+2x_tv_{t-k}+2v_tx_{t-k}+4v_tv_{t-k} && [\text{quatro produtos}]\\
\text{(42)}\quad & \gamma_z(k)=E(x_tx_{t-k})+2E(x_tv_{t-k})+2E(v_tx_{t-k})+4E(v_tv_{t-k}) && [\text{L}]
\end{aligned}
$$

**Os quatro produtos da linha (41)**, um por um, para não perder nenhum:

| Produto | Primeiro fator | Segundo fator | Resultado |
|---|---|---|---|
| 1 | $x_t$ | $x_{t-k}$ | $x_tx_{t-k}$ |
| 2 | $x_t$ | $2v_{t-k}$ | $2x_tv_{t-k}$ |
| 3 | $2v_t$ | $x_{t-k}$ | $2v_tx_{t-k}$ |
| 4 | $2v_t$ | $2v_{t-k}$ | $4v_tv_{t-k}$ |

O 4 do último vem de $2\times2$.

Agora cada esperança da linha (42):

$$
\begin{aligned}
\text{(43)}\quad & E(x_tx_{t-k})=\gamma_x(k) && [\text{termo 1: definição}]\\
\text{(44)}\quad & E(x_tv_{t-k})=E\Big(\sum_j0{,}5^j\varepsilon_{t-j}\,v_{t-k}\Big)=\sum_j0{,}5^jE(\varepsilon_{t-j}v_{t-k})=0 && [\text{termo 2: linha (4); L; NC}]\\
\text{(45)}\quad & E(v_tx_{t-k})=\sum_j0{,}5^jE(v_t\varepsilon_{t-k-j})=0 && [\text{termo 3: idem}]\\
\text{(46)}\quad & E(v_tv_{t-k})=\gamma_v(k) && [\text{termo 4: definição}]\\
\text{(47)}\quad & \gamma_z(k)=\gamma_x(k)+2\cdot0+2\cdot0+4\gamma_v(k) && [\text{substitui em (42)}]\\
\text{(48)}\quad & \gamma_z(k)=\gamma_x(k)+4\gamma_v(k) && [\text{simplifica}]
\end{aligned}
$$

Na prova, basta escrever nas linhas (44) e (45): "zero, porque $x$ só depende de $\varepsilon$, e $\varepsilon$ e $v$ não se correlacionam em nenhuma data". O que não pode faltar é **o motivo**.

## Etapa 7: os números

A linha (48) vale para todo $k$. O termo do ruído muda conforme $k$, e por isso separam-se os dois casos.

**Caso $k=0$:**

$$
\begin{aligned}
\text{(49)}\quad & \gamma_z(0)=\gamma_x(0)+4\gamma_v(0) && [(48)\text{ com } k=0]\\
\text{(50)}\quad & \gamma_z(0)=\tfrac43+4\cdot1 && [\text{linhas (23) e (36)}]\\
\text{(51)}\quad & \gamma_z(0)=\tfrac43+\tfrac{12}{3} && [4=\tfrac{12}{3}:\ \text{mesmo denominador}]\\
\text{(52)}\quad & \gamma_z(0)=\tfrac{16}{3}=5{,}3333 && [\text{soma os numeradores}]
\end{aligned}
$$

**Caso $k\ge1$:**

$$
\begin{aligned}
\text{(53)}\quad & \gamma_z(k)=\gamma_x(k)+4\gamma_v(k) && [(48)]\\
\text{(54)}\quad & \gamma_z(k)=\gamma_x(k)+4\cdot0 && [\text{linha (37)}]\\
\text{(55)}\quad & \gamma_z(k)=\tfrac43\,0{,}5^k && [\text{linha (35)}]\\
\text{(56)}\quad & \gamma_z(1)=\tfrac23=0{,}6667;\quad \gamma_z(2)=\tfrac13=0{,}3333;\quad \gamma_z(3)=\tfrac16=0{,}1667 && [k=1,2,3]
\end{aligned}
$$

**A autocorrelação**, que é a autocovariância dividida pela variância de $z$:

$$
\begin{aligned}
\text{(57)}\quad & \rho_z(1)=\frac{\gamma_z(1)}{\gamma_z(0)}=\frac{2/3}{16/3}=\frac23\cdot\frac{3}{16}=\frac{2}{16}=0{,}125 && [\text{inverte e multiplica}]\\
\text{(58)}\quad & \rho_z(2)=\frac{1/3}{16/3}=\frac{1}{16}=0{,}0625 && [\text{idem}]\\
\text{(58')}\quad & \rho_z(3)=\frac{1/6}{16/3}=\frac{1}{32}=0{,}03125 && [\text{idem}]\\
\text{(59)}\quad & \rho_z(k)=0{,}125\cdot0{,}5^{k-1},\quad k\ge1 && [\text{cada uma é metade da anterior}]
\end{aligned}
$$

**O quadro final do item a):**

| $k$ | $\gamma_x(k)$ | $4\gamma_v(k)$ | $\gamma_z(k)$ | $\rho_x(k)$ | $\rho_z(k)$ |
|---|---|---|---|---|---|
| 0 | $\tfrac43$ | 4 | $\tfrac{16}{3}$ | 1 | 1 |
| 1 | $\tfrac23$ | 0 | $\tfrac23$ | 0,5 | 0,125 |
| 2 | $\tfrac13$ | 0 | $\tfrac13$ | 0,25 | 0,0625 |
| 3 | $\tfrac16$ | 0 | $\tfrac16$ | 0,125 | 0,03125 |

**A leitura.** O ruído só entra na linha $k=0$. Ele quadruplica a variância (de $\tfrac43$ para $\tfrac{16}{3}$) e não toca nas outras autocovariâncias. Por isso toda a FAC de $z$ é a de $x$ dividida por 4: o sinal responde por $0{,}25$ da variância de $z$, e a série observada parece muito menos persistente que o processo verdadeiro.

## Etapa 8: o item b), $z_t$ é estacionário?

A definição pede três condições, **de $z_t$**.

$$
\begin{aligned}
\text{(60)}\quad & E(z_t)=0 \text{ para todo } t && [\text{linha (38): média constante}]\\
\text{(61)}\quad & \operatorname{Var}(z_t)=\gamma_z(0)=\tfrac{16}{3}\lt\infty \text{ para todo } t && [\text{linha (52): finita e constante}]\\
\text{(62)}\quad & \operatorname{Cov}(z_t,z_{t-k})=\tfrac43\,0{,}5^k,\ k\ge1 && [\text{linha (55): só depende de } k]\\
\text{(63)}\quad & \text{nenhuma das três depende de } t\Rightarrow z_t \text{ é fracamente estacionário} && [\text{definição}]
\end{aligned}
$$

**Por que isso acontece:** $x_t$ é estacionário, porque a raiz de $1-0{,}5z=0$ é $z=2$, de módulo maior que 1. $v_t$ é ruído branco, que é estacionário. E os dois não se correlacionam. A soma de processos estacionários não correlacionados é estacionária.

> [!WARNING]
> **O que a folha tinha, e por que valeu 0,3**
> A folha mostrou a raiz $\lvert z\rvert=2$ e escreveu "é estacionário, pois as covariâncias cruzadas se anulam". A raiz prova a estacionariedade de $x_t$, que é um passo. A pergunta é sobre $z_t$: faltaram as linhas (60) a (62).

## A resposta como vai na prova

Com tudo entendido, a versão para a folha tem doze linhas.

**a)**
1. $\gamma_z(k)=E\big((x_t+2v_t)(x_{t-k}+2v_{t-k})\big)$, pois $E(z_t)=0$.
2. $=\gamma_x(k)+2E(x_tv_{t-k})+2E(v_tx_{t-k})+4\gamma_v(k)$.
3. Os dois termos do meio são zero: $x$ depende só de $\varepsilon$, não correlacionado com $v$.
4. $\gamma_z(k)=\gamma_x(k)+4\gamma_v(k)$.
5. AR(1): $\gamma_x(0)=0{,}25\gamma_x(0)+1\Rightarrow\gamma_x(0)=\tfrac43$; $\gamma_x(k)=0{,}5^k\cdot\tfrac43$.
6. Ruído branco: $\gamma_v(0)=1$; $\gamma_v(k)=0$ para $k\ge1$.
7. $\gamma_z(0)=\tfrac43+4=\tfrac{16}{3}$.
8. $\gamma_z(k)=\tfrac43\,0{,}5^k$ para $k\ge1$: $\tfrac23$, $\tfrac13$, $\tfrac16$.

**b)**
1. $E(z_t)=E(x_t)+2E(v_t)=0$, constante.
2. $\operatorname{Var}(z_t)=\tfrac{16}{3}$, finita e constante.
3. $\operatorname{Cov}(z_t,z_{t-k})=\tfrac43\,0{,}5^k$, depende só de $k$.
4. Logo $z_t$ é estacionário: soma de dois processos estacionários não correlacionados.

## Com letras, para qualquer número

Se a prova trocar os números: $x_t=\phi x_{t-1}+\varepsilon_t$, $\varepsilon_t\sim RB(0,\sigma^2_\varepsilon)$, $v_t\sim RB(0,\sigma^2_v)$ e $z_t=x_t+c\,v_t$.

| Objeto | Fórmula | Na P1 |
|---|---|---|
| $\gamma_x(0)$ | $\dfrac{\sigma^2_\varepsilon}{1-\phi^2}$ | $\dfrac{1}{1-0{,}25}=\tfrac43$ |
| $\gamma_x(k)$ | $\phi^k\gamma_x(0)$ | $0{,}5^k\cdot\tfrac43$ |
| $\gamma_z(0)$ | $\gamma_x(0)+c^2\sigma^2_v$ | $\tfrac43+4\cdot1=\tfrac{16}{3}$ |
| $\gamma_z(k)$, $k\ge1$ | $\phi^k\gamma_x(0)$ | $0{,}5^k\cdot\tfrac43$ |
| $\rho_z(k)$, $k\ge1$ | $\phi^k\,\dfrac{\gamma_x(0)}{\gamma_z(0)}$ | $0{,}5^k\cdot0{,}25$ |

**Três cuidados quando os números mudam:**
- o coeficiente $c$ entra **ao quadrado**: com $c=-2$, continua $+4$;
- o $c^2$ multiplica a **variância** de $v$: se $\sigma^2_v=0{,}5$, o termo é $4\times0{,}5=2$;
- com $\phi$ negativo, $\gamma_x(k)$ alterna de sinal.

A [prova gêmea](substitutiva.md), questão G3, usa exatamente essas três mudanças.

<!-- conferência numérica
| chave_R | nota |
|---|---|
| pv_p1_q3_gx0 | 1,3333 |
| pv_p1_q3_gx0_psi | 1,3333 |
| pv_p1_q3_gz0 | 5,3333 |
| pv_p1_q3_gz1 | 0,6667 |
| pv_p1_q3_gz2 | 0,3333 |
| pv_p1_q3_gz3 | 0,1667 |
| pv_p1_q3_rho1 | 0,125 |
| pv_p1_q3_rho2 | 0,0625 |
| pv_p1_q3_rho3 | 0,03125 |
| pv_p1_q3_sinal | 0,25 |
-->
