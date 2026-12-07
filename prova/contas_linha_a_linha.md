---
title: "As contas da P1, linha por linha — uma operação por linha, com o algoritmo de cada conta"
disciplina: Econometria II (PPGEco/UFES)
professor: Guilherme Pereira
periodo: 2026
prova: "09/12/2026"
lista: LST
aulas: "AU02; AU04; AU05"
status: verificado
verificacao:
  derivacao: ok
  numerica: ok
tags:
  - series-temporais
  - mestrado/ppgeco
  - prova
aliases:
  - As contas da P1, linha por linha
---

# As contas da P1, linha por linha

Esta é a versão sem pulo das questões de conta: **uma operação por linha**, com o motivo entre colchetes à direita. Cada conta vem como um **algoritmo**, uma sequência fixa de passos que serve para qualquer número que o professor troque, e termina com as **conferências** que pegam o erro antes de entregar. O [guia de interpretação](interpretacao.md) cuida do que dizer; este cuida de como calcular.

| Seção | Conta | Onde caiu |
|---|---|---|
| 1 | as oito regras que justificam todas as linhas | — |
| 2 | raízes dos polinômios: Bhaskara sem erro de sinal | Q2 a) |
| 3 | os momentos auxiliares $E(y_t\varepsilon_{t-j})$ | Q2 b) |
| 4 | as equações de $\gamma_0$ e $\gamma_1$ e o sistema | Q2 b) |
| 5 | $\gamma_2$, a recursão e a FAC | Q2 b) |
| 6 | o ARMA(1,2) com letras: a fórmula para qualquer número | Q2 |
| 7 | a variância e a autocovariância do AR(1) | Q3 a) |
| 8 | a autocovariância de uma soma: os quatro produtos | Q3 a) |
| 9 | a equação do SARIMA: multiplicar polinômios e isolar $y_t$ | Q1 d) |
| 10 | a cadeia do Dickey-Fuller como algoritmo | Q4 b) |
| 11 | a lista de conferências | todas |

**Legenda dos colchetes:**
- [L]: linearidade da esperança (regra R1);
- [RB]: ruído branco (regras R2 e R3);
- [C]: causalidade (regra R4);
- [E]: estacionariedade (regra R5);
- [aux $j$]: uso do momento auxiliar da defasagem $j$ (regra R6).

## 1. As oito regras

Toda linha das contas abaixo usa uma destas regras e nenhuma outra.

| Regra | Enunciado | Para que serve |
|---|---|---|
| **R1** [L] | $E(aX+bY)=aE(X)+bE(Y)$ | abrir a esperança de uma soma, termo por termo |
| **R2** [RB] | $E(\varepsilon_t)=0$ e $E(\varepsilon_t^2)=\sigma^2$ | choque com ele mesmo dá $\sigma^2$ |
| **R3** [RB] | $E(\varepsilon_t\varepsilon_s)=0$ se $t\ne s$ | choques de datas diferentes dão zero |
| **R4** [C] | $E(y_{t-k}\varepsilon_t)=0$ para $k\ge1$ | choque **mais novo** que o $y$ dá zero |
| **R5** [E] | $E(y_ty_{t-k})=\gamma_k$ em qualquer data; $\gamma_{-k}=\gamma_k$ | $E(y_{t-1}y_{t-1})=\gamma_0$, $E(y_{t-1}y_{t-2})=\gamma_1$ |
| **R6** [aux] | $E(y_t\varepsilon_{t-j})$ só depende da distância $j$ | $E(y_{t-1}\varepsilon_{t-2})=E(y_t\varepsilon_{t-1})$ |
| **R7** | $\operatorname{Var}(aX)=a^2\operatorname{Var}(X)$ | o 2 de $2v_t$ vira 4 |
| **R8** | $(a+b)(c+d)=ac+ad+bc+bd$ | todo produto de duas somas tem quatro termos |

> [!CAUTION]
> **A regra que custou ponto na P1**
> A R4 só zera quando o choque é **mais novo** que o $y$. Se o choque é da mesma data ou **mais velho**, não zera: vale um momento auxiliar (R6). Antes de escrever "= 0", compare os dois índices: o do choque é maior que o do $y$?

**O teste dos índices**, para decidir cada $E(y_{a}\varepsilon_{b})$:

| Comparação | Resultado | Exemplo |
|---|---|---|
| $b\gt a$: choque mais novo | 0, pela R4 | $E(y_{t-1}\varepsilon_t)=0$ |
| $b=a$: mesma data | $\sigma^2$ | $E(y_{t-1}\varepsilon_{t-1})=\sigma^2$ |
| $b\lt a$: choque mais velho, distância $j=a-b$ | o auxiliar da defasagem $j$ | $E(y_{t-1}\varepsilon_{t-2})$ tem $j=1$ |

## 2. Raízes dos polinômios (Q2 a)

O modelo: $y_t=0{,}8y_{t-1}+\varepsilon_t-0{,}3\varepsilon_{t-1}-0{,}1\varepsilon_{t-2}$.

### Algoritmo

1. Passe tudo o que é $y$ para a esquerda.
2. Troque cada defasagem por uma potência de $L$ e ponha em evidência.
3. Troque $L$ por um número $z$ e iguale cada polinômio a zero.
4. Grau 1: isole $z$. Grau 2: escreva na forma $az^2+bz+c=0$ e use Bhaskara.
5. Compare o **módulo** de cada raiz com 1.
6. Confira pela soma e pelo produto das raízes.

### Linha por linha

