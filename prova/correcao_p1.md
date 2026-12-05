---
title: "P1 (05/11) — correção definitiva da minha prova, pela folha corrigida"
disciplina: Econometria II (PPGEco/UFES)
professor: Guilherme Pereira
periodo: 2026
prova: "05/11/2026"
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
  - Correção da P1
---

# P1 de 05/11: a correção definitiva

Esta é a correção feita a partir das fotos da folha devolvida, com as marcas do professor. Ela acha **a primeira linha** em que cada item perdeu ponto e a regra que impede o erro de voltar. A resolução completa está em [p1_resolucao.md](p1_resolucao.md); o treino para a substitutiva está em [substitutiva.md](substitutiva.md). Cada erro foi lançado no [log](log_erros.md).

## 1. A nota: 4,0 de 10

| Questão | Máximo | Nota | Onde ficou o resto |
|---|---|---|---|
| Q1, Box-Jenkins e SARIMA | 2,5 | **0,6** | b) e d) zerados; c) caiu na armadilha do AIC |
| Q2, ARMA(1,2) | 3,0 | **2,5** | dois termos esquecidos na parte b) |
| Q3, $z_t=x_t+2v_t$ | 3,0 | **0,9** | a) parou na fórmula, sem números; b) sem as três condições |
| Q4, Dickey-Fuller | 2,5 | **0** | a tabela foi lida certo, mas os itens a) e b) não responderam o que se pediu |
| **Total** | 10,0 | **4,0** | |

**A leitura que importa:**
- **A técnica existe.** A Q2 saiu quase inteira, e na Q4 todas as comparações da tabela estão certas.
- **Cerca de 4,5 pontos foram perdidos sem erro de conta**: itens em que a folha tem o raciocínio, mas não tem **a resposta ao que o item pergunta** (Q4 inteira, Q3 a) sem números, Q3 b) sem as condições, Q1 b) sem os testes).
- **O erro de conta custou só 0,5** (Q2 b).

> [!IMPORTANT]
> **A regra da substitutiva**
> Antes de escrever, sublinhe o verbo de cada item e comece a resposta **repetindo o que ele pede**: "a) As defasagens entram para…", "b) Passo 1:…". O rascunho da tabela não é resposta.

## 2. O que já está certo

- **Q2 a), completo:**
  - $\phi(z)=1-0{,}8z$, raiz 1,25, estacionário;
  - $\theta(z)$ com o Bhaskara, $\Delta=0{,}49$, raízes $-5$ e 2, invertível.
- **Q2 b), o método:** multiplicar pela defasagem e tirar a esperança; os auxiliares $E(y_t\varepsilon_t)=\sigma^2$ e $E(y_t\varepsilon_{t-1})=0{,}5\sigma^2$; a recursão $\gamma_3=0{,}8\gamma_2$.
- **Q3 a):** os quatro termos da covariância, os cruzados zerados e o fator **4**.
- **Q3 b):** a raiz do AR, $\lvert z\rvert=2$.
- **Q4:** as cinco comparações da tabela e a conclusão "I(1), passeio com drift".

## 3. Os pontos de perda, linha a linha

### Q2 b): dois termos esquecidos (0,5 perdido)

1. **A primeira linha que desandou: $E(y_t\varepsilon_{t-2})=-0{,}1\sigma^2$.** *(H)* É a linha do "?" em vermelho.
   - Você zerou o termo $0{,}8\,E(y_{t-1}\varepsilon_{t-2})$. Ele não zera: o $y_{t-1}$ contém o choque da véspera dele, e $E(y_{t-1}\varepsilon_{t-2})$ é o auxiliar anterior, $0{,}5\sigma^2$, uma data atrás.
   - O certo: $E(y_t\varepsilon_{t-2})=0{,}8(0{,}5\sigma^2)-0{,}1\sigma^2=0{,}3\sigma^2$.
   - **A regra:** o $y$ só é não correlacionado com choques **futuros**. Choque mais velho ou da mesma data que o $y$: não zera, puxa um auxiliar.
2. **A segunda: na equação de $\gamma_1$, o termo $-0{,}1\,E(\varepsilon_{t-2}y_{t-1})$ virou zero.** *(H)* É o termo sublinhado em vermelho, com "0,5σ²" escrito embaixo.
   - $E(\varepsilon_{t-2}y_{t-1})=0{,}5\sigma^2$: o mesmo auxiliar, uma data atrás.
   - O certo: $\gamma_1=0{,}8\gamma_0-0{,}3\sigma^2-0{,}05\sigma^2=0{,}8\gamma_0-0{,}35\sigma^2$.

