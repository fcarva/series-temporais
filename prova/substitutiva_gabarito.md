---
title: "Substitutiva (09/12) — gabarito da prova gêmea, com rubrica"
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
  - Substitutiva — gabarito da prova gêmea
---

# Prova gêmea: gabarito e rubrica

Gabarito da [prova gêmea](substitutiva.md). Só abra depois de fazer a prova cronometrada. O formato é o da [resolução da P1](p1_resolucao.md): linha a linha, com a rubrica por passo.

---

## Questão G1 (2,5)

### Linha a linha

$$
\begin{aligned}
\text{(1)}\quad & \text{I: gráfico, ADF para o } d,\ \text{FAC e FACP para } p,q,P,Q && [\text{identificação}]\\
\text{(2)}\quad & \text{E: máxima verossimilhança; AIC e BIC} && [\text{estimação}]\\
\text{(3)}\quad & \text{D: resíduos ruído branco? se não, volta a (1)} && [\text{diagnóstico}]\\
\text{(4)}\quad & \text{P: prever, avaliar fora da amostra (RMSE, MAPE)} && [\text{o objetivo}]\\
\text{(5)}\quad & \text{ADF: } H_0:\gamma=0;\ H_1:\gamma\lt0;\ \text{decide o } d && [\text{teste 1}]\\
\text{(6)}\quad & \text{Ljung-Box: } H_0:\rho_1=\dots=\rho_K=0;\ H_1:\text{algum}\ne0 && [\text{teste 2}]\\
\text{(7)}\quad & \text{Jarque-Bera: } H_0:\text{normal};\ \text{ARCH: } H_0:\text{homocedástico} && [\text{testes 3 e 4}]\\
\text{(8)}\quad & \text{raiz unitária regular}\Rightarrow d=1:\ \text{sai o } (2,0,0)(1,0,0)_4 && [\text{enunciado}]\\
\text{(9)}\quad & \text{sazonal estacionário}\Rightarrow D=0:\ \text{sai o } (0,1,1)(0,1,1)_4 && [\text{enunciado}]\\
\text{(10)}\quad & \text{há padrão sazonal}\Rightarrow\text{sai o } (1,1,0)(0,0,0)_4 && [\text{enunciado}]\\
\text{(11)}\quad & \text{escolha: SARIMA}(0,1,1)(0,0,1)_4 && [\text{AIC } 322]\\
\text{(12)}\quad & (1-L)\,y_t=(1+\theta L)(1+\Theta L^4)\,\varepsilon_t && [\text{modelo}]\\
\text{(13)}\quad & y_t=y_{t-1}+\varepsilon_t+\theta\varepsilon_{t-1}+\Theta\varepsilon_{t-4}+\theta\Theta\varepsilon_{t-5} && [\text{expande e isola}]
\end{aligned}
$$

### O sentido de cada linha

- **(1)–(4)** As quatro etapas, com a volta do diagnóstico à identificação e a previsão como fim.
- **(5)–(7)** Os quatro testes que o professor listou na correção da P1, cada um com $H_0$, $H_1$ e para que serve. O ADF pertence à identificação; os outros três, ao diagnóstico.
- **(8)** O modelo de $d=0$ contradiz a raiz unitária.
- **(9)** **A armadilha desta vez é dupla.** O menor AIC, 305, é de um modelo com $D=1$, que contradiz "sazonal estacionário". E ele nem é comparável: com $D$ diferente, a série modelada é outra.
- **(10)** O modelo sem parte sazonal ignora o padrão sazonal.
- **(11)** Sobra um. O AIC maior não importa: ele só desempata modelos que passaram pelo filtro **inteiro**. Este passo é mais duro que o da P1: o $(1,1,0)(0,0,0)_4$ tem os mesmos $d$ e $D$ e AIC menor, e só cai por ignorar a sazonalidade que o enunciado afirma. Quem o escolhe pelo AIC, tendo eliminado os outros dois, faz jus à maior parte do item.
- **(12)** Um fator por letra não nula: $d=1$ à esquerda; $q=1$ e $Q=1$ à direita. Sinal dos slides; na convenção da lista seria $(1-\theta L)(1-\Theta L^4)$.
- **(13)** O produto dos dois MA gera o termo cruzado na defasagem **5**, com coeficiente $\theta\Theta$. Com $\theta=0{,}5$ e $\Theta=0{,}4$: 0,5; 0,4 e 0,2, e zero nas defasagens 2 e 3.