$$
\begin{aligned}
\text{(1)}\quad & y_t-0{,}8y_{t-1}=\varepsilon_t-0{,}3\varepsilon_{t-1}-0{,}1\varepsilon_{t-2} && [\text{passo 1}]\\
\text{(2)}\quad & y_t-0{,}8Ly_t=\varepsilon_t-0{,}3L\varepsilon_t-0{,}1L^2\varepsilon_t && [y_{t-1}=Ly_t]\\
\text{(3)}\quad & (1-0{,}8L)\,y_t=(1-0{,}3L-0{,}1L^2)\,\varepsilon_t && [\text{evidência}]\\
\text{(4)}\quad & \phi(z)=1-0{,}8z,\qquad \theta(z)=1-0{,}3z-0{,}1z^2 && [L\to z]
\end{aligned}
$$

**A raiz do AR:**

$$
\begin{aligned}
\text{(5)}\quad & 1-0{,}8z=0 && [\phi(z)=0]\\
\text{(6)}\quad & 0{,}8z=1 && [\text{soma } 0{,}8z \text{ dos dois lados}]\\
\text{(7)}\quad & z=\tfrac{1}{0{,}8}=1{,}25 && [\text{divide por } 0{,}8]\\
\text{(8)}\quad & \lvert1{,}25\rvert\gt1\Rightarrow\text{estacionário} && [\text{critério}]
\end{aligned}
$$

**As raízes do MA.** O passo que evita o erro de sinal é reordenar antes de aplicar a fórmula:

$$
\begin{aligned}
\text{(9)}\quad & 1-0{,}3z-0{,}1z^2=0 && [\theta(z)=0]\\
\text{(10)}\quad & -0{,}1z^2-0{,}3z+1=0 && [\text{ordem: } z^2,\ z,\ \text{constante}]\\
\text{(11)}\quad & a=-0{,}1;\quad b=-0{,}3;\quad c=1 && [\text{lê os três coeficientes}]\\
\text{(12)}\quad & \Delta=b^2-4ac=(-0{,}3)^2-4(-0{,}1)(1) && [\text{discriminante}]\\
\text{(13)}\quad & \Delta=0{,}09+0{,}4=0{,}49 && [\text{menos com menos dá mais}]\\
\text{(14)}\quad & \sqrt{\Delta}=0{,}7 && [0{,}7^2=0{,}49]\\
\text{(15)}\quad & z=\frac{-b\pm\sqrt\Delta}{2a}=\frac{0{,}3\pm0{,}7}{-0{,}2} && [-b=+0{,}3;\ 2a=-0{,}2]\\
\text{(16)}\quad & z_1=\frac{0{,}3+0{,}7}{-0{,}2}=\frac{1}{-0{,}2}=-5 && [\text{sinal de mais}]\\
\text{(17)}\quad & z_2=\frac{0{,}3-0{,}7}{-0{,}2}=\frac{-0{,}4}{-0{,}2}=2 && [\text{sinal de menos}]\\
\text{(18)}\quad & \lvert-5\rvert=5\gt1,\ \lvert2\rvert=2\gt1\Rightarrow\text{invertível} && [\text{critério}]
\end{aligned}
$$

### Conferência

- **Soma e produto.** Para $az^2+bz+c=0$: $z_1+z_2=-b/a$ e $z_1z_2=c/a$.
  - soma: $-5+2=-3$, e $-b/a=0{,}3/(-0{,}1)=-3$. Confere.
  - produto: $(-5)(2)=-10$, e $c/a=1/(-0{,}1)=-10$. Confere.
- **Fatoração.** Com raízes $z_1$ e $z_2$, $\theta(z)=(1-z/z_1)(1-z/z_2)=(1+0{,}2z)(1-0{,}5z)$. Multiplicando: $1-0{,}5z+0{,}2z-0{,}1z^2=1-0{,}3z-0{,}1z^2$. Confere.

> [!WARNING]
> **Onde se erra**
> - Ler $a$, $b$ e $c$ com o polinômio fora de ordem: em $1-0{,}3z-0{,}1z^2$, o $a$ é o coeficiente de $z^2$, que é $-0{,}1$, e não 1.
> - Esquecer que $-b$ com $b$ negativo fica positivo.
> - Comparar a raiz com 1 sem o módulo: $-5$ é menor que 1, e $\lvert-5\rvert$ é maior.
> - Escrever a raiz com a série ($\phi(y_t)=0$). A variável do polinômio é um número $z$.

## 3. Os momentos auxiliares (Q2 b)

### Algoritmo

1. Escreva a equação do modelo isolada em $y_t$.
2. Multiplique **todos** os termos pelo choque $\varepsilon_{t-j}$.
3. Tire a esperança e abra termo por termo (R1).
4. Em cada termo, aplique o teste dos índices da seção 1.
5. Faça $j=0$, depois $j=1$, depois $j=2$, **nessa ordem**: cada auxiliar usa o anterior.

### Auxiliar 0: multiplicar por $\varepsilon_t$

$$
\begin{aligned}
\text{(1)}\quad & y_t\varepsilon_t=0{,}8y_{t-1}\varepsilon_t+\varepsilon_t\varepsilon_t-0{,}3\varepsilon_{t-1}\varepsilon_t-0{,}1\varepsilon_{t-2}\varepsilon_t && [\times\varepsilon_t]\\
\text{(2)}\quad & E(y_t\varepsilon_t)=0{,}8E(y_{t-1}\varepsilon_t)+E(\varepsilon_t^2)-0{,}3E(\varepsilon_{t-1}\varepsilon_t)-0{,}1E(\varepsilon_{t-2}\varepsilon_t) && [\text{L}]\\
\text{(3)}\quad & E(y_{t-1}\varepsilon_t)=0 && [\text{C: choque mais novo}]\\
\text{(4)}\quad & E(\varepsilon_t^2)=\sigma^2 && [\text{RB}]\\
\text{(5)}\quad & E(\varepsilon_{t-1}\varepsilon_t)=0,\quad E(\varepsilon_{t-2}\varepsilon_t)=0 && [\text{RB: datas diferentes}]\\
\text{(6)}\quad & E(y_t\varepsilon_t)=0{,}8(0)+\sigma^2-0{,}3(0)-0{,}1(0)=\sigma^2 && [\text{substitui}]
\end{aligned}
$$