> [!WARNING]
> **Cuidado com a correção que está no caderno**
> No caderno você marcou "$-0{,}3\,\varepsilon_{t-1}y_{t-1}\Rightarrow$ Erro" e ensaiou $\gamma_1=0{,}8\gamma_0-0{,}5\sigma^2$. **Esse termo estava certo**: $E(\varepsilon_{t-1}y_{t-1})=\sigma^2$, e ele vale $-0{,}3\sigma^2$. O "0,5σ²" do professor é o valor de $E(\varepsilon_{t-2}y_{t-1})$, do termo **seguinte**, o que você zerou. A equação certa tem $-0{,}35\sigma^2$, e não $-0{,}3$ nem $-0{,}5$.

| | $E(y_t\varepsilon_{t-2})$ | eq. de $\gamma_0$ | eq. de $\gamma_1$ | $\gamma_0$ | $\gamma_1$ | $\gamma_2$ |
|---|---|---|---|---|---|---|
| na folha | $-0{,}1\sigma^2$ | $0{,}8\gamma_1+0{,}86\sigma^2$ | $0{,}8\gamma_0-0{,}3\sigma^2$ | 1,722 | 1,078 | 0,762 |
| certo | $0{,}3\sigma^2$ | $0{,}8\gamma_1+0{,}82\sigma^2$ | $0{,}8\gamma_0-0{,}35\sigma^2$ | $1{,}5\sigma^2$ | $0{,}85\sigma^2$ | $0{,}58\sigma^2$ |

3. **O $\sigma^2$ virou 1 no meio da conta.** *(N)* O enunciado não dá valor para $\sigma^2$: ele fica até o fim.

**A tabela que evita os dois erros.** Antes de montar $\gamma_0$ e $\gamma_1$, escreva os três auxiliares numa coluna. Cada um usa o anterior:

$$
\begin{aligned}
E(y_t\varepsilon_t)&=\sigma^2\\
E(y_t\varepsilon_{t-1})&=0{,}8\,[\sigma^2]-0{,}3\sigma^2=0{,}5\sigma^2\\
E(y_t\varepsilon_{t-2})&=0{,}8\,[0{,}5\sigma^2]-0{,}1\sigma^2=0{,}3\sigma^2
\end{aligned}
$$

São os pesos $\psi_0$, $\psi_1$ e $\psi_2$ vezes $\sigma^2$. E valem em qualquer data: $E(y_{t-1}\varepsilon_{t-2})$ tem **a mesma distância** de $E(y_t\varepsilon_{t-1})$, logo vale $0{,}5\sigma^2$.

### Q3: a fórmula sem os números (2,1 perdidos)

1. **a) parou em $\gamma_k^{(z)}=\gamma_k^{(x)}+4\gamma_k^{(v)}$.** *(E)* A linha está certa, e foi a última. Faltou tudo o que vem depois dela:
   - $\gamma_x(0)=\dfrac{1}{1-0{,}25}=\dfrac43$ e $\gamma_x(k)=0{,}5^k\cdot\dfrac43$;
   - $\gamma_v(0)=1$ e $\gamma_v(k)=0$ para $k\ge1$;
   - $\gamma_z(0)=\dfrac43+4=\dfrac{16}{3}$ e $\gamma_z(k)=\dfrac43\,0{,}5^k$ para $k\ge1$.
   - **A regra:** o enunciado deu números ($0{,}5$; variância 1; o 2). A resposta termina em números.
2. **b) "é estacionário, pois as covariâncias cruzadas se anulam".** *(V)* A raiz $\lvert z\rvert=2$ mostra que $x_t$ é estacionário, mas a pergunta é sobre $z_t$. Faltaram as três condições **de $z_t$**:
   - $E(z_t)=E(x_t)+2E(v_t)=0$, constante;
   - $\operatorname{Var}(z_t)=16/3$, finita e constante;
   - $\gamma_z(k)$ depende só de $k$.
   - Fecho: "soma de dois processos estacionários não correlacionados é estacionária".

No caderno você já refez: $\gamma_x(0)=4/3$ e $\gamma_z(0)=16/3$ estão certos, e as três condições estão listadas. É esse o formato.

### Q1: o enunciado antes do AIC (1,9 perdido)

