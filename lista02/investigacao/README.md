---
aliases: [Lista 02 - harness de investigação]
tags: [lista02, harness]
---

# Lista 02: harness de investigação

A pasta `lista02/` tem duas camadas:

| Camada | Onde | Papel |
|---|---|---|
| Primeira passada | `lista02/parte_*.R`, `relatorio_lista02.Rmd` | Resolução completa já feita. É **provisória**: as escolhas dela ainda não foram confirmadas. |
| Investigação | `lista02/investigacao/` | Um caderno Quarto (`.qmd`, motor knitr) por questão, que põe as alternativas lado a lado **sem decidir**. |

A resolução final só será reescrita depois que as decisões de `DECISOES.md` forem fechadas.

## O fluxo

```
materiais (PDF, .R)                              fora do git
   │  Rscript scripts/ingerir_materiais.R <pasta>
   ▼
materiais/<tipo>/<nome canônico>  +  materiais/_txt/<ID>.txt
   │  Rscript scripts/buscar_material.R "<termo>" [--id ...]
   ▼
FONTES.md        questão -> fonte (ID, página do PDF)
   │
   ▼
<questão>.qmd    caderno Quarto (texto + chunks de R), a partir de _modelo.qmd
   │
   ▼
DECISOES.md      opções, evidência e estado de cada decisão (aberta -> fechada por você)
   │
   ▼
resolução final  reescrita no estilo de ESTILO_R.md, só com decisões fechadas
```

## Arquivos