### Auxiliar 1: multiplicar por $\varepsilon_{t-1}$

$$
\begin{aligned}
\text{(7)}\quad & E(y_t\varepsilon_{t-1})=0{,}8E(y_{t-1}\varepsilon_{t-1})+E(\varepsilon_t\varepsilon_{t-1})-0{,}3E(\varepsilon_{t-1}^2)-0{,}1E(\varepsilon_{t-2}\varepsilon_{t-1}) && [\times\varepsilon_{t-1};\ \text{L}]\\
\text{(8)}\quad & E(y_{t-1}\varepsilon_{t-1})=\sigma^2 && [\text{mesma data: aux 0}]\\
\text{(9)}\quad & E(\varepsilon_t\varepsilon_{t-1})=0,\quad E(\varepsilon_{t-2}\varepsilon_{t-1})=0 && [\text{RB}]\\
\text{(10)}\quad & E(\varepsilon_{t-1}^2)=\sigma^2 && [\text{RB}]\\
\text{(11)}\quad & E(y_t\varepsilon_{t-1})=0{,}8\sigma^2+0-0{,}3\sigma^2-0=0{,}5\sigma^2 && [\text{substitui}]
\end{aligned}
$$

### Auxiliar 2: multiplicar por $\varepsilon_{t-2}$

$$
\begin{aligned}
\text{(12)}\quad & E(y_t\varepsilon_{t-2})=0{,}8E(y_{t-1}\varepsilon_{t-2})+E(\varepsilon_t\varepsilon_{t-2})-0{,}3E(\varepsilon_{t-1}\varepsilon_{t-2})-0{,}1E(\varepsilon_{t-2}^2) && [\times\varepsilon_{t-2};\ \text{L}]\\
\text{(13)}\quad & E(y_{t-1}\varepsilon_{t-2}):\ \text{choque mais velho, distância } 1 && [\text{teste dos índices}]\\
\text{(14)}\quad & E(y_{t-1}\varepsilon_{t-2})=E(y_t\varepsilon_{t-1})=0{,}5\sigma^2 && [\text{aux 1}]\\
\text{(15)}\quad & E(\varepsilon_t\varepsilon_{t-2})=0,\quad E(\varepsilon_{t-1}\varepsilon_{t-2})=0 && [\text{RB}]\\
\text{(16)}\quad & E(\varepsilon_{t-2}^2)=\sigma^2 && [\text{RB}]\\
\text{(17)}\quad & E(y_t\varepsilon_{t-2})=0{,}8(0{,}5\sigma^2)+0-0-0{,}1\sigma^2 && [\text{substitui}]\\
\text{(18)}\quad & E(y_t\varepsilon_{t-2})=0{,}4\sigma^2-0{,}1\sigma^2=0{,}3\sigma^2 && [\text{conta}]
\end{aligned}
$$

> [!CAUTION]
> **A linha (14) é a que faltou na prova**
> Na folha, o termo $0{,}8E(y_{t-1}\varepsilon_{t-2})$ virou zero, e o auxiliar saiu $-0{,}1\sigma^2$. O choque $\varepsilon_{t-2}$ é **mais velho** que $y_{t-1}$: está dentro dele.

### O quadro para copiar antes de continuar

| Distância $j$ | Auxiliar | Vale também para |
|---|---|---|
| 0 | $E(y_t\varepsilon_t)=\sigma^2$ | $E(y_{t-1}\varepsilon_{t-1})$, $E(y_{t-2}\varepsilon_{t-2})$ |
| 1 | $E(y_t\varepsilon_{t-1})=0{,}5\sigma^2$ | $E(y_{t-1}\varepsilon_{t-2})$ |
| 2 | $E(y_t\varepsilon_{t-2})=0{,}3\sigma^2$ | $E(y_{t-1}\varepsilon_{t-3})$ |
| negativa | 0 | $E(y_{t-1}\varepsilon_t)$, $E(y_{t-2}\varepsilon_{t-1})$ |

Escreva esse quadro na folha. Todas as linhas das seções 4 e 5 só consultam o quadro.

## 4. As equações de $\gamma_0$ e $\gamma_1$ e o sistema

### Algoritmo

1. Para $\gamma_k$: multiplique **todos** os termos da equação por $y_{t-k}$ e tire a esperança.
2. O termo do AR vira um $\gamma$ (R5).
3. Cada termo de choque vira uma consulta ao quadro: calcule a distância $j$ entre o índice do $y$ e o do choque.
4. Junte os termos em $\sigma^2$.
5. Com $\gamma_0$ e $\gamma_1$, resolva o sistema por substituição.

### $\gamma_0$: multiplicar por $y_t$