1. **c) SARIMA$(0,0,1)(1,0,0)_{12}$, "pois apresenta o menor AIC".** *(L)* É a armadilha.
   - O enunciado diz **raiz unitária na parte regular**: $d=1$. Saem os dois modelos com $d=0$, inclusive o de $-60$.
   - Diz **sazonalidade estacionária**: $D=0$, com parte sazonal. Sai o $(0,1,1)(0,0,0)_{12}$.
   - Sobra o $(1,1,1)(1,0,0)_{12}$. E **não se compara AIC entre $d$ diferentes**: a série modelada não é a mesma.
2. **d) $(1-L\theta)(1-L^{12}\phi)y_t=(1-L)\varepsilon_t$.** *(N)* O $\theta$ foi para o lado do $y$ e a diferença para o lado do choque. O molde é sempre o mesmo:

$$
\underbrace{\phi(L)}_{p}\ \underbrace{\Phi(L^s)}_{P}\ \underbrace{(1-L)^d}_{d}\ \underbrace{(1-L^s)^D}_{D}\ y_t=\underbrace{\theta(L)}_{q}\ \underbrace{\Theta(L^s)}_{Q}\ \varepsilon_t
$$

   - Tudo o que é AR e diferença fica à **esquerda**; tudo o que é MA fica à **direita**.
   - Para o modelo que você escolheu, seria $(1-\Phi L^{12})y_t=(1+\theta L)\varepsilon_t$.
   - Para o modelo certo: $(1-\phi L)(1-\Phi L^{12})(1-L)y_t=(1+\theta L)\varepsilon_t$.
3. **b) zerado.** *(L)* O item pede **testes**, com $H_0$, $H_1$ e objetivo. A resposta falou de estimação por MV, AIC, RMSE e MAPE, e não nomeou nenhum teste. O mínimo:
   - ADF: $H_0$ raiz unitária, $H_1$ estacionária; decide o $d$;
   - Ljung-Box: $H_0$ resíduos sem autocorrelação, $H_1$ alguma $\rho_k\ne0$; valida o modelo;
   - Jarque-Bera: $H_0$ resíduos normais; importa para os intervalos de previsão;
   - ARCH-LM: $H_0$ resíduos homocedásticos; variância condicional constante.
   - Na correção em sala o professor listou **os quatro**, o ADF ligado à identificação e os outros três ao diagnóstico (seção 5).
4. **a) 0,4.** *(E)* Faltaram o **diagnóstico** dos resíduos, a **previsão** como etapa e a volta ao início. As estatísticas de Dickey-Fuller entraram na estimação; elas pertencem à identificação.

### Q4: a tabela certa e a resposta errada (2,5 perdidos)

O topo da folha tem a cadeia inteira certa. Os itens a) e b), que são o que se corrige, não a usaram.

1. **a) respondeu a conclusão ("a série é diferença estacionária…") no lugar do que o item pede.** *(L)* O item pergunta **por que entram as defasagens** $\Delta y_{t-i}$ e o que acontece sem elas:
   - elas deixam o erro da regressão **sem autocorrelação**;
   - sem elas, o erro fica autocorrelacionado, a estatística $\tau$ deixa de seguir a distribuição tabulada e o teste rejeita com a probabilidade errada.
   - No caderno você já anotou: "garantir a descorrelação dos erros". É isso, mais a consequência.
2. **b) escreveu $\Delta y_t=\gamma y_{t-1}+\sum\beta_i\Delta y_{t-i}$, sem constante.** *(V)* A cadeia concluiu que **a constante fica**, e a equação final a tirou. O item pede cada passo com a hipótese, a comparação e a decisão:

| Passo | $H_0$ | Comparação | Decisão |
|---|---|---|---|
| 1, $\tau_3$ | $\gamma=0$ | $-2{,}10\gt-3{,}45$ | não rejeita |
| 2, $\phi_3$ | $\gamma=a_2=0$ | $2{,}40\lt6{,}49$ | não rejeita: sai a tendência |
| 3, $\tau_2$ | $\gamma=0$ | $-1{,}20\gt-2{,}89$ | não rejeita |
| 4, $\phi_1$ | $a_0=\gamma=0$ | $5{,}80\gt4{,}71$ | rejeita: a constante fica |

   - Conclusão: raiz unitária **com drift**, sem tendência determinística; diferencia-se uma vez. O modelo final é $\Delta y_t=a_0+\sum\beta_i\Delta y_{t-i}+\varepsilon_t$.

> [!NOTE]
> **Por que zero, se a tabela estava certa**
> Esta é a minha leitura das marcas, não a rubrica do professor: os dois itens ganharam o sinal de zero porque o a) não fala das defasagens e o b) não traz as hipóteses e termina num modelo sem a constante. Vale perguntar a ele, antes da substitutiva, se o rascunho no topo conta quando o item o cita.

