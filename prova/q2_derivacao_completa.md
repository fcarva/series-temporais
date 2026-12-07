---
title: "Questão 2 da P1 — a derivação completa, linha por linha"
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
  - Questão 2 da P1 — derivação completa
---

# Questão 2 da P1: a derivação completa

Esta é a Q2 inteira, sem nenhum pulo, no mesmo formato da [derivação da Q3](q3_derivacao_completa.md): cada linha faz **uma** operação, com o motivo entre colchetes. O objetivo é que não reste nenhum "por que esse termo não zera?", que foi exatamente o que custou 0,5 na prova.

**O enunciado, em resumo.** $y_t=0{,}8y_{t-1}+\varepsilon_t-0{,}3\varepsilon_{t-1}-0{,}1\varepsilon_{t-2}$, com $\varepsilon_t\sim RB(0,\sigma^2)$. Pede-se: a) os polinômios AR e MA, as raízes, a estacionariedade e a invertibilidade; b) as autocovariâncias $\gamma_1$, $\gamma_2$ e $\gamma_3$.

**A nota: 2,5 de 3,0.** O item a) veio completo. No item b), o método estava certo e dois termos foram zerados sem poder.

## O mapa da conta

| Etapa | O que se calcula | Resultado | Na folha |
|---|---|---|---|
| 1 | o que o enunciado dá, escrito como regras | tabela de hipóteses | — |
| 2 | os polinômios $\phi(z)$ e $\theta(z)$ | $1-0{,}8z$ e $1-0{,}3z-0{,}1z^2$ | certo |
| 3 | a raiz do AR | $1{,}25$: estacionário | certo |
| 4 | as raízes do MA | $-5$ e $2$: invertível | certo |
| 5 | os três momentos auxiliares | $\sigma^2$; $0{,}5\sigma^2$; $0{,}3\sigma^2$ | **o terceiro saiu $-0{,}1\sigma^2$** |
| 6 | a equação de $\gamma_0$ | $0{,}8\gamma_1+0{,}82\sigma^2$ | saiu $0{,}86$, herdado da etapa 5 |
| 7 | a equação de $\gamma_1$ | $0{,}8\gamma_0-0{,}35\sigma^2$ | **saiu $-0{,}3$: um termo zerado** |
| 8 | o sistema | $\gamma_0=1{,}5\sigma^2$; $\gamma_1=0{,}85\sigma^2$ | 1,722 e 1,078 |
| 9 | $\gamma_2$, $\gamma_3$ e a recursão | $0{,}58\sigma^2$; $0{,}464\sigma^2$ | método certo, números herdados |
| 10 | a conferência por outro caminho | $\gamma_0=\sigma^2\sum\psi_j^2$ | não foi feita |

Os dois erros estão nas etapas 5 e 7, e são **o mesmo erro**: escrever "= 0" para um choque que é mais velho que o $y$.

## Etapa 1: o que o enunciado dá

| Rótulo | De onde vem | Em símbolos |
|---|---|---|
| [RB] | $\varepsilon_t\sim RB(0,\sigma^2)$ | $E(\varepsilon_t)=0$; $E(\varepsilon_t^2)=\sigma^2$; $E(\varepsilon_t\varepsilon_s)=0$ se $t\ne s$ |
| [E] | o processo é estacionário (etapa 3) | $E(y_ty_{t-k})=\gamma_k$ em qualquer data; $\gamma_{-k}=\gamma_k$ |
| [C] | $y_t$ só depende de choques de hoje para trás | $E(y_{t-k}\varepsilon_t)=0$ para $k\ge1$ |
| [L] | linearidade | $E(aX+bY)=aE(X)+bE(Y)$ |

A média é zero: tirando a esperança dos dois lados, $\mu=0{,}8\mu+0$, logo $\mu=0$. Por isso $\gamma_k=E(y_ty_{t-k})$, sem subtrair nada.

O [C] é a regra que decide tudo no item b). Ela sai de substituir o modelo nele mesmo:

$$
\begin{aligned}
\text{(1)}\quad & y_t=0{,}8y_{t-1}+\varepsilon_t-0{,}3\varepsilon_{t-1}-0{,}1\varepsilon_{t-2} && [\text{modelo}]\\
\text{(2)}\quad & y_{t-1}=0{,}8y_{t-2}+\varepsilon_{t-1}-0{,}3\varepsilon_{t-2}-0{,}1\varepsilon_{t-3} && [\text{o modelo em } t-1]\\
\text{(3)}\quad & y_t=0{,}8\,(0{,}8y_{t-2}+\varepsilon_{t-1}-0{,}3\varepsilon_{t-2}-0{,}1\varepsilon_{t-3})+\varepsilon_t-0{,}3\varepsilon_{t-1}-0{,}1\varepsilon_{t-2} && [(2)\text{ em }(1)]\\
\text{(4)}\quad & y_t=\varepsilon_t+(0{,}8-0{,}3)\varepsilon_{t-1}+(-0{,}24-0{,}1)\varepsilon_{t-2}+\dots+0{,}64y_{t-2} && [\text{distribui e agrupa}]
\end{aligned}
$$