| Arquivo | Conteúdo |
|---|---|
| `FONTES.md` | Onde cada questão é tratada no material (ID e página do PDF). |
| `DECISOES.md` | Registro das decisões. Todas começam **abertas**. |
| `ESTILO_R.md` | Como o código R deve parecer: linear, direto, no padrão dos scripts de aula e do Pfaff. |
| `_quarto.yml` | Configuração comum dos cadernos (HTML autocontido, pt-BR, sumário). |
| `kepano.scss` | Pele: fundo de papel, tipografia limpa e acentos pastel (paleta Flexoki, no espírito do tema Minimal de kepano). |
| `_tema.R` | As mesmas cores nos gráficos do R, e a função `mermaid()` para os diagramas de cadeia lógica (texto mermaid com `{{código R}}` resolvido na hora, em chunk com `results: asis`). |
| `_modelo.qmd` | Esqueleto de um caderno de investigação. |
| `00_contexto_do_problema.qmd` | Contexto antes de estimar: de onde parte a literatura, a equação de salários, o Reino Unido de 1970 a 1997, a ponte das aulas (exogeneidade, ARDL, ECM, cointegração), os autores, a Parte B e o que cada questão pergunta. Ler primeiro. |
| `A0_economia_do_artigo.qmd` | Leitura econômica de PSS: a barganha, a cunha, a cadeia do choque ao equilíbrio e o que a economia diz sobre cada decisão. Ler antes dos demais. |
| `A0b_cunha_do_zero.qmd` | A cunha fiscal sem pré-requisito de macroeconomia: a palavra, o contracheque, os dois preços, quem paga, e a ponte até a variável `Wedge` e o coeficiente dela. Com diagramas. |
| `A0c_variaveis_do_zero.qmd` | Todas as variáveis da lista na mesma economia de brinquedo (a padaria): salário real, produtividade, desemprego, sindicatos, cunha, políticas de rendas, o ajuste, e o sistema canadense com o emprego. Uma história, uma conta e um diagrama por variável. |
| `A0d_taxa_natural_do_zero.qmd` | Os fios da macroeconomia por trás da lista: curva de Phillips, a crítica de Friedman e Phelps, taxa natural, o que a move, histerese, e um mapa ligando cada ideia à questão em que aparece. Com simulações e diagramas. |
| `A0e_testes_e_modelos_do_zero.qmd` | Cada teste e modelo da lista como uma pergunta em português: raiz unitária, regressão espúria, cointegração, ARDL, teste de limites, correção de erros, exogeneidade fraca, VAR, Johansen, VECM, Granger, SVAR, resposta ao impulso e decomposição da variância. |
| `A0f_duas_curvas_do_zero.qmd` | Curva de Phillips (velocidade) contra curva de salários (nível), e quatro pontos pouco óbvios vistos na Parte A e na Parte B: onde mora o coeficiente do desemprego, o papel da produtividade e da tendência, a simetria do modelo, e o que cada método resolve ou supõe sobre a causalidade reversa. |
| `B0_var_vecm_svar_do_zero.qmd` | Os três modelos da Parte B como três jeitos de olhar o mesmo sistema: o que cada um pergunta, entrega e supõe, com os pontos pouco óbvios de cada um (coeficientes ilegíveis do VAR, normalização do vetor, choques permanentes no VECM, ordem não testável no SVAR). Ler antes de B.1. |
| `A1_ordem_integracao.qmd` | Questão A.1: ordem de integração. |
| `A1_ordem_integracao.R` | O código da A.1 sem o texto, para rodar sozinho no R (só `ARDL`, `zoo`, `urca`): um bloco por decisão, D-A1.1 a D-A1.7. |
| `A2_especificacao_ardl.R` | O código da A.2 sem o texto (`ARDL`, `zoo`, `lmtest`, `tseries`, `strucchange`, `sandwich`): rota de PSS, candidatos do AIC e do BIC, tendência, diagnóstico e erros robustos. Roda em menos de um minuto; `busca_completa <- TRUE` refaz a busca nos 14.406 modelos. |
| `A3_bounds_test.R` | O código da A.3 sem o texto (`ARDL`, `zoo`): UECM, teste dos limites nos casos III, IV e V para o modelo principal e o de robustez, e a tabela II de PSS, com valores críticos assintóticos. |
| `A4_longo_prazo.R` | O código da A.4 sem o texto (`ARDL`, `zoo`, `sandwich`): multiplicadores de longo prazo com erro-padrão usual e robusto, elasticidade unitária da produtividade, RECM, meia-vida e a robustez sem `Union`. |
| `A5_exogeneidade_fraca.R` | O código da A.5 sem o texto (`ARDL`, `zoo`, `dynlm`, `lmtest`, `sandwich`, `vars`): termo de correção de erros, equações marginais dos quatro regressores para k de 1 a 5, com erro-padrão usual, de White e de Newey-West. |
| `B1_especificacao.R` | O código da B.1 sem o texto (`vars`, `urca`): ADF do script de aula, outras defasagens e KPSS, `VARselect`, testes de autocorrelação, Johansen (traço e máximo autovalor), grade de K, termo determinístico e `spec`, VAR(p) com raízes e diagnósticos. |
| `A2_especificacao_ardl.qmd` | Questão A.2: especificação do ARDL. A busca completa leva cerca de 20 minutos na primeira renderização; depois fica em cache. |
| `A3_bounds_test.qmd` | Questão A.3: *bounds test*, casos III, IV e V, para os dois candidatos da A.2. |
| `A4_longo_prazo.qmd` | Questão A.4: multiplicadores de longo prazo, elasticidade unitária e velocidade de ajuste. |
| `A5_exogeneidade_fraca.qmd` | Questão A.5: equações marginais e exogeneidade fraca. |
| Cadernos `B1` a `B5` | Seguem passo a passo os scripts de aula (`codigos_VECM.R`, `codigos_VAR.R`, `codigos_SVAR.R`): mesmas chamadas, nomes de objeto e ordem. Cada um abre com a tabela "O roteiro do script"; o que vai além fica em seções "Além do script". |
| `B1_especificacao.qmd` | Questão B.1: ordem de integração, Johansen, VAR(p), autovalores e resíduos. |
| `B2_vecm_granger.qmd` | Questão B.2: VECM, β, α e causalidade de Granger de curto e de longo prazo. |
| `B3_identificacao_recursiva.qmd` | Questão B.3: SVAR recursivo na notação da lista e as três matrizes de covariância. |
| `B4_impulso_resposta.qmd` | Questão B.4: respostas estruturais com *bootstrap*; VAR em nível e VECM. |
| `B5_fevd_ordenacao.qmd` | Questão B.5: decomposição da variância e ordenações alternativas. |
| `D0_decisoes_explicadas.qmd` | As 32 decisões de `DECISOES.md`, uma ficha por decisão: o que se decide, por que a escolha existe, as opções, o que os dados dizem, os detalhes que mostram domínio e o que ela arrasta. Não fecha nenhuma. |
| `C1_caminhos.qmd` | Caderno de estudo: o que AIC ou BIC (Parte A) e VAR em nível, VECM ou VAR em diferenças (Parte B) mudam na teoria, nas estimativas e na previsão fora da amostra. |
| `C2_leitura_dos_resultados.qmd` | Documento narrativo, com o código oculto: o que cada coeficiente diz, em que equação mora, em que unidade está e para que serve, nas duas partes, com frases-modelo para a resposta discursiva. Cada mecanismo tem a cadeia lógica em texto e, os principais, em diagrama. |
| `montar_pdf.js` | Junta os cadernos renderizados em `lista02_cadernos.pdf` (`node montar_pdf.js`). |
| `lista02_cadernos.pdf` | Os cadernos em um único PDF, para leitura. |