## 4. O que a aula prática de 01/12 acrescenta à Q4

A aula prática do café (ARIMA trimestral, 01/12) refaz a mesma cadeia com uma série real, e dá um desfecho **diferente** do da prova. É o candidato natural para a Q4 da substitutiva.

- **A regra, nas palavras da aula:** o $\tau$ rejeita quando fica **abaixo** do crítico; o $\phi$ rejeita quando fica **acima**. Os críticos são os de Dickey-Fuller, nunca os da $t$ e da $F$.
- **O desfecho novo:** $\tau_3$ não rejeita, $\phi_3$ tira a tendência, e o **$\tau_2$ rejeita**. A cadeia para ali: a série é estacionária em torno da média, $d=0$. O $\phi_1$ **não é consultado**, porque só serve quando $\tau_2$ não rejeita.
- **A estatística quase não muda de III para II; o crítico muda.** Um termo determinístico a mais custa poder.
- **O intercepto da regressão não é necessariamente drift.** Sob estacionariedade, $a_0=-\gamma\mu$: ele carrega a média.
- **KPSS:** a nula é invertida ($H_0$: estacionária) e rejeita quando a estatística é **maior** que o crítico. Lê-se junto com o ADF:

| ADF | KPSS | Conclusão |
|---|---|---|
| rejeita | não rejeita | estacionária |
| não rejeita | rejeita | raiz unitária |
| rejeita | rejeita | conflito: persistência alta, quebra ou memória longa |
| não rejeita | não rejeita | inconclusivo |

- **ADF e KPSS decidem o $d$, nunca o $D$.** A sazonalidade se examina antes.
- **Não se compara AIC entre $d$ diferentes**: compara-se por diagnóstico e por previsão fora da amostra. É a mesma lição da Q1 c).

A [prova gêmea](substitutiva.md) usa esses números na Q4.

## 5. A correção do professor em sala

Pelas anotações de um colega e pela foto do quadro. É o que mais se aproxima da rubrica dele, e confirma as seções acima.

### Q4 a), a resposta do quadro

**Por que entram as defasagens $\Delta y_{t-i}$:**
1. as tabelas de Dickey-Fuller ($\tau$ e $\phi$) foram construídas supondo $\varepsilon_t\sim RB$;
2. se $y_t$ é um AR de ordem maior que 1, toda a dinâmica não modelada fica no $\varepsilon_t$, que sai autocorrelacionado;
3. as defasagens $\sum\beta_i\Delta y_{t-i}$ absorvem essa dinâmica e devolvem $\varepsilon_t\sim RB$, o que se confere com o **Ljung-Box**.

**Consequência de omiti-las:**
1. $\varepsilon_t$ autocorrelacionado;
2. a estatística $\tau$ deixa de seguir a distribuição tabelada de Dickey-Fuller;
3. a inferência sobre $\gamma$ fica invalidada.

São seis frases curtas, três e três. Decore nessa ordem: é a resposta de 0,75 a 1 ponto que ficou em branco. A referência anotada é a AU04, p. 23.

### Q4 b)

O ponto de chegada anotado: $\gamma=0$ e $a_0\ne0$, sem tendência determinística e **com** a constante. É a tabela da seção 3.

### Q1 a) e b)

O esquema do quadro: I identificação ($p,d,q$ e $P,D,Q$), II estimação, III diagnóstico, IV previsão. Os testes do item b):

| Teste | Etapa | $H_0$ |
|---|---|---|
| a) raiz unitária, ADF | identificação | a série tem raiz unitária |
| b) autocorrelação, Ljung-Box | diagnóstico | resíduos sem autocorrelação |
| c) normalidade, Jarque-Bera | diagnóstico | resíduos normais |
| d) heterocedasticidade, ARCH | diagnóstico | resíduos homocedásticos |

### Q2 b)

Pedia $\gamma_1$, $\gamma_2$ e $\gamma_3$. As linhas anotadas batem com a seção 3:
- $E(\varepsilon_{t-1}y_{t-1})=\sigma^2$ e $E(\varepsilon_{t-2}y_{t-1})=0{,}8\sigma^2-0{,}3\sigma^2=0{,}5\sigma^2$;
- $\gamma_1=0{,}8\gamma_0-0{,}3\sigma^2-0{,}05\sigma^2$, com o $0{,}05$ vindo de $0{,}1\times0{,}5$;
- $\gamma_k=0{,}8\gamma_{k-1}$ para $k\ge3$.