$$
\begin{aligned}
\text{(1)}\quad & y_ty_t=0{,}8y_{t-1}y_t+\varepsilon_ty_t-0{,}3\varepsilon_{t-1}y_t-0{,}1\varepsilon_{t-2}y_t && [\times y_t]\\
\text{(2)}\quad & E(y_t^2)=0{,}8E(y_{t-1}y_t)+E(\varepsilon_ty_t)-0{,}3E(\varepsilon_{t-1}y_t)-0{,}1E(\varepsilon_{t-2}y_t) && [\text{L}]\\
\text{(3)}\quad & E(y_t^2)=\gamma_0,\quad E(y_{t-1}y_t)=\gamma_1 && [\text{E}]\\
\text{(4)}\quad & E(\varepsilon_ty_t)=\sigma^2 && [\text{aux 0}]\\
\text{(5)}\quad & E(\varepsilon_{t-1}y_t)=0{,}5\sigma^2 && [\text{aux 1}]\\
\text{(6)}\quad & E(\varepsilon_{t-2}y_t)=0{,}3\sigma^2 && [\text{aux 2}]\\
\text{(7)}\quad & \gamma_0=0{,}8\gamma_1+\sigma^2-0{,}3(0{,}5\sigma^2)-0{,}1(0{,}3\sigma^2) && [\text{substitui}]\\
\text{(8)}\quad & \gamma_0=0{,}8\gamma_1+\sigma^2-0{,}15\sigma^2-0{,}03\sigma^2 && [\text{produtos}]\\
\text{(9)}\quad & \gamma_0=0{,}8\gamma_1+0{,}82\sigma^2 && [1-0{,}15-0{,}03=0{,}82]
\end{aligned}
$$

### $\gamma_1$: multiplicar por $y_{t-1}$

$$
\begin{aligned}
\text{(10)}\quad & E(y_ty_{t-1})=0{,}8E(y_{t-1}^2)+E(\varepsilon_ty_{t-1})-0{,}3E(\varepsilon_{t-1}y_{t-1})-0{,}1E(\varepsilon_{t-2}y_{t-1}) && [\times y_{t-1};\ \text{L}]\\
\text{(11)}\quad & E(y_ty_{t-1})=\gamma_1,\quad E(y_{t-1}^2)=\gamma_0 && [\text{E}]\\
\text{(12)}\quad & E(\varepsilon_ty_{t-1})=0 && [\text{C: choque mais novo}]\\
\text{(13)}\quad & E(\varepsilon_{t-1}y_{t-1})=\sigma^2 && [\text{mesma data: aux 0}]\\
\text{(14)}\quad & E(\varepsilon_{t-2}y_{t-1})=0{,}5\sigma^2 && [\text{distância 1: aux 1}]\\
\text{(15)}\quad & \gamma_1=0{,}8\gamma_0+0-0{,}3\sigma^2-0{,}1(0{,}5\sigma^2) && [\text{substitui}]\\
\text{(16)}\quad & \gamma_1=0{,}8\gamma_0-0{,}3\sigma^2-0{,}05\sigma^2 && [\text{produto}]\\
\text{(17)}\quad & \gamma_1=0{,}8\gamma_0-0{,}35\sigma^2 && [-0{,}3-0{,}05=-0{,}35]
\end{aligned}
$$

> [!CAUTION]
> **A linha (14) é o segundo termo que faltou na prova**
> Na folha, $-0{,}1E(\varepsilon_{t-2}y_{t-1})$ virou zero. O termo $-0{,}3\sigma^2$, da linha (13), estava certo.

### O sistema, por substituição

$$
\begin{aligned}
\text{(18)}\quad & \gamma_0=0{,}8\gamma_1+0{,}82\sigma^2 && [\text{eq. (9)}]\\
\text{(19)}\quad & \gamma_1=0{,}8\gamma_0-0{,}35\sigma^2 && [\text{eq. (17)}]\\
\text{(20)}\quad & \gamma_0=0{,}8\,(0{,}8\gamma_0-0{,}35\sigma^2)+0{,}82\sigma^2 && [(19)\text{ em }(18)]\\
\text{(21)}\quad & \gamma_0=0{,}64\gamma_0-0{,}28\sigma^2+0{,}82\sigma^2 && [\text{distribui o } 0{,}8]\\
\text{(22)}\quad & \gamma_0=0{,}64\gamma_0+0{,}54\sigma^2 && [-0{,}28+0{,}82=0{,}54]\\
\text{(23)}\quad & \gamma_0-0{,}64\gamma_0=0{,}54\sigma^2 && [\text{passa } 0{,}64\gamma_0]\\
\text{(24)}\quad & 0{,}36\gamma_0=0{,}54\sigma^2 && [1-0{,}64=0{,}36]\\
\text{(25)}\quad & \gamma_0=\tfrac{0{,}54}{0{,}36}\sigma^2=\tfrac{54}{36}\sigma^2=1{,}5\sigma^2 && [\text{divide}]\\
\text{(26)}\quad & \gamma_1=0{,}8(1{,}5\sigma^2)-0{,}35\sigma^2 && [\text{volta em }(19)]\\
\text{(27)}\quad & \gamma_1=1{,}2\sigma^2-0{,}35\sigma^2=0{,}85\sigma^2 && [\text{conta}]
\end{aligned}
$$

## 5. $\gamma_2$, a recursão e a FAC

### $\gamma_2$: multiplicar por $y_{t-2}$

