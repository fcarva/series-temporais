---
title: "Prova gêmea — correção da minha tentativa (07/12)"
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
  - simulado
aliases:
  - Correção da prova gêmea
---

# Prova gêmea: a correção da minha tentativa

Tentativa de 07/12, das 18h20 às 21h00, com uma pausa e algumas consultas ao material. Corrigida pela rubrica do [gabarito](substitutiva_gabarito.md). Os erros foram para o [log](log_erros.md).

## 1. A nota: cerca de 8,6 de 10

| Questão | Máximo | Nota | P1 (05/11) | O que faltou |
|---|---|---|---|---|
| G1, Box-Jenkins | 2,5 | ≈ 1,75 | 0,6 | a parte sazonal no c); a última linha do d) |
| G2, ARMA(1,2) | 3,0 | ≈ 2,9 | 2,5 | só os $\rho$ |
| G3, AR(1) com ruído | 3,0 | ≈ 2,15 | 0,9 | o sinal de $\phi$; o $\gamma_z(0)$ trocado depois de calculado |
| G4, Dickey-Fuller e KPSS | 2,5 | ≈ 1,85 | 0 | a nula do KPSS e a leitura conjunta |
| **Total** | 10,0 | **≈ 8,6** | 4,0 | |

A nota tem dois descontos a fazer na cabeça: houve consulta, e o tempo foi de 2h40 contra 1h50.

## 2. O que mudou desde a P1

- **Os dois erros da Q2 sumiram.** $E(y_t\varepsilon_{t-2})=0{,}3\sigma^2$ e $E(\varepsilon_{t-2}y_{t-1})=0{,}8\sigma^2$ saíram certos, com o teste dos índices escrito ("choque mais novo").
- **O $\sigma^2$ ficou em todas as linhas.**
- **A G4 a) é a resposta do quadro**, e a cadeia tem $H_0$, $H_1$, estatística e decisão em cada passo.
- **A G3 b) tem as três condições e a justificativa.**
- **A G1 a) tem as quatro etapas, a volta e os três testes de diagnóstico.**

## 3. Os pontos de perda

### G3: dois erros de atenção (0,85 perdido)

1. **$\gamma_x(k)=4\,(\tfrac12)^k$, com o sinal de $\phi$ perdido.** *(A)*
   - O modelo é $x_t=-0{,}5x_{t-1}+\varepsilon_t$. A recursão é $\gamma_x(k)=-0{,}5\gamma_x(k-1)$, logo $\gamma_x(k)=4\,(-0{,}5)^k$.
   - O certo: $\gamma_x(1)=-2$, $\gamma_x(2)=1$, $\gamma_x(3)=-0{,}5$. A autocovariância **alterna de sinal**.
   - Na variância o sinal some, porque $(-0{,}5)^2=0{,}25$. Nas outras defasagens ele fica.
2. **$\gamma_z(0)=6$ foi calculado certo e, na página seguinte, virou 4.** *(A)*
   - 4 é $\gamma_x(0)$. A variância de $z$ é $4+4(0{,}5)=6$.
   - Isso contaminou os $\rho$ e o item b): $\rho_1=-2/6=-0{,}3333$ e $\rho_2=1/6=0{,}1667$, e $\operatorname{Var}(z_t)=6$.
   - É o mesmo erro do Simulado 05: dividir pelo $\gamma_0$ de outro processo. **Regra:** ao montar o quadro final, a linha $k=0$ é a soma, e só ela.
3. **O enunciado diz $z_t=x_t-2v_t$, e a folha usou $+2$.** *(L)* O resultado não muda, porque $(-2)^2=4$ e os cruzados zeram, mas os dois termos do meio teriam $-2$.
4. **Os cruzados foram zerados sem o motivo no item a).** *(H)* A frase só aparece no b).

O quadro certo:

| $k$ | $\gamma_x(k)$ | $4\gamma_v(k)$ | $\gamma_z(k)$ | $\rho_z(k)$ |
|---|---|---|---|---|
| 0 | 4 | 2 | 6 | 1 |
| 1 | $-2$ | 0 | $-2$ | $-0{,}3333$ |
| 2 | 1 | 0 | 1 | 0,1667 |
| 3 | $-0{,}5$ | 0 | $-0{,}5$ | — |

### G1 c) e d): a escolha e a última linha (0,55 perdido)

1. **c) SARIMA$(1,1,0)(0,0,0)_4$, pelo AIC de 318.** *(L)*
   - A eliminação dos dois primeiros está certa: $d=0$ e $D=1$ saem.
   - Entre os dois que sobram, o enunciado diz que **há um padrão sazonal**. O modelo sem parte sazonal deixa essa autocorrelação nos resíduos, nas defasagens 4 e 8, e reprovaria no Ljung-Box. O gabarito escolhe o $(0,1,1)(0,0,1)_4$.
   - **Este item é mais duro que o da P1, e a sua resposta é defensável**: os dois modelos têm os mesmos $d$ e $D$, então o AIC é comparável, e o seu é o menor. Na P1 não havia esse conflito: o modelo com parte sazonal também tinha o menor AIC entre os coerentes.
   - **Para a prova:** escreva o filtro em três linhas ($d$; $D$; "há sazonalidade, então $P$ ou $Q$ maior que zero") e só depois olhe o AIC.