> [!WARNING]
> **Um sinal para conferir nas anotações**
> Na folha do colega, $\gamma_2$ parece estar como $0{,}8\gamma_1+0{,}1\sigma^2$. O certo é **menos**: $\gamma_2=0{,}8\gamma_1-0{,}1\sigma^2=0{,}58\sigma^2$, porque o termo é $-0{,}1\,E(\varepsilon_{t-2}y_{t-2})=-0{,}1\sigma^2$.

### Q3

Igual à seção 3: $\gamma_x(0)=4/3$ pela equação $\gamma_x(0)=0{,}25\gamma_x(0)+1$; $\gamma_z(0)=\gamma_x(0)+4$; $\gamma_z(k)=\gamma_x(k)$ para $k\ge1$, porque os termos cruzados zeram e $E(v_tv_{t-k})=0$. No b), as três condições, com $E(z_t)=0$ saindo de $\mu_x=0{,}5\mu_x$.

## 6. O que uma prova nota 7 mostra da rubrica

Pela folha corrigida de um colega que tirou 7, com as notas por item nas margens. Dá para ler os pesos da Q1 e da Q4, que são as duas questões em que mais perdi.

| Item | Nota do colega | O que ele escreveu | A minha nota |
|---|---|---|---|
| Q1 a) | 0,5 | um parágrafo: olhar a série, testar a estacionariedade, diferenciar, FAC e FACP, sazonalidade, selecionar modelos, análise dos resíduos | 0,4 |
| Q1 b) | 0,75 | **uma tabela** com três colunas (teste, $H_0$, $H_1$) e seis linhas: ADF, PP, KPSS, Ljung-Box, Jarque-Bera, Breusch-Pagan; embaixo, uma frase de objetivo para cada grupo | 0 |
| Q1 c) | 0,75 | SARIMA$(1,1,1)(1,0,0)_{12}$, justificado pela raiz unitária ($d=1$) e pelo componente sazonal | 0,2 |
| Q1 d) | 0,1 | só $\phi(B)\Phi(B)(1-B)y_t=\theta(B)a_t$; o professor anotou "Definir…" | 0 |
| Q4 a) | 0,75 | três linhas: as defasagens controlam a autocorrelação; omitir prejudica a estatística do teste, porque a dinâmica vai para o erro | 0 |
| Q4 b) | 1,5 | ADF III não rejeita a raiz unitária nem $\gamma=a_2=0$; ADF II não rejeita a raiz unitária e rejeita $\gamma=a_0=0$; modelo com constante e sem tendência | 0 |

**O que se tira daí:**
- **Os pesos da Q1** parecem ser 0,5; 0,75; 0,75 e 0,5. Os itens b) e c) valem 1,5 juntos: são a tabela de testes e o filtro pelo enunciado.
- **O b) se responde com uma tabela.** Teste, $H_0$, $H_1$, e uma linha de objetivo. Seis linhas curtas valeram o item inteiro.
- **O d) exige os polinômios escritos por extenso.** A forma compacta valeu 0,1 de 0,5. Escreva $(1-\phi_1B)(1-\Phi_1B^{12})(1-B)y_t=(1+\theta_1B)a_t$ e depois expanda.
- **Na Q4, respostas curtas e diretas pontuam.** O a) de três linhas valeu 0,75; as seis frases do quadro (seção 5) cobrem o que faltou.
- **No b), o professor cobrou a justificativa da constante**: anotou "E por que tem constante?". A resposta é a linha do $\phi_1$: $5{,}80\gt4{,}71$ rejeita $a_0=\gamma=0$, logo a constante fica. Escreva essa frase.

Os pesos são inferidos das margens de uma única prova: os do a) e do b) da Q4 podem ser 1,0 e 1,5, mas não dá para ter certeza.

<!-- conferência numérica
| chave_R | nota |
|---|---|
| pv_p1_q2_aux1 | 0,5 |
| pv_p1_q2_aux2 | 0,3 |
| pv_p1_q2_c0 | 0,82 |
| pv_p1_q2_c1 | -0,35 |
| pv_p1_q2_g0 | 1,5 |
| pv_p1_q2_g1 | 0,85 |
| pv_p1_q2_g2 | 0,58 |
| pv_p1_err_g0 | 1,722 |
| pv_p1_err_g1 | 1,078 |
| pv_p1_err_g2 | 0,762 |
| pv_p1_q3_gx0 | 1,3333 |
| pv_p1_q3_gz0 | 5,3333 |
-->
