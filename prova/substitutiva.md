---
title: "Substitutiva (09/12) — plano de quatro dias e a prova gêmea da P1"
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
  - Substitutiva — plano e prova gêmea
---

# Substitutiva de 09/12: o plano e a prova gêmea

A substitutiva sai **da P1 de 05/11**. Então o treino é um só: refazer a P1 até sair sem consulta, e depois fazer a mesma prova com números trocados. A [correção definitiva](correcao_p1.md) mostra onde cada ponto foi perdido; o [gabarito da gêmea](substitutiva_gabarito.md) tem a rubrica.

> [!NOTE]
> **Os três temas anotados no caderno**
> "Aut., Raiz, Eq. de modelo." A minha leitura: **autocovariância** (Q2 b e Q3 a), **raízes** (as dos polinômios, na Q2 a, e a raiz unitária, na Q4) e **equação do modelo** (Q1 d). Os três moldes estão na seção 2.

## 1. De onde vêm os 6 pontos

| Prioridade | Item | Pontos em jogo | O que falta | Tempo de treino |
|---|---|---|---|---|
| 1 | Q4 a) e b) | 2,5 | escrever a resposta: as seis frases do quadro ([correção, seção 5](correcao_p1.md)) e a tabela dos passos com $H_0$ | 40 min |
| 2 | Q3 a) e b) | 2,1 | terminar em números e listar as três condições de $z_t$ | 40 min |
| 3 | Q1 c) e d) | 1,25 | filtrar pelo enunciado antes do AIC; o molde do SARIMA | 1 h |
| 4 | Q1 a) e b) | 0,65 | quatro etapas com a volta; quatro testes com $H_0$ e $H_1$ | 30 min |
| 5 | Q2 b) | 0,5 | a coluna dos três auxiliares | 30 min |

As três primeiras linhas valem 5,85 pontos e não pedem conta nova.

## 2. Os três moldes

### Molde 1: autocovariância do ARMA (Q2 b)

1. Escreva a coluna dos auxiliares, cada um a partir do anterior: $E(y_t\varepsilon_t)$, $E(y_t\varepsilon_{t-1})$, $E(y_t\varepsilon_{t-2})$.
2. Multiplique a equação por $y_t$ e tire a esperança: equação de $\gamma_0$.
3. Multiplique por $y_{t-1}$: equação de $\gamma_1$. Regra: choque **mais novo** que o $y$ dá zero; choque **da mesma data ou mais velho** puxa um auxiliar.
4. Resolva o sistema; depois $\gamma_2$, e $\gamma_k=\phi\gamma_{k-1}$ para $k\gt q$.
5. O $\sigma^2$ fica em todas as linhas.

Para a soma de processos (Q3 a): quatro termos, os cruzados zeram **citando a hipótese**, o coeficiente entra ao quadrado, e termina em números.

### Molde 2: raízes

- **Dos polinômios:** $\phi(z)=0$ fora do círculo, estacionário; $\theta(z)=0$ fora do círculo, invertível. Passe para $az^2+bz+c=0$ antes do Bhaskara e confira com a fatoração.
- **Raiz unitária:** a cadeia III, II, I. O $\tau$ rejeita **abaixo** do crítico; o $\phi$ rejeita **acima**.

| Passo | Se rejeita | Se não rejeita |
|---|---|---|
| $\tau_3$ | estacionária em torno de tendência; para | olha o $\phi_3$ |
| $\phi_3$ | a tendência fica; testa $\gamma$ na normal | sai a tendência; vai ao modelo II |
| $\tau_2$ | estacionária em torno da média, $d=0$; para | olha o $\phi_1$ |
| $\phi_1$ | passeio **com** drift | passeio **sem** drift; modelo I |

### Molde 3: equação do modelo (Q1 d)

$$
\phi(L)\,\Phi(L^s)\,(1-L)^d(1-L^s)^D\,y_t=\theta(L)\,\Theta(L^s)\,\varepsilon_t
$$

1. Leia $(p,d,q)(P,D,Q)_s$ e escreva um fator por letra não nula: AR e diferenças à esquerda, MA à direita.
2. Multiplique os fatores de cada lado.
3. Isole $y_t$: o que passa para a direita troca de sinal.

## 3. O plano, de sábado a quarta