**Frase de fecho:** "Com raiz unitária regular e sazonalidade estacionária, só o SARIMA$(0,1,1)(0,0,1)_4$ tem $d=1$, $D=0$ e parte sazonal. O de AIC 305 tem $D=1$ e não se compara com os demais."

### Rubrica

| Passo | Pontos | Escrevi? |
|---|---|---|
| a) as quatro etapas, com a previsão | 0,35 | |
| a) a volta ao início | 0,15 | |
| b) ADF com $H_0$, $H_1$ e objetivo | 0,35 | |
| b) Ljung-Box com $H_0$, $H_1$ e objetivo | 0,25 | |
| b) Jarque-Bera e ARCH | 0,15 | |
| c) eliminar $d=0$ e $D=1$ pelo enunciado | 0,4 | |
| c) exigir a parte sazonal e escolher o $(0,1,1)(0,0,1)_4$ | 0,2 | |
| c) não comparar AIC com $d$ ou $D$ diferentes | 0,15 | |
| d) os fatores certos, cada um do seu lado | 0,35 | |
| d) a expansão, com o termo em $t-5$ | 0,15 | |

---

## Questão G2 (3,0)

### Linha a linha

$$
\begin{aligned}
\text{(1)}\quad & \phi(z)=1-0{,}5z=0\Rightarrow z=2,\ \lvert z\rvert\gt1 && [\text{estacionário}]\\
\text{(2)}\quad & \theta(z)=1+0{,}3z-0{,}1z^2=0\iff0{,}1z^2-0{,}3z-1=0 && [\text{forma padrão}]\\
\text{(3)}\quad & \Delta=0{,}09+0{,}4=0{,}49;\ \ z=\tfrac{0{,}3\pm0{,}7}{0{,}2}\Rightarrow z=5,\ z=-2 && [\text{Bhaskara}]\\
\text{(4)}\quad & \lvert5\rvert\gt1,\ \lvert-2\rvert\gt1\Rightarrow\text{invertível};\ (1+0{,}5z)(1-0{,}2z)=\theta(z) && [\text{confere}]\\
\text{(5)}\quad & E(y_t\varepsilon_t)=\sigma^2 && [\times\varepsilon_t]\\
\text{(6)}\quad & E(y_t\varepsilon_{t-1})=0{,}5\sigma^2+0{,}3\sigma^2=0{,}8\sigma^2 && [\times\varepsilon_{t-1}]\\
\text{(7)}\quad & E(y_t\varepsilon_{t-2})=0{,}5(0{,}8\sigma^2)-0{,}1\sigma^2=0{,}3\sigma^2 && [\times\varepsilon_{t-2}]\\
\text{(8)}\quad & \gamma_0=0{,}5\gamma_1+\sigma^2+0{,}3(0{,}8\sigma^2)-0{,}1(0{,}3\sigma^2)=0{,}5\gamma_1+1{,}21\sigma^2 && [\times y_t]\\
\text{(9)}\quad & \gamma_1=0{,}5\gamma_0+0+0{,}3\sigma^2-0{,}1(0{,}8\sigma^2)=0{,}5\gamma_0+0{,}22\sigma^2 && [\times y_{t-1}]\\
\text{(10)}\quad & \gamma_0=0{,}25\gamma_0+0{,}11\sigma^2+1{,}21\sigma^2\Rightarrow\gamma_0=1{,}76\sigma^2 && [(9)\text{ em }(8)]\\
\text{(11)}\quad & \gamma_1=0{,}88\sigma^2+0{,}22\sigma^2=1{,}10\sigma^2 && [(9)]\\
\text{(12)}\quad & \gamma_2=0{,}5\gamma_1-0{,}1\sigma^2=0{,}45\sigma^2 && [\times y_{t-2}]\\
\text{(13)}\quad & \gamma_k=0{,}5\gamma_{k-1},\ k\ge3:\ \gamma_3=0{,}225\sigma^2 && [\text{só o AR}]\\
\text{(14)}\quad & \rho_1=0{,}625;\ \ \rho_2=0{,}2557 && [\div\gamma_0]
\end{aligned}
$$

