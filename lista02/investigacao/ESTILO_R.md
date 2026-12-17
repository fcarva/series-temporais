---
aliases: [Lista 02 - estilo do código R]
tags: [lista02, harness, estilo]
---

# Estilo do código R (séries temporais)

A referência são os scripts de aula (RS-EG, RS-VAR, RS-VECM, RS-SVAR) e os *R Code* de PFAFF: quem lê o código deve reconhecer, linha a linha, a chamada que está no livro ou no artigo.

## Princípios

1. **Script linear.** Lê-se de cima para baixo, na ordem do raciocínio: dados, gráfico, teste, modelo, diagnóstico. Sem pular para definições em outro arquivo.
2. **Chamada direta do pacote.** `ur.df()`, `ur.kpss()`, `auto_ardl()`, `bounds_f_test()`, `VARselect()`, `VAR()`, `ca.jo()`, `cajorls()`, `SVAR()`, `irf()`, `fevd()`. Nada de função nossa embrulhando uma função do pacote.
3. **Argumentos à vista.** Toda escolha econométrica aparece como argumento nomeado na chamada (`type = "trend"`, `lags = 4`, `ecdet = "trend"`, `K = 3`, `case = 3`). Nada de padrão implícito para aquilo que a lista manda justificar.
4. **Objetos de série temporal.** `ts` com `start` e `frequency`; recortes com `window()`; diferenças com `diff()`; defasagens em regressão com `dynlm` (`L()`, `d()`).
5. **Saída do próprio pacote.** Primeiro o `summary()` do objeto, impresso como ele é. Tabela formatada só para comparar várias séries ou várias especificações, e montada a partir dos slots do objeto (`@teststat`, `@cval`), nunca digitada.
6. **Hipótese antes do teste.** Acima de cada teste, um comentário curto com H0, H1 e a regra de decisão. A leitura do resultado vai no texto do caderno, não em `cat()`.
7. **Nomes do domínio.** Objetos com o nome do que são: `pss`, `canada`, `adf_w`, `ardl_bic`, `uecm`, `vecm`, `var3`, `svar`. Variáveis com o nome do banco (`w`, `Prod`, `rw`).
8. **Gráficos base.** `plot()` de `ts`, `plot()` dos objetos `urca`/`vars`, `matplot()` quando for preciso sobrepor. As cores vêm de `_tema.R` (paleta pastel sobre fundo de papel), carregado no chunk `setup`: no código, basta `col = 1`, `col = 2`.
9. **Aleatoriedade declarada.** `set.seed()` imediatamente antes de qualquer bootstrap, com o número de replicações na chamada.

## O que sai em relação à primeira passada

| Primeira passada | Estilo novo |
|---|---|
| `00_configuracao.R` com `adf()`, `pp()`, `kpss()`, `bateria_raiz()` | chamadas `ur.*()` diretas no caderno |
| resultados gravados em `.rds` e lidos pelo relatório | o `.qmd` estima e mostra no mesmo lugar |
| `figura()` com tema e gravação em PNG | `plot()` no chunk; cores por `_tema.R` |
| `f()`, `fp()` para formatar cada número | `round()` e `knitr::kable(digits = )` |
| grade própria com `.lm.fit` | `auto_ardl(grid = TRUE)` com `cache = TRUE` no chunk |
| `stopifnot()` de conferência espalhados | uma seção "Conferência" no fim, se necessária |

## Quando uma função é aceitável

Só quando a mesma chamada se repete para várias séries **e** a repetição atrapalha a leitura. Nesse caso:

- use `sapply()` ou `lapply()` com função anônima curta, no próprio chunk;
- no máximo uma função nomeada por caderno, definida à vista, com até cinco linhas;
- mostre antes a chamada por extenso para uma série, com o `summary()` completo.

## Esqueleto de um bloco

```r
# ADF em nível, com constante e tendência
# H0: raiz unitária | H1: estacionária em torno de tendência
# Rejeita H0 se tau3 < valor crítico
adf_w <- ur.df(pss[, "w"], type = "trend", lags = 4)
summary(adf_w)
```

## No Quarto

- Um chunk faz uma coisa e tem `#| label:`; figuras e tabelas levam `fig-`/`tbl-` no rótulo e legenda em `#| fig-cap:`/`#| tbl-cap:`.
- H0, H1 e a regra de decisão vão em um bloco `::: {.hipoteses}` antes do chunk; dentro do chunk, comentários curtos dizem o que cada linha estima.
- Texto antes do chunk diz o que vai ser feito e por quê; texto depois lê o resultado, em termos estatísticos e econômicos.
- Números no texto vêm de R em linha (`` `r round(x, 2)` ``); nada digitado.
- `echo: true` sempre: o código faz parte da entrega.
- Convenções de notação do repositório (`CONVENCOES.md`): `\widehat`, `E(·)`, português.