Na linha (4), o coeficiente de $\varepsilon_{t-2}$ ainda não é o definitivo: o $y_{t-2}$ que sobrou também contém $\varepsilon_{t-2}$, com peso 1, e o total é $0{,}64-0{,}34=0{,}3$. Repetindo a substituição, o $y$ que sobra à direita fica multiplicado por $0{,}8^n$, que vai a zero. O que resta é uma soma de choques **de hoje para trás**:

$$
y_t=\psi_0\varepsilon_t+\psi_1\varepsilon_{t-1}+\psi_2\varepsilon_{t-2}+\psi_3\varepsilon_{t-3}+\dots
$$

Duas leituras dessa soma, que são as duas metades da regra:
- **$y_{t-1}$ não contém $\varepsilon_t$.** O choque de hoje ainda não tinha acontecido ontem. Por isso $E(y_{t-1}\varepsilon_t)=0$.
- **$y_{t-1}$ contém $\varepsilon_{t-1}$, $\varepsilon_{t-2}$, $\varepsilon_{t-3}$…** Por isso $E(y_{t-1}\varepsilon_{t-2})$ **não é zero**.

> [!CAUTION]
> **O teste dos índices, antes de escrever qualquer "= 0"**
> Em $E(y_a\,\varepsilon_b)$, compare os dois índices:
> - $b\gt a$, choque **mais novo** que o $y$: zero;
> - $b=a$, mesma data: $\sigma^2$;
> - $b\lt a$, choque **mais velho**: não zera. Vale o auxiliar da distância $a-b$.

## Etapa 2: os polinômios

$$
\begin{aligned}
\text{(5)}\quad & y_t-0{,}8y_{t-1}=\varepsilon_t-0{,}3\varepsilon_{t-1}-0{,}1\varepsilon_{t-2} && [\text{tudo o que é } y \text{ à esquerda}]\\
\text{(6)}\quad & y_t-0{,}8Ly_t=\varepsilon_t-0{,}3L\varepsilon_t-0{,}1L^2\varepsilon_t && [y_{t-1}=Ly_t;\ \varepsilon_{t-2}=L^2\varepsilon_t]\\
\text{(7)}\quad & (1-0{,}8L)\,y_t=(1-0{,}3L-0{,}1L^2)\,\varepsilon_t && [\text{evidência}]\\
\text{(8)}\quad & \phi(z)=1-0{,}8z,\qquad\theta(z)=1-0{,}3z-0{,}1z^2 && [L\to z]
\end{aligned}
$$

É um ARMA(1,2): um coeficiente no AR, dois no MA. A variável do polinômio é um **número** $z$, e não a série.

## Etapa 3: a raiz do AR

$$
\begin{aligned}
\text{(9)}\quad & 1-0{,}8z=0 && [\phi(z)=0]\\
\text{(10)}\quad & 0{,}8z=1 && [\text{soma } 0{,}8z \text{ dos dois lados}]\\
\text{(11)}\quad & z=\frac{1}{0{,}8}=1{,}25 && [\text{divide por } 0{,}8]\\
\text{(12)}\quad & \lvert1{,}25\rvert\gt1\Rightarrow\text{raiz fora do círculo unitário}\Rightarrow\text{estacionário} && [\text{critério}]
\end{aligned}
$$

## Etapa 4: as raízes do MA

$$
\begin{aligned}
\text{(13)}\quad & 1-0{,}3z-0{,}1z^2=0 && [\theta(z)=0]\\
\text{(14)}\quad & -0{,}1z^2-0{,}3z+1=0 && [\text{ordem: } z^2,\ z,\ \text{constante}]\\
\text{(15)}\quad & a=-0{,}1;\quad b=-0{,}3;\quad c=1 && [\text{lê os três coeficientes}]\\
\text{(16)}\quad & \Delta=b^2-4ac=(-0{,}3)^2-4(-0{,}1)(1) && [\text{discriminante}]\\
\text{(17)}\quad & \Delta=0{,}09+0{,}4=0{,}49 && [\text{menos com menos dá mais}]\\
\text{(18)}\quad & \sqrt\Delta=0{,}7 && [0{,}7^2=0{,}49]\\
\text{(19)}\quad & z=\frac{-b\pm\sqrt\Delta}{2a}=\frac{0{,}3\pm0{,}7}{-0{,}2} && [-b=+0{,}3;\ 2a=-0{,}2]\\
\text{(20)}\quad & z_1=\frac{0{,}3+0{,}7}{-0{,}2}=\frac{1}{-0{,}2}=-5 && [\text{sinal de mais}]\\
\text{(21)}\quad & z_2=\frac{0{,}3-0{,}7}{-0{,}2}=\frac{-0{,}4}{-0{,}2}=2 && [\text{sinal de menos}]\\
\text{(22)}\quad & \lvert-5\rvert=5\gt1,\quad\lvert2\rvert=2\gt1\Rightarrow\text{invertível} && [\text{critério}]
\end{aligned}
$$