## Comandos

```bash
Rscript scripts/ingerir_materiais.R <pasta com os PDFs e scripts>
```

```bash
Rscript scripts/buscar_material.R "weakly exogenous" --id PSS,PFAFF
```

```bash
Rscript scripts/buscar_material.R --pagina PFAFF 75
```

```bash
quarto render lista02/investigacao/A1_ordem_integracao.qmd
```

## O que o professor pede e como o caderno entrega

A lista pede **código comentado** e **um texto com as respostas discursivas** (LST02 p.1). Cada caderno já separa as duas coisas:

| Pedido | No caderno | Como extrair |
|---|---|---|
| Código comentado | os chunks de R, com H0, H1 e regra de decisão antes de cada teste | `Rscript -e 'knitr::purl("<arquivo>.qmd", documentation = 1)'` gera o `.R` |
| Respostas discursivas | os blocos `::: {.resposta}` (roxos); os que dependem de decisão aberta levam `.pendente` (cinza) | ficam no HTML renderizado |

Quando as decisões forem fechadas, os blocos pendentes viram respostas e a entrega é o HTML (ou PDF) mais o `.R` extraído.

## Boas práticas de escrita nos `.qmd`

- Um título `##` por seção, em frase curta; identificador `{#sec-...}` quando a seção for citada.
- Uma frase por linha no fonte: facilita o diff e a revisão.
- Figuras e tabelas com rótulo (`fig-`, `tbl-`) e legenda nas opções do chunk (`#| fig-cap:`, `#| tbl-cap:`); no texto, referência cruzada com `@fig-...` e `@tbl-...`.
- Opções de chunk no formato `#| chave: valor`, com `label` em todo chunk.
- Blocos semânticos em vez de negrito solto: `.hipoteses` para H0/H1, `callout-tip` para "como ler", `callout-important` para avisos, `.resposta` para o texto da entrega.
- Tom: cada resultado estatístico é lido também como afirmação macroeconômica (tendência comum, taxa natural contra histerese, choques permanentes).

## Skills (`.claude/skills/`)

| Skill | Quando usar |
|---|---|
| `ingerir-material` | Chegou PDF ou script novo do curso. |
| `investigar-questao` | Abrir ou continuar o caderno de uma questão. |
| `estilo-r-series` | Escrever ou revisar código R de séries temporais. |