### O sentido de cada linha

- **(2)** O sinal do termo em $z$ mudou em relação à P1: agora é $+0{,}3z$. Passar para a forma padrão evita o erro.
- **(6)** O choque de ontem chega por dois caminhos, e desta vez os dois somam.
- **(7)** **A linha que custou ponto na P1.** O termo $0{,}5\,E(y_{t-1}\varepsilon_{t-2})$ não zera: é o auxiliar (6) uma data atrás.
- **(9)** **A outra linha da P1.** Em $\gamma_1$, o $\varepsilon_t$ zera; o $\varepsilon_{t-1}$ vale $\sigma^2$; o $\varepsilon_{t-2}$ vale $0{,}8\sigma^2$, por (6) uma data atrás.
- **(12)** Em $\gamma_2$, só o $\varepsilon_{t-2}$ alcança $y_{t-2}$, e vale $\sigma^2$.
- **(14)** Conferência: $\lvert\rho\rvert\le1$, e o $\sigma^2$ cancela.

### Rubrica

| Passo | Pontos | Escrevi? |
|---|---|---|
| a) $\phi(z)$, a raiz 2 e "estacionário" | 0,5 | |
| a) $\theta(z)$ na forma padrão e o Bhaskara | 0,5 | |
| a) as raízes 5 e $-2$ e "invertível" | 0,5 | |
| b) os três auxiliares (5)–(7) | 0,4 | |
| b) as equações de $\gamma_0$ e de $\gamma_1$ | 0,4 | |
| b) o sistema resolvido | 0,3 | |
| b) $\gamma_2$ e a recursão para $k\ge3$ | 0,25 | |
| b) o $\sigma^2$ em todas as linhas | 0,15 | |

---

## Questão G3 (3,0)

### Linha a linha

$$
\begin{aligned}
\text{(1)}\quad & \gamma_x(0)=\tfrac{3}{1-0{,}25}=4;\ \ \gamma_x(k)=(-0{,}5)^k\cdot4 && [\text{AR(1)}]\\
\text{(2)}\quad & \gamma_v(0)=0{,}5;\ \ \gamma_v(k)=0,\ k\ge1 && [\text{RB}]\\
\text{(3)}\quad & \gamma_z(k)=\operatorname{Cov}(x_t-2v_t,\ x_{t-k}-2v_{t-k}) && [\text{definição}]\\
\text{(4)}\quad & \phantom{\gamma_z(k)}=\gamma_x(k)-2C_{xv}(k)-2C_{vx}(k)+4\gamma_v(k) && [\text{quatro termos}]\\
\text{(5)}\quad & C_{xv}=C_{vx}=0\Rightarrow\gamma_z(k)=\gamma_x(k)+4\gamma_v(k) && [\varepsilon \text{ e } v \text{ não correlacionados}]\\
\text{(6)}\quad & \gamma_z(0)=4+4(0{,}5)=6 && [k=0]\\
\text{(7)}\quad & \gamma_z(1)=-2;\ \ \gamma_z(2)=1;\ \ \gamma_z(3)=-0{,}5 && [k\ge1:\ \text{só o AR(1)}]\\
\text{(8)}\quad & \rho_1=-2/6=-0{,}3333;\ \ \rho_2=1/6=0{,}1667 && [\div\gamma_z(0)]\\
\text{(9)}\quad & E(z_t)=0;\ \operatorname{Var}(z_t)=6;\ \gamma_z(k) \text{ só depende de } k && [\text{três condições}]\\
\text{(10)}\quad & \text{soma de estacionários não correlacionados}\Rightarrow z_t \text{ estacionário} && [\text{conclusão}]
\end{aligned}
$$