**Conferência em dez segundos.** Soma das raízes: $-5+2=-3$, e $-b/a=0{,}3/(-0{,}1)=-3$. Produto: $(-5)(2)=-10$, e $c/a=1/(-0{,}1)=-10$. Confere.

**A frase que fecha o item a):** "As raízes de $\phi(z)$ e de $\theta(z)$ estão todas fora do círculo unitário: o processo é estacionário e invertível."

## Etapa 5: os três momentos auxiliares

São as esperanças de $y_t$ vezes cada choque que aparece no modelo. Fazem-se **nesta ordem**, porque cada um usa o anterior.

### Auxiliar 0: $E(y_t\varepsilon_t)$

$$
\begin{aligned}
\text{(23)}\quad & y_t\varepsilon_t=0{,}8y_{t-1}\varepsilon_t+\varepsilon_t\varepsilon_t-0{,}3\varepsilon_{t-1}\varepsilon_t-0{,}1\varepsilon_{t-2}\varepsilon_t && [(1)\times\varepsilon_t]\\
\text{(24)}\quad & E(y_t\varepsilon_t)=0{,}8E(y_{t-1}\varepsilon_t)+E(\varepsilon_t^2)-0{,}3E(\varepsilon_{t-1}\varepsilon_t)-0{,}1E(\varepsilon_{t-2}\varepsilon_t) && [\text{L}]\\
\text{(25)}\quad & E(y_{t-1}\varepsilon_t)=0 && [\text{C: } t\gt t-1,\ \text{choque mais novo}]\\
\text{(26)}\quad & E(\varepsilon_t^2)=\sigma^2 && [\text{RB}]\\
\text{(27)}\quad & E(\varepsilon_{t-1}\varepsilon_t)=0,\quad E(\varepsilon_{t-2}\varepsilon_t)=0 && [\text{RB: datas diferentes}]\\
\text{(28)}\quad & E(y_t\varepsilon_t)=0{,}8(0)+\sigma^2-0{,}3(0)-0{,}1(0)=\sigma^2 && [\text{substitui}]
\end{aligned}
$$

### Auxiliar 1: $E(y_t\varepsilon_{t-1})$

$$
\begin{aligned}
\text{(29)}\quad & E(y_t\varepsilon_{t-1})=0{,}8E(y_{t-1}\varepsilon_{t-1})+E(\varepsilon_t\varepsilon_{t-1}) && [(1)\times\varepsilon_{t-1};\ \text{L}]\\
& \phantom{E(y_t\varepsilon_{t-1})=}-0{,}3E(\varepsilon_{t-1}^2)-0{,}1E(\varepsilon_{t-2}\varepsilon_{t-1}) && \\
\text{(30)}\quad & E(y_{t-1}\varepsilon_{t-1}):\ \text{mesma data} && [\text{teste dos índices}]\\
\text{(31)}\quad & E(y_{t-1}\varepsilon_{t-1})=E(y_t\varepsilon_t)=\sigma^2 && [\text{E: é a linha (28), uma data atrás}]\\
\text{(32)}\quad & E(\varepsilon_t\varepsilon_{t-1})=0,\quad E(\varepsilon_{t-2}\varepsilon_{t-1})=0 && [\text{RB}]\\
\text{(33)}\quad & E(\varepsilon_{t-1}^2)=\sigma^2 && [\text{RB}]\\
\text{(34)}\quad & E(y_t\varepsilon_{t-1})=0{,}8\sigma^2+0-0{,}3\sigma^2-0 && [\text{substitui}]\\
\text{(35)}\quad & E(y_t\varepsilon_{t-1})=0{,}5\sigma^2 && [0{,}8-0{,}3=0{,}5]
\end{aligned}
$$

Em palavras: o choque de ontem chega a $y_t$ por **dois caminhos**. Um passa por dentro de $y_{t-1}$ e vale $0{,}8\sigma^2$; o outro é direto, pelo termo $-0{,}3\varepsilon_{t-1}$.

### Auxiliar 2: $E(y_t\varepsilon_{t-2})$