$$
\begin{aligned}
\text{(1)}\quad & E(y_ty_{t-2})=0{,}8E(y_{t-1}y_{t-2})+E(\varepsilon_ty_{t-2})-0{,}3E(\varepsilon_{t-1}y_{t-2})-0{,}1E(\varepsilon_{t-2}y_{t-2}) && [\times y_{t-2};\ \text{L}]\\
\text{(2)}\quad & E(y_{t-1}y_{t-2})=\gamma_1 && [\text{E: distância 1}]\\
\text{(3)}\quad & E(\varepsilon_ty_{t-2})=0,\quad E(\varepsilon_{t-1}y_{t-2})=0 && [\text{C: choques mais novos}]\\
\text{(4)}\quad & E(\varepsilon_{t-2}y_{t-2})=\sigma^2 && [\text{mesma data: aux 0}]\\
\text{(5)}\quad & \gamma_2=0{,}8\gamma_1-0{,}1\sigma^2 && [\text{substitui}]\\
\text{(6)}\quad & \gamma_2=0{,}8(0{,}85\sigma^2)-0{,}1\sigma^2=0{,}68\sigma^2-0{,}1\sigma^2=0{,}58\sigma^2 && [\text{conta}]
\end{aligned}
$$

O sinal é **menos**: o coeficiente de $\varepsilon_{t-2}$ no modelo é $-0{,}1$.

### $k\ge3$: multiplicar por $y_{t-k}$

$$
\begin{aligned}
\text{(7)}\quad & E(y_ty_{t-k})=0{,}8E(y_{t-1}y_{t-k})+E(\varepsilon_ty_{t-k})-0{,}3E(\varepsilon_{t-1}y_{t-k})-0{,}1E(\varepsilon_{t-2}y_{t-k}) && [\times y_{t-k};\ \text{L}]\\
\text{(8)}\quad & k\ge3\Rightarrow t,\ t-1,\ t-2 \text{ são todos mais novos que } t-k && [\text{teste dos índices}]\\
\text{(9)}\quad & \text{os três termos de choque dão } 0 && [\text{C}]\\
\text{(10)}\quad & \gamma_k=0{,}8\gamma_{k-1},\quad k\ge3 && [\text{E}]\\
\text{(11)}\quad & \gamma_3=0{,}8(0{,}58\sigma^2)=0{,}464\sigma^2 && [k=3]
\end{aligned}
$$

### A FAC

$$
\begin{aligned}
\text{(12)}\quad & \rho_1=\tfrac{\gamma_1}{\gamma_0}=\tfrac{0{,}85\sigma^2}{1{,}5\sigma^2}=0{,}5667 && [\sigma^2 \text{ cancela}]\\
\text{(13)}\quad & \rho_2=\tfrac{0{,}58}{1{,}5}=0{,}3867;\qquad \rho_3=\tfrac{0{,}464}{1{,}5}=0{,}3093 && [\text{idem}]\\
\text{(14)}\quad & \rho_k=0{,}8\rho_{k-1},\quad k\ge3 && [\text{divide (10) por } \gamma_0]
\end{aligned}
$$

### Conferência

- $\gamma_0\gt0$ e $\lvert\rho_k\rvert\le1$ em todas as defasagens. Confere.
- $\rho_3/\rho_2=0{,}8$: a partir de 3, a razão é o coeficiente do AR. Confere.
- **Pela soma dos pesos.** Os auxiliares são os pesos $\psi_j$: $\psi_0=1$, $\psi_1=0{,}5$, $\psi_2=0{,}3$ e, daí em diante, $\psi_j=0{,}8\psi_{j-1}$. A variância é $\gamma_0=\sigma^2\sum\psi_j^2$:

$$
\gamma_0=\sigma^2\Big(1+0{,}25+\frac{0{,}09}{1-0{,}64}\Big)=\sigma^2(1+0{,}25+0{,}25)=1{,}5\sigma^2
$$

O mesmo valor por outro caminho. Se as duas contas batem, os auxiliares e o sistema estão certos.

## 6. O ARMA(1,2) com letras

Para $y_t=\phi y_{t-1}+\varepsilon_t+m_1\varepsilon_{t-1}+m_2\varepsilon_{t-2}$, onde $m_1$ e $m_2$ são os coeficientes **como aparecem no enunciado, com o sinal**. Na P1, $m_1=-0{,}3$ e $m_2=-0{,}1$.

| Passo | Fórmula | Na P1 |
|---|---|---|
| aux 0 | $\sigma^2$ | $\sigma^2$ |
| aux 1 | $A_1=(\phi+m_1)\sigma^2$ | $(0{,}8-0{,}3)\sigma^2=0{,}5\sigma^2$ |
| aux 2 | $A_2=\phi A_1+m_2\sigma^2$ | $0{,}4\sigma^2-0{,}1\sigma^2=0{,}3\sigma^2$ |
| eq. de $\gamma_0$ | $\gamma_0=\phi\gamma_1+\sigma^2+m_1A_1+m_2A_2$ | $0{,}8\gamma_1+0{,}82\sigma^2$ |
| eq. de $\gamma_1$ | $\gamma_1=\phi\gamma_0+m_1\sigma^2+m_2A_1$ | $0{,}8\gamma_0-0{,}35\sigma^2$ |
| $\gamma_2$ | $\gamma_2=\phi\gamma_1+m_2\sigma^2$ | $0{,}68\sigma^2-0{,}1\sigma^2=0{,}58\sigma^2$ |
| $k\ge3$ | $\gamma_k=\phi\gamma_{k-1}$ | $0{,}8\gamma_{k-1}$ |

**Como ler o padrão**, para não decorar:
- na equação de $\gamma_k$, o choque $\varepsilon_{t-i}$ entra com o auxiliar de distância $i-k$;
- se $i-k$ é negativo, o termo some;
- por isso $\gamma_0$ usa os três auxiliares, $\gamma_1$ usa dois, $\gamma_2$ usa um e $\gamma_3$ não usa nenhum.

Casos menores saem da mesma tabela: com $m_2=0$ é um ARMA(1,1); com $\phi=0$ é um MA(2).

