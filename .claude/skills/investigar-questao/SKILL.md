---
name: investigar-questao
description: Abre ou continua o caderno de investigação (Quarto com R, didático, texto e chunks) de uma questão de lista de séries temporais, por exemplo "investigar A.2" ou "vamos olhar a B.1". Localiza as fontes, lista as escolhas que a questão exige, roda as alternativas lado a lado e registra a evidência sem decidir pelo usuário. Use sempre que o usuário quiser estudar, esmiuçar ou decidir algo de uma questão da Lista 02 (ou de listas seguintes).
---

# investigar-questao

Objetivo: dar ao usuário o que ele precisa para decidir bem. **Quem decide é ele.** O caderno mostra alternativas e consequências; não escolhe.

## Antes de escrever

1. Leia `lista02/investigacao/README.md`, `ESTILO_R.md`, `DECISOES.md` e `FONTES.md`.
2. Se `materiais/_txt/` estiver vazio, use a skill `ingerir-material`.
3. Leia o enunciado da questão em `materiais/_txt/LST02.txt` e as páginas apontadas em `FONTES.md`. Procure o que faltar com `Rscript scripts/buscar_material.R "<termo>"`. Corrija o `FONTES.md` se alguma página estiver errada.
4. Leia os cadernos das questões anteriores: decisões abertas lá condicionam esta.

## O caderno

Copie `lista02/investigacao/_modelo.qmd` para `<questão>_<assunto>.qmd` (Quarto, motor knitr; a pele e as opções vêm de `_quarto.yml`, `kepano.scss` e `_tema.R`) e preencha as seções na ordem:

1. **O que a questão pede**, com as suas palavras (não copie o enunciado).
   Em seguida, **a economia por trás**: o mecanismo macroeconômico em jogo e o que cada resultado possível significaria.
2. **Onde está no material**: tabela id, página, o que se usa de lá.
3. **O que precisa ser decidido**: uma linha por decisão, com o ID de `DECISOES.md`. Crie IDs novos se aparecerem escolhas que não estavam no registro.
4. **Dados e gráficos**.
5. **Uma seção por decisão**: primeiro a chamada canônica por extenso para um caso, com o `summary()` do pacote e a leitura dele; depois as alternativas lado a lado em uma tabela montada em R. Diga de onde vem cada alternativa (script de aula, Pfaff, PSS).
6. **Quadro da evidência**: o que muda e o que não muda entre as alternativas.
7. **Em aberto**: para cada decisão, as opções, o que pesa a favor de cada uma e o que ela altera nas questões seguintes.
8. **Itens conceituais** da questão: resposta fundamentada nas fontes; estes não dependem de escolha.

## Regras

- Código no estilo de `ESTILO_R.md` (skill `estilo-r-series`).
- A entrega pedida é código comentado mais texto discursivo. O texto da resposta de cada item vai em `::: {.resposta}`; se depender de decisão aberta, `::: {.resposta .pendente}`, dizendo o que já é firme e de quais decisões depende.
- H0, H1 e regra de decisão em `::: {.hipoteses}` antes de cada teste.
- Boas práticas de markdown do `README.md` da pasta: uma frase por linha, rótulos `fig-`/`tbl-`/`sec-`, referências cruzadas, legendas nas opções do chunk.
- Tom de macroeconomia: leia cada estatística também como afirmação econômica.
- Todo número do texto vem de R em linha. Depois de renderizar, releia o HTML e olhe uma captura de tela: a frase tem de bater com a tabela e as figuras não podem cortar rótulos.
- Quando as alternativas divergem, diga isso com clareza; não escolha a que "dá certo".
- Decisões dependentes de outra ainda aberta: mostre o resultado sob cada ramo relevante, ou diga que fica pendente.
- Cite por id e página do PDF. Nada de trecho copiado de slide, lista, livro ou artigo.
- Convenções de `CONVENCOES.md`.

## Ao terminar

1. Renderize: `quarto render lista02/investigacao/<arquivo>.qmd` (se faltar o Quarto no ambiente, instale o pacote `.deb` da página de releases do quarto-cli).
2. Atualize em `DECISOES.md` a coluna "Evidência" (seção do caderno). O estado continua `aberta`.
3. `Rscript scripts/lint_repo.R`.
4. Apresente ao usuário as decisões da questão como perguntas, com as opções. Só mude um estado para `fechada` depois da resposta dele, registrando data e motivo.