$$
\begin{aligned}
\text{(36)}\quad & E(y_t\varepsilon_{t-2})=0{,}8E(y_{t-1}\varepsilon_{t-2})+E(\varepsilon_t\varepsilon_{t-2}) && [(1)\times\varepsilon_{t-2};\ \text{L}]\\
& \phantom{E(y_t\varepsilon_{t-2})=}-0{,}3E(\varepsilon_{t-1}\varepsilon_{t-2})-0{,}1E(\varepsilon_{t-2}^2) && \\
\text{(37)}\quad & E(y_{t-1}\varepsilon_{t-2}):\ t-2\lt t-1,\ \text{choque mais velho, distância } 1 && [\text{índices}]\\
\text{(38)}\quad & E(y_{t-1}\varepsilon_{t-2})=E(y_t\varepsilon_{t-1})=0{,}5\sigma^2 && [\text{E: é a linha (35), uma data atrás}]\\
\text{(39)}\quad & E(\varepsilon_t\varepsilon_{t-2})=0,\quad E(\varepsilon_{t-1}\varepsilon_{t-2})=0 && [\text{RB}]\\
\text{(40)}\quad & E(\varepsilon_{t-2}^2)=\sigma^2 && [\text{RB}]\\
\text{(41)}\quad & E(y_t\varepsilon_{t-2})=0{,}8\,(0{,}5\sigma^2)+0-0-0{,}1\sigma^2 && [\text{substitui}]\\
\text{(42)}\quad & E(y_t\varepsilon_{t-2})=0{,}4\sigma^2-0{,}1\sigma^2=0{,}3\sigma^2 && [\text{conta}]
\end{aligned}
$$

> [!WARNING]
> **O primeiro erro da folha: a linha (38)**
> Na prova, o termo $0{,}8E(y_{t-1}\varepsilon_{t-2})$ foi zerado, e o auxiliar saiu $-0{,}1\sigma^2$. É a linha do "?" em vermelho. O choque $\varepsilon_{t-2}$ é **mais velho** que $y_{t-1}$ e está dentro dele. Se a linha (38) parecer estranha, escreva o modelo em $t-1$, que é a linha (2), multiplique por $\varepsilon_{t-2}$ e tire a esperança: sai $0{,}8(\sigma^2)-0{,}3\sigma^2=0{,}5\sigma^2$, a mesma conta do auxiliar 1.

### O quadro para copiar na folha antes de continuar

| Distância entre o $y$ e o choque | Valor | Vale para |
|---|---|---|
| negativa: choque mais novo | $0$ | $E(y_{t-1}\varepsilon_t)$, $E(y_{t-2}\varepsilon_{t-1})$, $E(y_{t-2}\varepsilon_t)$ |
| 0 | $\sigma^2$ | $E(y_t\varepsilon_t)$, $E(y_{t-1}\varepsilon_{t-1})$, $E(y_{t-2}\varepsilon_{t-2})$ |
| 1 | $0{,}5\sigma^2$ | $E(y_t\varepsilon_{t-1})$, $E(y_{t-1}\varepsilon_{t-2})$ |
| 2 | $0{,}3\sigma^2$ | $E(y_t\varepsilon_{t-2})$ |

Os valores $1$; $0{,}5$; $0{,}3$ são os pesos $\psi_0$, $\psi_1$ e $\psi_2$ da soma de choques da etapa 1. Daqui em diante, toda linha só **consulta** este quadro.

## Etapa 6: a equação de $\gamma_0$

Multiplica-se o modelo por $y_t$, porque $\gamma_0=E(y_t^2)$.

$$
\begin{aligned}
\text{(43)}\quad & y_ty_t=0{,}8y_{t-1}y_t+\varepsilon_ty_t-0{,}3\varepsilon_{t-1}y_t-0{,}1\varepsilon_{t-2}y_t && [(1)\times y_t]\\
\text{(44)}\quad & E(y_t^2)=0{,}8E(y_{t-1}y_t)+E(\varepsilon_ty_t)-0{,}3E(\varepsilon_{t-1}y_t)-0{,}1E(\varepsilon_{t-2}y_t) && [\text{L}]\\
\text{(45)}\quad & E(y_t^2)=\gamma_0,\quad E(y_{t-1}y_t)=\gamma_1 && [\text{E}]\\
\text{(46)}\quad & E(\varepsilon_ty_t)=\sigma^2 && [\text{quadro: distância } 0]\\
\text{(47)}\quad & E(\varepsilon_{t-1}y_t)=0{,}5\sigma^2 && [\text{quadro: distância } 1]\\
\text{(48)}\quad & E(\varepsilon_{t-2}y_t)=0{,}3\sigma^2 && [\text{quadro: distância } 2]\\
\text{(49)}\quad & \gamma_0=0{,}8\gamma_1+\sigma^2-0{,}3\,(0{,}5\sigma^2)-0{,}1\,(0{,}3\sigma^2) && [\text{substitui}]\\
\text{(50)}\quad & \gamma_0=0{,}8\gamma_1+\sigma^2-0{,}15\sigma^2-0{,}03\sigma^2 && [\text{produtos}]\\
\text{(51)}\quad & \gamma_0=0{,}8\gamma_1+0{,}82\sigma^2 && [1-0{,}15-0{,}03=0{,}82]
\end{aligned}
$$

