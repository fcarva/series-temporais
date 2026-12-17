---
name: ingerir-material
description: Ingere material novo do curso de séries temporais (PDF de aula, lista, artigo, livro, script .R do professor) para materiais/ com nome canônico e texto pesquisável por página, e atualiza o índice. Use quando o usuário enviar ou mencionar material novo, ou quando materiais/_txt estiver vazio em uma sessão nova.
---

# ingerir-material

O material de terceiros nunca entra no git (`materiais/` é ignorado; o repositório é público). O que se versiona é só o manifesto, o índice e as nossas notas.

1. Para cada arquivo novo, acrescente uma linha a `scripts/materiais_manifesto.tsv`: `id`, `destino` (dentro de `materiais/`), `padrao` (expressão regular que casa com o nome do arquivo recebido) e `descricao`. IDs curtos e estáveis: `AU07`, `LST03`, sobrenome do autor para artigos e livros, `RS-<tema>` para scripts.
2. Rode `Rscript scripts/ingerir_materiais.R <pasta de origem>`. Ele copia com o nome canônico e extrai o texto para `materiais/_txt/<id>.txt` (uma página do PDF por bloco). Confira a lista "Sem linha no manifesto".
3. Confira a extração: `Rscript scripts/buscar_material.R --pagina <id> 1`. Se o PDF for imagem (texto vazio), avise o usuário em vez de seguir.
4. Atualize `MATERIAIS_INDEX.md` com o id, o caminho e a descrição.
5. Se o material tratar de uma lista em andamento, acrescente as páginas relevantes ao `FONTES.md` daquela lista (por exemplo `lista02/investigacao/FONTES.md`), sempre com a página do arquivo PDF conferida pela busca.

Nunca copie trechos do material para arquivos versionados: parafraseie e cite por id e página.