## 7. A variância e a autocovariância do AR(1) (Q3 a)

O processo: $x_t=0{,}5x_{t-1}+\varepsilon_t$, com $\varepsilon_t\sim RB(0,1)$.

### A média

$$
\begin{aligned}
\text{(1)}\quad & E(x_t)=0{,}5E(x_{t-1})+E(\varepsilon_t) && [\text{L}]\\
\text{(2)}\quad & \mu_x=0{,}5\mu_x+0 && [\text{E: média constante; RB}]\\
\text{(3)}\quad & 0{,}5\mu_x=0\Rightarrow\mu_x=0 && [\text{isola}]
\end{aligned}
$$

### A variância

$$
\begin{aligned}
\text{(4)}\quad & \gamma_x(0)=E(x_t^2)=E\big((0{,}5x_{t-1}+\varepsilon_t)^2\big) && [\mu_x=0;\ \text{substitui } x_t]\\
\text{(5)}\quad & (0{,}5x_{t-1}+\varepsilon_t)^2=0{,}25x_{t-1}^2+2(0{,}5)x_{t-1}\varepsilon_t+\varepsilon_t^2 && [(a+b)^2=a^2+2ab+b^2]\\
\text{(6)}\quad & \gamma_x(0)=0{,}25E(x_{t-1}^2)+E(x_{t-1}\varepsilon_t)+E(\varepsilon_t^2) && [\text{L}]\\
\text{(7)}\quad & E(x_{t-1}^2)=\gamma_x(0) && [\text{E}]\\
\text{(8)}\quad & E(x_{t-1}\varepsilon_t)=0 && [\text{C: choque mais novo}]\\
\text{(9)}\quad & E(\varepsilon_t^2)=1 && [\text{RB}(0,1)]\\
\text{(10)}\quad & \gamma_x(0)=0{,}25\gamma_x(0)+1 && [\text{substitui}]\\
\text{(11)}\quad & 0{,}75\gamma_x(0)=1 && [\text{passa } 0{,}25\gamma_x(0)]\\
\text{(12)}\quad & \gamma_x(0)=\tfrac{1}{0{,}75}=\tfrac43=1{,}3333 && [\text{divide}]
\end{aligned}
$$

O termo do meio, linha (8), **precisa aparecer** e ser zerado com o motivo. É ele que some para a conta dar certo.

### As outras defasagens

$$
\begin{aligned}
\text{(13)}\quad & \gamma_x(k)=E(x_tx_{t-k})=0{,}5E(x_{t-1}x_{t-k})+E(\varepsilon_tx_{t-k}) && [\times x_{t-k};\ \text{L}]\\
\text{(14)}\quad & E(\varepsilon_tx_{t-k})=0,\quad k\ge1 && [\text{C}]\\
\text{(15)}\quad & \gamma_x(k)=0{,}5\gamma_x(k-1) && [\text{E}]\\
\text{(16)}\quad & \gamma_x(k)=0{,}5^k\cdot\tfrac43 && [\text{repete } k \text{ vezes}]
\end{aligned}
$$

A fórmula geral, para conferir: $\gamma_x(0)=\dfrac{\sigma^2}{1-\phi^2}$ e $\gamma_x(k)=\phi^k\gamma_x(0)$.

## 8. A autocovariância de uma soma (Q3 a)

$z_t=x_t+2v_t$, com $v_t\sim RB(0,1)$ não correlacionado com $\varepsilon$ em nenhuma data.

### Algoritmo

1. Confira que a média é zero, para usar $\gamma_z(k)=E(z_tz_{t-k})$.
2. Escreva o produto com as duas datas.
3. Abra os **quatro** produtos (R8), cada um com o seu coeficiente.
4. Tire a esperança termo por termo.
5. Zere os cruzados **citando a hipótese**.
6. Separe $k=0$ de $k\ge1$ e ponha os números.

### Linha por linha

$$
\begin{aligned}
\text{(1)}\quad & E(z_t)=E(x_t)+2E(v_t)=0+2(0)=0 && [\text{L}]\\
\text{(2)}\quad & \gamma_z(k)=E(z_tz_{t-k})=E\big((x_t+2v_t)(x_{t-k}+2v_{t-k})\big) && [\text{definição}]\\
\text{(3)}\quad & (x_t+2v_t)(x_{t-k}+2v_{t-k})=x_tx_{t-k}+2x_tv_{t-k}+2v_tx_{t-k}+4v_tv_{t-k} && [\text{R8}]\\
\text{(4)}\quad & \gamma_z(k)=E(x_tx_{t-k})+2E(x_tv_{t-k})+2E(v_tx_{t-k})+4E(v_tv_{t-k}) && [\text{L}]\\
\text{(5)}\quad & E(x_tx_{t-k})=\gamma_x(k) && [\text{termo 1}]\\
\text{(6)}\quad & E(x_tv_{t-k})=0,\quad E(v_tx_{t-k})=0 && [\varepsilon \text{ e } v \text{ não correlacionados}]\\
\text{(7)}\quad & E(v_tv_{t-k})=\gamma_v(k) && [\text{termo 4}]\\
\text{(8)}\quad & \gamma_z(k)=\gamma_x(k)+4\gamma_v(k) && [\text{junta}]
\end{aligned}
$$

Os cruzados zeram porque $x_t$ é feito só de choques $\varepsilon$, e o enunciado diz que $\varepsilon$ e $v$ não se correlacionam em nenhuma data. A sua folha chegou até a linha (8). O que faltou vem agora. O $\tfrac43$ da linha (10) é o $\gamma_x(0)$ calculado na seção 7, linha (12); a [derivação completa da Q3](q3_derivacao_completa.md) refaz tudo num só lugar.