Na folha, a linha (48) usou $-0{,}1\sigma^2$, e o último termo virou $+0{,}01\sigma^2$: daí o $0{,}86$.

## Etapa 7: a equação de $\gamma_1$

Multiplica-se o modelo por $y_{t-1}$.

$$
\begin{aligned}
\text{(52)}\quad & y_ty_{t-1}=0{,}8y_{t-1}y_{t-1}+\varepsilon_ty_{t-1}-0{,}3\varepsilon_{t-1}y_{t-1}-0{,}1\varepsilon_{t-2}y_{t-1} && [(1)\times y_{t-1}]\\
\text{(53)}\quad & E(y_ty_{t-1})=0{,}8E(y_{t-1}^2)+E(\varepsilon_ty_{t-1})-0{,}3E(\varepsilon_{t-1}y_{t-1})-0{,}1E(\varepsilon_{t-2}y_{t-1}) && [\text{L}]\\
\text{(54)}\quad & E(y_ty_{t-1})=\gamma_1,\quad E(y_{t-1}^2)=\gamma_0 && [\text{E}]\\
\text{(55)}\quad & E(\varepsilon_ty_{t-1})=0 && [\text{C: choque mais novo}]\\
\text{(56)}\quad & E(\varepsilon_{t-1}y_{t-1})=\sigma^2 && [\text{quadro: distância } 0]\\
\text{(57)}\quad & E(\varepsilon_{t-2}y_{t-1})=0{,}5\sigma^2 && [\text{quadro: distância } 1]\\
\text{(58)}\quad & \gamma_1=0{,}8\gamma_0+0-0{,}3\,(\sigma^2)-0{,}1\,(0{,}5\sigma^2) && [\text{substitui}]\\
\text{(59)}\quad & \gamma_1=0{,}8\gamma_0-0{,}3\sigma^2-0{,}05\sigma^2 && [\text{produto}]\\
\text{(60)}\quad & \gamma_1=0{,}8\gamma_0-0{,}35\sigma^2 && [-0{,}3-0{,}05=-0{,}35]
\end{aligned}
$$

> [!WARNING]
> **O segundo erro da folha: a linha (57)**
> Na prova, o termo $-0{,}1E(\varepsilon_{t-2}y_{t-1})$ foi zerado. É o termo sublinhado em vermelho, com "0,5σ²" escrito embaixo pelo professor. É o mesmo teste dos índices: $t-2\lt t-1$, choque mais velho, distância 1.
>
> **O termo $-0{,}3\sigma^2$ da linha (56) estava certo.** No caderno ele foi marcado como "Erro", com um ensaio de $\gamma_1=0{,}8\gamma_0-0{,}5\sigma^2$. Não é isso: o "0,5σ²" do professor é o **valor do auxiliar** do termo seguinte, e entra multiplicado por $-0{,}1$. A equação certa tem $-0{,}35\sigma^2$.

**As linhas do quadro do professor, na correção em sala**, batem com as (56) a (59):
- $E(\varepsilon_{t-1}y_{t-1})=\sigma^2$;
- $E(\varepsilon_{t-2}y_{t-1})=0{,}8\sigma^2-0{,}3\sigma^2=0{,}5\sigma^2$;
- $\gamma_1=0{,}8\gamma_0-0{,}3\sigma^2-0{,}05\sigma^2$, com o $0{,}05$ vindo de $0{,}1\times0{,}5$.

## Etapa 8: o sistema

Duas equações, duas incógnitas. Resolve-se por substituição.

