---
aliases: [Lista 02 - harness de investigação]
tags: [lista02, harness]
---

# Lista 02: harness de investigação

A pasta `lista02/` tem duas camadas:

| Camada | Onde | Papel |
|---|---|---|
| Primeira passada | `lista02/parte_*.R`, `relatorio_lista02.Rmd` | Resolução completa já feita. É **provisória**: as escolhas dela ainda não foram confirmadas. |
| Investigação | `lista02/investigacao/` | Um caderno R Markdown por questão, que põe as alternativas lado a lado **sem decidir**. |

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
<questão>.Rmd    caderno de investigação (texto + chunks), a partir de _modelo.Rmd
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
| `_modelo.Rmd` | Esqueleto de um caderno de investigação. |
| `A1_ordem_integracao.Rmd` | Piloto: Questão A.1. |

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
Rscript -e 'rmarkdown::render("lista02/investigacao/A1_ordem_integracao.Rmd")'
```

## Skills (`.claude/skills/`)

| Skill | Quando usar |
|---|---|
| `ingerir-material` | Chegou PDF ou script novo do curso. |
| `investigar-questao` | Abrir ou continuar o caderno de uma questão. |
| `estilo-r-series` | Escrever ou revisar código R de séries temporais. |