2. **d) a última linha: $y_t=\phi y_{t-1}-\phi y_{t-1}+\phi^2y_{t-1}$.** *(A)* Os fatores e o produto $1-\phi L-L+\phi L^2$ estão certos. A passagem para $y$ errou três coisas:
   - o termo $-L$ vira $-y_{t-1}$, com coeficiente 1, e não $\phi$;
   - $\phi L^2$ vira $\phi\,y_{t-2}$: o quadrado é do $L$, **não do $\phi$**, e é ele que manda para $t-2$;
   - faltou o lado direito, $\varepsilon_t$.

$$
\begin{aligned}
\text{(1)}\quad & (1-\phi L-L+\phi L^2)\,y_t=\varepsilon_t && [\text{modelo}]\\
\text{(2)}\quad & y_t-\phi y_{t-1}-y_{t-1}+\phi y_{t-2}=\varepsilon_t && [L^ky_t=y_{t-k}]\\
\text{(3)}\quad & y_t=(1+\phi)y_{t-1}-\phi y_{t-2}+\varepsilon_t && [\text{isola: troca os sinais}]
\end{aligned}
$$

   - Conferência: com $d=1$, os coeficientes de $y$ somam 1: $(1+\phi)-\phi=1$.

### G4 c) e d): faltou a definição (0,45 perdido)

1. **c) "KPSS rejeita a 4, não rejeita a 12."** *(V)* São as duas comparações, sem a linha D nem a linha S:
   - **D:** a nula do KPSS é a **estacionariedade**; rejeita quando a estatística é maior que o crítico.
   - **N:** $0{,}842\gt0{,}463$ rejeita; $0{,}452\lt0{,}463$ não rejeita.
   - **S:** com 12 defasagens, ADF (rejeita a raiz unitária) e KPSS (não rejeita a estacionariedade) concordam: estacionária. Com 4, os dois rejeitam: conflito, sinal de persistência muito alta.
2. **d) "não, é uma constante, média estacionária."** *(V)* Certo. Falta o porquê: só há drift com raiz unitária; aqui $\gamma\lt0$ e $a_0=-\gamma\mu$.
3. **a) "se $y_t$ é um processo autorregressivo de ordem 1".** *(A)* É de ordem **maior que 1**. Num AR(1) não sobra dinâmica.
4. **b)** faltou escrever que a cadeia **para** no $\tau_2$ (o $\phi_1$ não se consulta) e o modelo final: ARMA em nível, com constante.

### G1 b) e G2: detalhes (0,3 perdido)

- **G1 b):** o Ljung-Box ficou com "$\rho_1=\rho_2=\dots=\rho_k$" sem o "$=0$" e sem $H_1$; o Jarque-Bera sem $H_1$; o ARCH só apareceu no a). Use a tabela teste, $H_0$, $H_1$, objetivo.
- **G2 b):** o item pedia $\rho_1$ e $\rho_2$: $1{,}10/1{,}76=0{,}625$ e $0{,}45/1{,}76=0{,}2557$.
- **G2 a):** na fórmula, o denominador é $2a=-0{,}2$; a folha escreveu $0{,}2$ e depois usou $-0{,}2$. As raízes saíram certas.

## 4. Para a manhã da prova

Três conferências, uma por erro que sobrou:
1. **Sinal de $\phi$:** se o coeficiente do AR é negativo, a autocovariância alterna. Escreva $(\phi)^k$ com o parêntese.
2. **O quadro final de $\gamma_z$:** a linha $k=0$ é a soma. O $\rho$ divide por ela.
3. **Do polinômio para o $y$:** cada $L^k$ vira uma defasagem $k$; o coeficiente não ganha expoente. Feche com "$=\varepsilon_t$" e some os coeficientes.

E o hábito das três linhas (definição, números, sentido) nos itens de teste: foi o que faltou no KPSS.

<!-- conferência numérica
| chave_R | nota |
|---|---|
| pv_sub_q3_gx0 | 4 |
| pv_sub_q3_4gv | 2 |
| pv_sub_q3_gz0 | 6 |
| pv_sub_q3_gz1 | -2 |
| pv_sub_q3_gz2 | 1 |
| pv_sub_q3_gz3 | -0,5 |
| pv_sub_q3_rho1 | -0,3333 |
| pv_sub_q3_rho2 | 0,1667 |
| pv_sub_q2_rho1 | 0,625 |
| pv_sub_q2_rho2 | 0,2557 |
| pv_sub_q2_g0 | 1,76 |
| pv_sub_q2_g1 | 1,10 |
| pv_sub_q2_g2 | 0,45 |
-->