### O sentido de cada linha

- **(1)** A variância do AR(1) é $\sigma^2/(1-\phi^2)$, e o $\sigma^2$ agora é 3. O $\phi$ negativo faz a autocovariância **alternar de sinal**.
- **(4)** O coeficiente é $-2$: os cruzados ganham sinal negativo, mas o último termo é $(-2)^2=4$, **positivo**.
- **(6)** O 4 multiplica a variância de $v$, que agora é 0,5, e não 1.
- **(8)** O $\rho_1$ de $z$ é $-0{,}333$, mais fraco que o $-0{,}5$ de $x$: o ruído achata a FAC.
- **(9)–(10)** A raiz do AR, $z=-2$, prova que $x_t$ é estacionário. A pergunta é sobre $z_t$, e por isso vêm as três condições.

### Rubrica

| Passo | Pontos | Escrevi? |
|---|---|---|
| a) $\gamma_x(0)=4$ e $\gamma_x(k)$ com o sinal alternado | 0,4 | |
| a) os quatro termos, com os cruzados zerados citando a hipótese | 0,5 | |
| a) o fator 4 vezes 0,5 e $\gamma_z(0)=6$ | 0,35 | |
| a) $\gamma_z(1)$ a $\gamma_z(3)$ e os dois $\rho$ | 0,25 | |
| b) as três condições de $z_t$ verificadas | 0,9 | |
| b) a justificativa | 0,6 | |

---

## Questão G4 (2,5)

### Linha a linha

$$
\begin{aligned}
\text{(1)}\quad & \text{as defasagens } \Delta y_{t-i} \text{ tiram a autocorrelação do erro} && [\text{a)}]\\
\text{(2)}\quad & \text{sem elas, o } \tau \text{ não segue a tabela de Dickey-Fuller} && [\text{tamanho distorcido}]\\
\text{(3)}\quad & H_0:\gamma=0;\ \ \tau_3=-2{,}83\gt-3{,}43\Rightarrow\text{não rejeita} && [\text{passo 1}]\\
\text{(4)}\quad & H_0:\gamma=a_2=0;\ \ \phi_3=4{,}29\lt6{,}49\Rightarrow\text{não rejeita: sai a tendência} && [\text{passo 2}]\\
\text{(5)}\quad & H_0:\gamma=0;\ \ \tau_2=-2{,}93\lt-2{,}88\Rightarrow\text{rejeita} && [\text{passo 3: para}]\\
\text{(6)}\quad & \text{sem raiz unitária: estacionária em torno da média, } d=0 && [\text{conclusão}]\\
\text{(7)}\quad & \text{modelo final: ARMA com média, em nível} && [\text{sem diferença}]\\
\text{(8)}\quad & \text{KPSS: } H_0 \text{ estacionária; rejeita se a estatística} \gt \text{crítico} && [\text{c)}]\\
\text{(9)}\quad & 0{,}842\gt0{,}463 \text{ rejeita};\ \ 0{,}452\lt0{,}463 \text{ não rejeita} && [\text{4 e 12 defasagens}]\\
\text{(10)}\quad & a_0=-\gamma\mu:\ \text{a constante carrega a média, não é drift} && [\text{d)}]
\end{aligned}
$$

### O sentido de cada linha