$$
\begin{aligned}
\text{(61)}\quad & \gamma_0=0{,}8\gamma_1+0{,}82\sigma^2 && [\text{linha (51)}]\\
\text{(62)}\quad & \gamma_1=0{,}8\gamma_0-0{,}35\sigma^2 && [\text{linha (60)}]\\
\text{(63)}\quad & \gamma_0=0{,}8\,(0{,}8\gamma_0-0{,}35\sigma^2)+0{,}82\sigma^2 && [(62)\text{ em }(61)]\\
\text{(64)}\quad & \gamma_0=0{,}64\gamma_0-0{,}28\sigma^2+0{,}82\sigma^2 && [\text{distribui o } 0{,}8]\\
\text{(65)}\quad & \gamma_0=0{,}64\gamma_0+0{,}54\sigma^2 && [-0{,}28+0{,}82=0{,}54]\\
\text{(66)}\quad & \gamma_0-0{,}64\gamma_0=0{,}54\sigma^2 && [\text{passa } 0{,}64\gamma_0]\\
\text{(67)}\quad & 0{,}36\gamma_0=0{,}54\sigma^2 && [1-0{,}64=0{,}36]\\
\text{(68)}\quad & \gamma_0=\frac{0{,}54}{0{,}36}\sigma^2=\frac{54}{36}\sigma^2=\frac32\sigma^2=1{,}5\sigma^2 && [\text{divide; simplifica por } 18]\\
\text{(69)}\quad & \gamma_1=0{,}8\,(1{,}5\sigma^2)-0{,}35\sigma^2 && [\text{volta em (62)}]\\
\text{(70)}\quad & \gamma_1=1{,}2\sigma^2-0{,}35\sigma^2=0{,}85\sigma^2 && [\text{conta}]
\end{aligned}
$$

O $\sigma^2$ fica em **todas** as linhas. O enunciado não dá um valor para ele: trocar por 1 no meio da conta foi o terceiro desconto da folha.

## Etapa 9: $\gamma_2$, $\gamma_3$ e a recursão

### $\gamma_2$: multiplicar por $y_{t-2}$

$$
\begin{aligned}
\text{(71)}\quad & E(y_ty_{t-2})=0{,}8E(y_{t-1}y_{t-2})+E(\varepsilon_ty_{t-2}) && [(1)\times y_{t-2};\ \text{L}]\\
& \phantom{E(y_ty_{t-2})=}-0{,}3E(\varepsilon_{t-1}y_{t-2})-0{,}1E(\varepsilon_{t-2}y_{t-2}) && \\
\text{(72)}\quad & E(y_{t-1}y_{t-2})=\gamma_1 && [\text{E: distância } 1]\\
\text{(73)}\quad & E(\varepsilon_ty_{t-2})=0,\quad E(\varepsilon_{t-1}y_{t-2})=0 && [\text{C: choques mais novos}]\\
\text{(74)}\quad & E(\varepsilon_{t-2}y_{t-2})=\sigma^2 && [\text{quadro: distância } 0]\\
\text{(75)}\quad & \gamma_2=0{,}8\gamma_1-0{,}1\sigma^2 && [\text{substitui}]\\
\text{(76)}\quad & \gamma_2=0{,}8\,(0{,}85\sigma^2)-0{,}1\sigma^2=0{,}68\sigma^2-0{,}1\sigma^2=0{,}58\sigma^2 && [\text{conta}]
\end{aligned}
$$

O sinal é **menos**, porque o coeficiente de $\varepsilon_{t-2}$ no modelo é $-0{,}1$. Nas anotações da correção em sala, essa linha aparece com "mais": confira o sinal pelo modelo.

### $\gamma_3$ e daí em diante: multiplicar por $y_{t-k}$, $k\ge3$

$$
\begin{aligned}
\text{(77)}\quad & E(y_ty_{t-k})=0{,}8E(y_{t-1}y_{t-k})+E(\varepsilon_ty_{t-k}) && [(1)\times y_{t-k};\ \text{L}]\\
& \phantom{E(y_ty_{t-k})=}-0{,}3E(\varepsilon_{t-1}y_{t-k})-0{,}1E(\varepsilon_{t-2}y_{t-k}) && \\
\text{(78)}\quad & k\ge3\Rightarrow t,\ t-1 \text{ e } t-2 \text{ são todos maiores que } t-k && [\text{teste dos índices}]\\
\text{(79)}\quad & \text{os três termos de choque são } 0 && [\text{C}]\\
\text{(80)}\quad & \gamma_k=0{,}8\gamma_{k-1},\quad k\ge3 && [\text{E}]\\
\text{(81)}\quad & \gamma_3=0{,}8\,(0{,}58\sigma^2)=0{,}464\sigma^2 && [k=3]\\
\text{(82)}\quad & \gamma_4=0{,}8\,(0{,}464\sigma^2)=0{,}3712\sigma^2 && [k=4]
\end{aligned}
$$

**Por que três regimes.** O MA tem ordem 2: os choques do modelo alcançam o passado até duas datas atrás. Então $\gamma_0$, $\gamma_1$ e $\gamma_2$ têm, cada um, a sua equação, e a partir de $k=3$ só o AR age.

| Equação | Auxiliares que entram | Constante |
|---|---|---|
| $\gamma_0$ | distâncias 0, 1 e 2 | $+0{,}82\sigma^2$ |
| $\gamma_1$ | distâncias 0 e 1 | $-0{,}35\sigma^2$ |
| $\gamma_2$ | distância 0 | $-0{,}1\sigma^2$ |
| $\gamma_k$, $k\ge3$ | nenhum | $0$ |