$$
\begin{aligned}
\text{(9)}\quad & \gamma_v(0)=1;\quad \gamma_v(k)=0,\ k\ge1 && [v \text{ é RB}(0,1)]\\
\text{(10)}\quad & k=0:\ \gamma_z(0)=\tfrac43+4(1)=\tfrac43+\tfrac{12}{3}=\tfrac{16}{3}=5{,}3333 && [\text{mesmo denominador}]\\
\text{(11)}\quad & k\ge1:\ \gamma_z(k)=\gamma_x(k)+4(0)=\tfrac43\,0{,}5^k && [\text{o ruído some}]\\
\text{(12)}\quad & \gamma_z(1)=\tfrac43\cdot\tfrac12=\tfrac23=0{,}6667 && [k=1]\\
\text{(13)}\quad & \gamma_z(2)=\tfrac43\cdot\tfrac14=\tfrac13=0{,}3333;\quad \gamma_z(3)=\tfrac43\cdot\tfrac18=\tfrac16=0{,}1667 && [k=2,\ 3]\\
\text{(14)}\quad & \rho_z(1)=\frac{2/3}{16/3}=\frac{2}{16}=0{,}125 && [\text{os terços cancelam}]\\
\text{(15)}\quad & \rho_z(k)=0{,}125\cdot0{,}5^{k-1},\ k\ge1 && [\text{divide (11) por } \gamma_z(0)]
\end{aligned}
$$

### Conferência

- O coeficiente do ruído entra **ao quadrado**: $2^2=4$. Com $-2$, continua $+4$.
- O 4 multiplica a **variância** de $v$. Se $v\sim RB(0;\,0{,}5)$, o termo é $4\times0{,}5=2$.
- $\gamma_z(0)\gt\gamma_x(0)$, e $\gamma_z(k)=\gamma_x(k)$ para $k\ge1$: o ruído só aumenta a variância.
- $\rho_z(1)\lt\rho_x(1)=0{,}5$. Confere.

## 9. A equação do SARIMA (Q1 d)

O modelo: SARIMA$(1,1,1)(1,0,0)_{12}$, com o sinal dos slides no MA.

### Algoritmo

1. Leia as seis letras e escreva um fator por letra não nula.
2. AR e diferenças à esquerda, multiplicando $y_t$; MA à direita, multiplicando $\varepsilon_t$.
3. Multiplique os fatores da esquerda, **dois de cada vez**.
4. Aplique o polinômio: cada $L^k$ vira uma defasagem $k$.
5. Isole $y_t$: o que passa para a direita troca de sinal.

### Linha por linha

$$
\begin{aligned}
\text{(1)}\quad & p=1:\ (1-\phi L);\quad d=1:\ (1-L) && [\text{um fator por letra}]\\
& P=1:\ (1-\Phi L^{12});\quad q=1:\ (1+\theta L) && \\
\text{(2)}\quad & (1-\phi L)(1-\Phi L^{12})(1-L)\,y_t=(1+\theta L)\,\varepsilon_t && [\text{modelo}]\\
\text{(3)}\quad & (1-\phi L)(1-L)=1-L-\phi L+\phi L^2 && [\text{R8}]\\
\text{(4)}\quad & \phantom{(1-\phi L)(1-L)}=1-(1+\phi)L+\phi L^2 && [\text{junta os termos em } L]\\
\text{(5)}\quad & \big(1-(1+\phi)L+\phi L^2\big)(1-\Phi L^{12}) && [\text{falta o fator sazonal}]\\
\text{(6)}\quad & =1-(1+\phi)L+\phi L^2-\Phi L^{12}+\Phi(1+\phi)L^{13}-\phi\Phi L^{14} && [\text{vezes } 1 \text{ e vezes } -\Phi L^{12}]\\
\text{(7)}\quad & y_t-(1+\phi)y_{t-1}+\phi y_{t-2}-\Phi y_{t-12} && [L^ky_t=y_{t-k}]\\
& \quad+\Phi(1+\phi)y_{t-13}-\phi\Phi y_{t-14}=\varepsilon_t+\theta\varepsilon_{t-1} && \\
\text{(8)}\quad & y_t=(1+\phi)y_{t-1}-\phi y_{t-2}+\Phi y_{t-12} && [\text{isola: troca os sinais}]\\
& \quad-\Phi(1+\phi)y_{t-13}+\phi\Phi y_{t-14}+\varepsilon_t+\theta\varepsilon_{t-1} &&
\end{aligned}
$$

**A linha (6), aberta:** os três termos $1$, $-(1+\phi)L$ e $\phi L^2$ vezes $-\Phi L^{12}$ dão $-\Phi L^{12}$, $+\Phi(1+\phi)L^{13}$ e $-\phi\Phi L^{14}$. Os expoentes **somam**: $L\cdot L^{12}=L^{13}$.

### Conferência

- Com $\phi=0{,}5$ e $\Phi=0{,}4$, os coeficientes de $y_{t-1}$, $y_{t-2}$, $y_{t-12}$, $y_{t-13}$ e $y_{t-14}$ na linha (8) são 1,5; $-0{,}5$; 0,4; $-0{,}6$ e 0,2.
- **A soma deles é 1**: $1{,}5-0{,}5+0{,}4-0{,}6+0{,}2=1$. Isso vale sempre que $d=1$, porque o polinômio da esquerda tem a raiz $z=1$. Se a soma não der 1, há erro na multiplicação.
- A maior defasagem de $y$ é $p+d+sP=1+1+12=14$. A maior do choque é $q+sQ=1$.