| Dia | O que fazer | Fecha quando |
|---|---|---|
| sáb, 05/12 | ler a [correção](correcao_p1.md); refazer a **Q4** e a **Q3** da P1 no papel, sem consulta | a folha tem a tabela dos passos e os números $4/3$ e $16/3$ |
| dom, 06/12 | refazer a **Q2 b)** com a coluna dos auxiliares e a **Q1** inteira; conferir com a [resolução](p1_resolucao.md) | $\gamma_0=1{,}5\sigma^2$ e o modelo $(1,1,1)(1,0,0)_{12}$ saem sem olhar |
| seg, 07/12 | a **prova gêmea** abaixo, em 1h50, cronometrada; corrigir pela rubrica e lançar no [log](log_erros.md) | nota pela rubrica |
| ter, 08/12 | refazer só os itens errados da gêmea; reler a seção 4 da correção (aula do café); a P1 original de novo, em 1 hora | P1 original inteira sem consulta |
| todo dia | 15 minutos de [definição e interpretação](interpretacao.md#5-como-treinar-interpretação-15-minutos-por-dia) | cinco definições em voz alta e três frases de sentido |
| qua, 09/12 | de manhã, só os três moldes e a tabela de decisão; nada de questão nova | — |

A data de 09/12 é a que entendi da sua mensagem; se a prova for em outro dia, o plano desliza junto.

## 4. A prova gêmea

Quatro questões, 10 pontos, 1h50, sem consulta. A estrutura é a da P1; os números e os desfechos mudam.

### Questão G1 (2,5): Box-Jenkins para vendas trimestrais

Uma série **trimestral** de vendas tem **raiz unitária na parte regular** e um **padrão sazonal estacionário**. O objetivo é prever os próximos trimestres.

- a) Descreva as etapas do ciclo de Box-Jenkins para esse objetivo.
- b) Cite os testes que você usaria, com $H_0$, $H_1$ e a finalidade de cada um.
- c) Escolha um dos modelos abaixo e justifique.

| Modelo | AIC |
|---|---|
| SARIMA$(2,0,0)(1,0,0)_4$ | 310 |
| SARIMA$(0,1,1)(0,0,1)_4$ | 322 |
| SARIMA$(1,1,0)(0,0,0)_4$ | 318 |
| SARIMA$(0,1,1)(0,1,1)_4$ | 305 |

- d) Escreva a equação do modelo escolhido, com os operadores e na forma expandida.

### Questão G2 (3,0): um ARMA(1,2)

Seja $y_t=0{,}5y_{t-1}+\varepsilon_t+0{,}3\varepsilon_{t-1}-0{,}1\varepsilon_{t-2}$, com $\varepsilon_t\sim RB(0,\sigma^2)$.

- a) Escreva os polinômios AR e MA, ache as raízes e diga se o processo é estacionário e invertível.
- b) Derive $\gamma_0$, $\gamma_1$, $\gamma_2$ e a regra para $k\ge3$. Dê também $\rho_1$ e $\rho_2$.

### Questão G3 (3,0): um AR(1) observado com ruído

$x_t=-0{,}5x_{t-1}+\varepsilon_t$, com $\varepsilon_t\sim RB(0,3)$. O ruído $v_t\sim RB(0;\,0{,}5)$ não se correlaciona com $\varepsilon$ em nenhuma data. Observa-se $z_t=x_t-2v_t$.

- a) Derive a função de autocovariância de $z_t$ e calcule $\gamma_z(0)$ a $\gamma_z(3)$, além de $\rho_1$ e $\rho_2$.
- b) $z_t$ é estacionário? Justifique.

### Questão G4 (2,5): Dickey-Fuller e KPSS numa série trimestral

Para uma série trimestral com $T=128$, o ADF foi estimado com duas defasagens de $\Delta y_t$, escolhidas pelo AIC:

| Modelo | Estatística | Valor | Crítico a 5% |
|---|---|---|---|
| III, constante e tendência | $\tau_3$; $\phi_3$ | $-2{,}83$; 4,29 | $-3{,}43$; 6,49 |
| II, só constante | $\tau_2$; $\phi_1$ | $-2{,}93$; 4,29 | $-2{,}88$; 4,63 |

O KPSS em nível (crítico a 5%: 0,463) deu 0,842 com 4 defasagens e 0,452 com 12.

- a) Por que a regressão inclui defasagens de $\Delta y_t$? O que acontece se forem omitidas?
- b) Percorra a cadeia sequencial, com a hipótese, a comparação e a decisão de cada passo. Há raiz unitária? Que termos determinísticos ficam? Escreva o modelo final.
- c) Qual a hipótese nula do KPSS? Leia os dois resultados junto com o ADF.
- d) A constante do modelo II é um drift? Explique.
