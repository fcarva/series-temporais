---
title: "Lista 02 — ARDL, VAR, VECM e SVAR"
disciplina: Econometria II (PPGEco/UFES)
professor: Guilherme Pereira
periodo: 2026
status: rascunho
tags:
  - series-temporais
  - mestrado/ppgeco
  - trabalho
aliases:
  - Lista 02 — ARDL, VAR, VECM e SVAR
---

# Lista 02: ARDL, VAR, VECM e SVAR

> [!WARNING]
> Esta resolução é uma **primeira passada, provisória**. As escolhas dela (critério de informação, defasagens, termos determinísticos, posto de cointegração) ainda não foram confirmadas. A revisão, questão por questão e sem decisões tomadas, está em [investigacao/](investigacao/README.md); o registro das escolhas, em [investigacao/DECISOES.md](investigacao/DECISOES.md).

## Script único de entrega

[lista02_ardl_var_svar.R](lista02_ardl_var_svar.R) resolve as duas partes em um arquivo só, no formato da Lista 01: roda de cima para baixo, bloco a bloco, com PERGUNTA, HIPÓTESES e LEITURA em cada passo. A Parte A segue o roteiro de Pesaran, Shin e Smith (2001, seção 5), replicado em R por Natsiopoulos e Tzeremes (2022); a Parte B segue Pfaff (2008) e os scripts de aula.

Todas as escolhas que a lista manda justificar ficam no bloco `Escolhas`, no topo do arquivo. Os valores atuais são os do artigo e do material (AIC, ordem máxima 6, caso III; K = 3, tendência restrita, r = 1) e servem de ponto de partida: as decisões continuam abertas em [investigacao/DECISOES.md](investigacao/DECISOES.md). Com `BUSCA_COMPLETA <- TRUE` a grade do `auto_ardl()` leva cerca de dez minutos; com `FALSE`, o script roda em menos de um minuto.

O contexto do problema, para ler antes de estimar, está em [investigacao/00_contexto_do_problema.qmd](investigacao/00_contexto_do_problema.qmd).
A interpretação por extenso dos resultados está em [investigacao/C2_leitura_dos_resultados.qmd](investigacao/C2_leitura_dos_resultados.qmd).
A leitura econômica que sustenta as escolhas está em [investigacao/A0_economia_do_artigo.qmd](investigacao/A0_economia_do_artigo.qmd).

## Primeira passada

Resolução da Lista 02 (`LST02`): o código comentado e o texto com as respostas discursivas. Os dados vêm de pacotes do R, como pede o enunciado.

| Parte | Dados | Questões | Script |
|---|---|---|---|
| A. ARDL e *bounds test* | `ARDL::PSS2001`, salários do Reino Unido, 1970T1–1997T4 | A.1 a A.5 | [parte_a_ardl.R](parte_a_ardl.R) |
| B. VAR, VECM e SVAR | `vars::Canada`, mercado de trabalho, 1980T1–2000T4 | B.1 a B.5 | [parte_b_var_vecm_svar.R](parte_b_var_vecm_svar.R) |

O texto está em [relatorio_lista02.Rmd](relatorio_lista02.Rmd), que gera `relatorio_lista02.pdf`. Nenhum número do relatório é digitado: todos são lidos de `saidas/`, gravado pelos scripts.

## Como rodar

```bash
Rscript lista02/rodar_tudo.R            # as duas partes + relatorio_lista02.pdf
Rscript lista02/rodar_tudo.R --sem-pdf  # só os scripts
```

Cada script também roda sozinho, bloco a bloco no RStudio ou com `Rscript`. Os pacotes que faltarem são instalados por [00_configuracao.R](00_configuracao.R): `ARDL`, `vars`, `urca`, `dynlm`, `lmtest`, `sandwich`, `strucchange`, `tseries` e `car`. Para o PDF é preciso `rmarkdown`, `kableExtra` e LaTeX com LuaLaTeX.