> [!TIP]
> **O atalho que evita a multiplicação tripla**
> Chame $w_t=(1-L)y_t=y_t-y_{t-1}$. O modelo vira $(1-\phi L)(1-\Phi L^{12})w_t=(1+\theta L)\varepsilon_t$, ou $w_t=\phi w_{t-1}+\Phi w_{t-12}-\phi\Phi w_{t-13}+\varepsilon_t+\theta\varepsilon_{t-1}$. Escrever essa forma e dizer "com $w_t=\Delta y_t$" já é a equação do modelo.

## 10. A cadeia do Dickey-Fuller como algoritmo (Q4 b)

Não tem conta, mas tem ordem. Siga a tabela de cima para baixo e pare na primeira linha que mandar parar.

| Passo | Compare | Se sim | Se não |
|---|---|---|---|
| 1 | $\tau_3$ é **menor** que o crítico? | rejeita: estacionária em torno de tendência. **Pare.** | vá ao 2 |
| 2 | $\phi_3$ é **maior** que o crítico? | a tendência fica: teste $\gamma$ na normal. **Pare.** | tire a tendência; vá ao 3 |
| 3 | $\tau_2$ é **menor** que o crítico? | rejeita: estacionária em torno da média, $d=0$. **Pare.** | vá ao 4 |
| 4 | $\phi_1$ é **maior** que o crítico? | raiz unitária **com** drift. **Pare.** | tire a constante; vá ao 5 |
| 5 | $\tau_1$ é **menor** que o crítico? | estacionária com média zero | raiz unitária sem drift |

**Comparar negativos sem errar.** Desenhe a reta e marque os dois números. O que está **à esquerda** é o menor.

| Estatística | Crítico | Posição | Decisão |
|---|---|---|---|
| $-2{,}10$ | $-3{,}45$ | à direita do crítico | não rejeita |
| $-1{,}20$ | $-2{,}89$ | à direita do crítico | não rejeita |
| $-2{,}93$ | $-2{,}88$ | à esquerda do crítico | rejeita |

**Com os números da P1:** passo 1, não; passo 2, não ($2{,}40\lt6{,}49$); passo 3, não; passo 4, sim ($5{,}80\gt4{,}71$). Resultado: raiz unitária com drift, sem tendência. O modelo final **tem a constante**: $\Delta y_t=a_0+\sum\beta_i\Delta y_{t-i}+\varepsilon_t$.

## 11. A lista de conferências

Um minuto por questão, antes de entregar.

| Conta | Conferência | O que ela pega |
|---|---|---|
| raízes | soma $=-b/a$ e produto $=c/a$ | erro de sinal no Bhaskara |
| raízes | módulo, e não o valor, contra 1 | raiz negativa lida como "menor que 1" |
| auxiliares | feitos na ordem 0, 1, 2, cada um usando o anterior | termo zerado indevidamente |
| qualquer "= 0" | o índice do choque é **maior** que o do $y$? | o erro da P1 |
| $\gamma_0$ | positivo, e igual a $\sigma^2\sum\psi_j^2$ | erro no sistema |
| $\gamma_k$ | $\sigma^2$ em todas as linhas | $\sigma^2$ trocado por 1 |
| $\rho_k$ | entre $-1$ e 1; razão $\phi$ depois de $q$ | divisão pelo $\gamma_0$ errado |
| soma de processos | quatro termos; coeficiente ao quadrado; termina em número | parar na fórmula |
| SARIMA | soma dos coeficientes de $y$ igual a 1 quando $d=1$ | erro na multiplicação |
| Dickey-Fuller | a equação final repete o que a cadeia manteve | constante esquecida |

**Para treinar com outros números:** a [prova gêmea](substitutiva.md) tem as mesmas contas com $\phi=0{,}5$, $m_1=+0{,}3$, $m_2=-0{,}1$ na G2 e $\phi=-0{,}5$, $\sigma^2=3$, coeficiente $-2$ na G3. Faça seguindo os algoritmos daqui e confira no [gabarito](substitutiva_gabarito.md).

<!-- conferência numérica
| chave_R | nota |
|---|---|
| pv_p1_q2_raiz_ar | 1,25 |
| pv_p1_q2_raiz_ma_neg | -5 |
| pv_p1_q2_raiz_ma_pos | 2 |
| pv_p1_q2_delta | 0,49 |
| pv_p1_q2_aux1 | 0,5 |
| pv_p1_q2_aux2 | 0,3 |
| pv_p1_q2_c0 | 0,82 |
| pv_p1_q2_c1 | -0,35 |
| pv_p1_q2_g0 | 1,5 |
| pv_p1_q2_g1 | 0,85 |
| pv_p1_q2_g2 | 0,58 |
| pv_p1_q2_g3 | 0,464 |
| pv_p1_q2_rho1 | 0,5667 |
| pv_p1_q2_rho2 | 0,3867 |
| pv_p1_q2_rho3 | 0,3093 |
| pv_p1_q3_gx0 | 1,3333 |
| pv_p1_q3_gz0 | 5,3333 |
| pv_p1_q3_gz1 | 0,6667 |
| pv_p1_q3_gz2 | 0,3333 |
| pv_p1_q3_gz3 | 0,1667 |
| pv_p1_q3_rho1 | 0,125 |
| pv_p1_q1_c1 | 1,5 |
| pv_p1_q1_c2 | -0,5 |
| pv_p1_q1_c12 | 0,4 |
| pv_p1_q1_c13 | -0,6 |
| pv_p1_q1_c14 | 0,2 |
-->