### A autocorrelação

$$
\begin{aligned}
\text{(83)}\quad & \rho_1=\frac{\gamma_1}{\gamma_0}=\frac{0{,}85\sigma^2}{1{,}5\sigma^2}=0{,}5667 && [\sigma^2 \text{ cancela}]\\
\text{(84)}\quad & \rho_2=\frac{0{,}58}{1{,}5}=0{,}3867;\qquad\rho_3=\frac{0{,}464}{1{,}5}=0{,}3093 && [\text{idem}]\\
\text{(85)}\quad & \rho_k=0{,}8\rho_{k-1},\quad k\ge3 && [(80)\text{ dividida por } \gamma_0]
\end{aligned}
$$

**A leitura.** A FAC tem dois valores "livres", $\rho_1$ e $\rho_2$, moldados pelo MA(2), e depois decai geometricamente à taxa $0{,}8$ do AR. É a assinatura de um ARMA($1,q$): $q$ valores iniciais e depois o decaimento do AR.

## Etapa 10: a conferência por outro caminho

Os pesos $\psi_j$ da soma de choques saem da mesma recursão dos auxiliares: $\psi_0=1$; $\psi_1=0{,}5$; $\psi_2=0{,}3$; e $\psi_j=0{,}8\psi_{j-1}$ para $j\ge3$, o que dá $\psi_3=0{,}24$. Como os choques não se correlacionam, a variância da soma é a soma das variâncias:

$$
\begin{aligned}
\text{(86)}\quad & \gamma_0=\sigma^2\sum_{j=0}^{\infty}\psi_j^2=\sigma^2\Big(1+0{,}5^2+0{,}3^2+(0{,}8\cdot0{,}3)^2+(0{,}8^2\cdot0{,}3)^2+\dots\Big) && [\text{processo linear}]\\
\text{(87)}\quad & \gamma_0=\sigma^2\Big(1+0{,}25+0{,}09\,(1+0{,}64+0{,}64^2+\dots)\Big) && [0{,}09 \text{ em evidência}]\\
\text{(88)}\quad & \gamma_0=\sigma^2\Big(1+0{,}25+\frac{0{,}09}{1-0{,}64}\Big) && [\text{PG de razão } 0{,}64]\\
\text{(89)}\quad & \gamma_0=\sigma^2\,(1+0{,}25+0{,}25)=1{,}5\sigma^2 && [0{,}09/0{,}36=0{,}25]
\end{aligned}
$$

O mesmo $1{,}5\sigma^2$ da linha (68), por um caminho que não usa o sistema. Com os números da folha, essa conta daria $1+0{,}25+0{,}01/0{,}36$, que não bate com o 1,722: a conferência teria avisado do erro.

## O que a folha tinha, lado a lado

| | $E(y_t\varepsilon_{t-2})$ | eq. de $\gamma_0$ | eq. de $\gamma_1$ | $\gamma_0$ | $\gamma_1$ | $\gamma_2$ |
|---|---|---|---|---|---|---|
| na folha | $-0{,}1\sigma^2$ | $0{,}8\gamma_1+0{,}86\sigma^2$ | $0{,}8\gamma_0-0{,}3\sigma^2$ | 1,722 | 1,078 | 0,762 |
| certo | $0{,}3\sigma^2$ | $0{,}8\gamma_1+0{,}82\sigma^2$ | $0{,}8\gamma_0-0{,}35\sigma^2$ | $1{,}5\sigma^2$ | $0{,}85\sigma^2$ | $0{,}58\sigma^2$ |

Um único tipo de erro, duas ocorrências, e todos os números seguintes herdaram. O método e a recursão estavam certos, e por isso a perda foi só de 0,5.

## A resposta como vai na prova

**a)**
1. $(1-0{,}8L)y_t=(1-0{,}3L-0{,}1L^2)\varepsilon_t$: $\phi(z)=1-0{,}8z$ e $\theta(z)=1-0{,}3z-0{,}1z^2$.
2. $\phi(z)=0\Rightarrow z=1{,}25$, $\lvert z\rvert\gt1$: estacionário.
3. $\theta(z)=0\iff-0{,}1z^2-0{,}3z+1=0$; $\Delta=0{,}49$; $z=-5$ e $z=2$, módulos maiores que 1: invertível.