- **(1)–(2)** A resposta do quadro, em seis frases: a tabela supõe erro ruído branco; num AR de ordem maior a dinâmica sobra no erro; as defasagens a absorvem (confere-se com o Ljung-Box). Sem elas: erro autocorrelacionado, $\tau$ fora da distribuição de Dickey-Fuller, inferência sobre $\gamma$ inválida.
- **(3)–(4)** Iguais aos da P1: o modelo III não rejeita e o $\phi_3$ autoriza tirar a tendência.
- **(5)** **O desfecho muda aqui.** O $\tau_2$ está **abaixo** do crítico: rejeita. A cadeia para. O $\phi_1$ **não se consulta**: ele só serve quando o $\tau_2$ não rejeita.
- **(6)** A estatística quase não mudou de III para II ($-2{,}83$ e $-2{,}93$). O que mudou foi o crítico: tirar a tendência devolveu poder ao teste.
- **(8)–(9)** O KPSS depende do número de defasagens. Com 12, ele e o ADF concordam: estacionária. Com 4, os dois rejeitam: conflito, sinal de persistência muito alta.
- **(10)** Só há drift quando há raiz unitária. Com $\gamma\lt0$, a série volta para a média $\mu=-a_0/\gamma$.
- **A frase honesta:** a 5%, a série é estacionária em torno da média, mas no limite: $-2{,}93$ contra $-2{,}88$ e 0,452 contra 0,463. Por isso se comparam as duas alternativas, $d=0$ e $d=1$, por diagnóstico e por previsão fora da amostra, e não pelo AIC.

### Rubrica

| Passo | Pontos | Escrevi? |
|---|---|---|
| a) as defasagens tiram a autocorrelação do erro | 0,3 | |
| a) a consequência de omitir | 0,3 | |
| b) passos 1 e 2, com $H_0$, comparação e decisão | 0,5 | |
| b) passo 3: $\tau_2$ rejeita e a cadeia para | 0,4 | |
| b) conclusão: $d=0$, constante sem tendência, modelo em nível | 0,3 | |
| c) a nula do KPSS e a regra de rejeição | 0,2 | |
| c) a leitura conjunta com o ADF | 0,25 | |
| d) $a_0=-\gamma\mu$: média, não drift | 0,25 | |

---

## A nota

| Questão | Máximo | A minha |
|---|---|---|
| G1 | 2,5 | |
| G2 | 3,0 | |
| G3 | 3,0 | |
| G4 | 2,5 | |
| **Total** | **10,0** | |

Cada item abaixo do máximo vai para o [log de erros](log_erros.md), com a primeira linha que desandou.

<!-- conferência numérica
| chave_R | nota |
|---|---|
| pv_sub_q1_ma1 | 0,5 |
| pv_sub_q1_ma4 | 0,4 |
| pv_sub_q1_ma5 | 0,2 |
| pv_sub_q1_resto | 0 |
| pv_sub_q2_raiz_ar | 2 |
| pv_sub_q2_raiz_ma_pos | 5 |
| pv_sub_q2_raiz_ma_neg | -2 |
| pv_sub_q2_delta | 0,49 |
| pv_sub_q2_aux1 | 0,8 |
| pv_sub_q2_aux2 | 0,3 |
| pv_sub_q2_c0 | 1,21 |
| pv_sub_q2_c1 | 0,22 |
| pv_sub_q2_g0 | 1,76 |
| pv_sub_q2_g1 | 1,10 |
| pv_sub_q2_g2 | 0,45 |
| pv_sub_q2_g3 | 0,225 |
| pv_sub_q2_rho1 | 0,625 |
| pv_sub_q2_rho2 | 0,2557 |
| pv_sub_q3_gx0 | 4 |
| pv_sub_q3_4gv | 2 |
| pv_sub_q3_gz0 | 6 |
| pv_sub_q3_gz1 | -2 |
| pv_sub_q3_gz2 | 1 |
| pv_sub_q3_gz3 | -0,5 |
| pv_sub_q3_rho1 | -0,3333 |
| pv_sub_q3_rho2 | 0,1667 |
| pv_sub_q4_decisao | 1 |
| pv_sub_q4_kpss_long | 0 |
| pv_sub_q4_kpss_short | 1 |
-->