> [!NOTE]
> **A busca completa do `auto_ardl` é lenta**
> A busca sobre os 14.406 modelos com `auto_ardl(grid = TRUE)` leva cerca de dez minutos. O resultado fica em `saidas/tabelas/a2_auto_ardl_grid.csv` e é reaproveitado nas execuções seguintes. Para refazê-la: `Rscript lista02/parte_a_ardl.R --refazer-grade`. O script também faz a mesma busca com um laço próprio, em poucos segundos, e confere que as duas coincidem.

## As escolhas e por quê

O enunciado não fixa testes, defasagens, critérios, termos determinísticos, replicações nem horizontes. As escolhas estão no cabeçalho de cada script e justificadas no relatório.

| Escolha | Parte A | Parte B |
|---|---|---|
| Raiz unitária | ADF (BIC, máximo de Schwert), PP e KPSS, no nível e na diferença | os mesmos |
| Amostra | fixa em 1972T1–1997T4, como em PSS | 1980T1–2000T4 |
| Defasagens | ordem máxima 6, BIC: ARDL(4,0,0,4,2) | $p = 3$: a menor ordem sem autocorrelação nos resíduos |
| Determinísticos | constante irrestrita (caso 3); caso 5 como checagem | constante irrestrita e tendência restrita à relação de cointegração |
| Referência | ARDL(6,0,5,4,5) e a Tabela II de PSS (2001), replicada | Pfaff (2008) e os scripts de aula |
| Bootstrap e horizonte | — | 1.000 replicações, IC de 95%, 40 trimestres |

## Resultados em poucas linhas

**Parte A.**

1. `w` e `Prod` são I(1). `Wedge` fica na fronteira entre I(0) e I(1). `Union` é constante de 1981 em diante e `UR` tem um salto em 1972T3, o que distorce os testes dessas duas séries.
2. A busca completa escolhe o ARDL(4,0,0,4,2) pelo BIC e o ARDL(6,0,5,4,5), o de PSS, pelo AIC. A busca heurística com AIC para num ótimo local. O modelo do BIC não tem autocorrelação nem falha de normalidade, mas tem heterocedasticidade.
3. No *bounds test*, o $F$ rejeita a ausência de relação de nível a 5% e o $t$ é inconclusivo. No modelo de PSS, os dois rejeitam: a conclusão depende das defasagens, como na Tabela II do artigo.
4. A elasticidade do salário em relação à produtividade não difere de um. O coeficiente de ajuste é $-0{,}16$, com meia-vida de cerca de 4 trimestres.
5. A cunha reage ao desequilíbrio: não é fracamente exógena. A equação única fica comprometida, e o caminho é um VECM.

**Parte B.**

1. As quatro séries são tratadas como I(1). Johansen indica $r = 1$ pelo traço e pelo autovalor máximo. O VAR(3) é estável, com maior módulo de 0,96, e os resíduos passam em todos os testes.
2. Só o salário real corrige o desequilíbrio com folga; o emprego, no limite. O emprego causa o desemprego no curto prazo; a produtividade causa o salário no longo prazo.
3. Com a ordenação (prod, e, U, rw), o único efeito contemporâneo significativo é o do emprego sobre o desemprego: 1% a mais de emprego reduz a taxa em 0,6 ponto percentual no trimestre.
4. O desemprego cai de imediato com o choque de emprego e, com um a dois anos de defasagem, com o de produtividade.
5. No longo prazo, produtividade e salário explicam cerca de 60% da variância do desemprego. A divisão entre choque de emprego e choque de desemprego depende da ordenação; a soma dos dois, não.

## Arquivos

| Arquivo | Conteúdo |
|---|---|
| [00_configuracao.R](00_configuracao.R) | pacotes, caminhos, semente e os testes de raiz unitária usados nas duas partes |
| [parte_a_ardl.R](parte_a_ardl.R) | Questões A.1 a A.5 |
| [parte_b_var_vecm_svar.R](parte_b_var_vecm_svar.R) | Questões B.1 a B.5 |
| [rodar_tudo.R](rodar_tudo.R) | roda tudo, grava o `sessionInfo` e gera o PDF |
| [relatorio_lista02.Rmd](relatorio_lista02.Rmd) | o texto com as respostas |
| `saidas/` | tabelas em CSV, figuras em PNG e `sessionInfo.txt` |