**b)**
1. Auxiliares: $E(y_t\varepsilon_t)=\sigma^2$; $E(y_t\varepsilon_{t-1})=0{,}8\sigma^2-0{,}3\sigma^2=0{,}5\sigma^2$; $E(y_t\varepsilon_{t-2})=0{,}8(0{,}5\sigma^2)-0{,}1\sigma^2=0{,}3\sigma^2$.
2. $\times y_t$: $\gamma_0=0{,}8\gamma_1+\sigma^2-0{,}3(0{,}5\sigma^2)-0{,}1(0{,}3\sigma^2)=0{,}8\gamma_1+0{,}82\sigma^2$.
3. $\times y_{t-1}$: $\gamma_1=0{,}8\gamma_0-0{,}3\sigma^2-0{,}1(0{,}5\sigma^2)=0{,}8\gamma_0-0{,}35\sigma^2$.
4. Sistema: $0{,}36\gamma_0=0{,}54\sigma^2\Rightarrow\gamma_0=1{,}5\sigma^2$; $\gamma_1=0{,}85\sigma^2$.
5. $\times y_{t-2}$: $\gamma_2=0{,}8\gamma_1-0{,}1\sigma^2=0{,}58\sigma^2$.
6. $k\ge3$: $\gamma_k=0{,}8\gamma_{k-1}$; $\gamma_3=0{,}464\sigma^2$.

Nove linhas. A linha 1 do item b) é a que protege as outras: os três auxiliares escritos **antes** de montar qualquer equação.

## Com letras, para qualquer número

Para $y_t=\phi y_{t-1}+\varepsilon_t+m_1\varepsilon_{t-1}+m_2\varepsilon_{t-2}$, onde $m_1$ e $m_2$ são os coeficientes como aparecem no enunciado, **com o sinal**. Na P1, $m_1=-0{,}3$ e $m_2=-0{,}1$.

| Passo | Fórmula | Na P1 |
|---|---|---|
| auxiliar 1 | $A_1=(\phi+m_1)\sigma^2$ | $0{,}5\sigma^2$ |
| auxiliar 2 | $A_2=\phi A_1+m_2\sigma^2$ | $0{,}3\sigma^2$ |
| eq. de $\gamma_0$ | $\gamma_0=\phi\gamma_1+\sigma^2+m_1A_1+m_2A_2$ | $0{,}8\gamma_1+0{,}82\sigma^2$ |
| eq. de $\gamma_1$ | $\gamma_1=\phi\gamma_0+m_1\sigma^2+m_2A_1$ | $0{,}8\gamma_0-0{,}35\sigma^2$ |
| $\gamma_2$ | $\gamma_2=\phi\gamma_1+m_2\sigma^2$ | $0{,}58\sigma^2$ |
| $k\ge3$ | $\gamma_k=\phi\gamma_{k-1}$ | $0{,}8\gamma_{k-1}$ |

A [prova gêmea](substitutiva.md), questão G2, usa $\phi=0{,}5$, $m_1=+0{,}3$ e $m_2=-0{,}1$: o sinal de $m_1$ muda, e o resto é igual.

## Conferir no R, com as funções da aula

```r
polyroot(c(1, -0.8))                 # raiz do AR: 1,25
polyroot(c(1, -0.3, -0.1))           # raízes do MA: 2 e -5
ARMAtoMA(ar = 0.8, ma = c(-0.3, -0.1), lag.max = 3)   # psi: 0,5; 0,3; 0,24
ARMAacf(ar = 0.8, ma = c(-0.3, -0.1), lag.max = 4)    # rho: 1; 0,5667; 0,3867; 0,3093; 0,2475
```

O R usa o MA com **sinal positivo**: os coeficientes entram como aparecem no enunciado, $-0{,}3$ e $-0{,}1$. Os três primeiros $\psi$ são os auxiliares divididos por $\sigma^2$, e o $\rho_4$ confirma a recursão: $0{,}8\times0{,}3093=0{,}2475$.

<!-- conferência numérica
| chave_R | nota |
|---|---|
| pv_p1_q2_raiz_ar | 1,25 |
| pv_p1_q2_raiz_ma_neg | -5 |
| pv_p1_q2_raiz_ma_pos | 2 |
| pv_p1_q2_delta | 0,49 |
| pv_p1_q2_aux1 | 0,5 |
| pv_p1_q2_aux2 | 0,3 |
| pv_p1_q2_psi3 | 0,24 |
| pv_p1_q2_c0 | 0,82 |
| pv_p1_q2_c1 | -0,35 |
| pv_p1_q2_g0 | 1,5 |
| pv_p1_q2_g0_psi | 1,5 |
| pv_p1_q2_g1 | 0,85 |
| pv_p1_q2_g2 | 0,58 |
| pv_p1_q2_g3 | 0,464 |
| pv_p1_q2_g4 | 0,3712 |
| pv_p1_q2_rho1 | 0,5667 |
| pv_p1_q2_rho2 | 0,3867 |
| pv_p1_q2_rho3 | 0,3093 |
| pv_p1_q2_rho4 | 0,2475 |
| pv_p1_err_g0 | 1,722 |
| pv_p1_err_g1 | 1,078 |
| pv_p1_err_g2 | 0,762 |
-->
