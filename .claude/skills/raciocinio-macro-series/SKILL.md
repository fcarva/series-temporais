---
name: raciocinio-macro-series
description: Lê um artigo ou problema de séries temporais macroeconômicas como economista antes de estimar: reconstrói a cadeia teoria → variável → propriedade temporal → especificação → teste → leitura, aprofunda um termo (por exemplo a cunha fiscal), e traduz cada decisão econométrica em aberto em um argumento econômico. Use quando o usuário pedir para "ir mais a fundo" em um artigo, entender o que um coeficiente ou choque significa, montar a cadeia lógica de um mecanismo macro, ou decidir uma especificação com base na economia do problema.
---

# raciocinio-macro-series

Objetivo: que cada escolha de especificação tenha um motivo econômico dito em uma frase. A estatística diz se o modelo é aceitável; a economia diz qual pergunta ele responde.

O exemplo trabalhado está em `lista02/investigacao/A0_economia_do_artigo.qmd` (equação de salários de PSS). Use-o como modelo de formato.

## A cadeia, na ordem

Percorra os seis elos. Só passe ao seguinte quando o anterior couber em uma frase.

1. **Pergunta econômica.** O que o autor quer saber sobre a economia, sem jargão estatístico. Ex.: existe um salário de equilíbrio, e o salário volta para ele?
2. **Teoria.** A equação estrutural e, termo a termo, o mecanismo e o sinal esperado. Anote também o que a teoria **exclui** (restrições de identificação) e o que o autor **omitiu** por conveniência.
3. **Variáveis.** Como cada série foi construída: numerador, denominador, deflator, log ou nível, ajuste sazonal, trechos interpolados ou constantes. A definição decide o sinal e a unidade do coeficiente; leia a fórmula, não o nome.
4. **Propriedades temporais.** Para cada série: tendência? choques permanentes? quebras? E o que cada resposta **afirma sobre a economia** (I(1) no desemprego é histerese; cointegração com coeficiente 1 é uma razão estável).
5. **Especificação.** Cada elemento do modelo como hipótese econômica: defasagens são tempo de reação (contratos, rodadas de negociação); tendência é crescimento não explicado; dummies são episódios; condicionar em um regressor é supor que ele não reage.
6. **Teste e leitura.** Para cada teste: H0 em palavras da economia, o que rejeitar implicaria para a política, e a magnitude em unidades naturais (por trimestre, por ponto percentual, meia-vida).

## Aprofundar um termo

Quando o usuário apontar um termo (cunha, hiato, prêmio de risco, termos de troca):

1. Escreva a **definição exata** usada na base, com a fórmula e a página da fonte.
2. Decomponha em partes e diga **quem move cada parte** (política, exterior, o próprio sistema).
3. Verifique a **convenção de sinal** somando ou subtraindo o termo da variável dependente: o que a soma mede?
4. Enumere os **casos polares** do coeficiente (0, 1, −1) e o que cada um diz sobre quem arca com o ajuste.
5. Mostre a série: quanto varia, quando, e portanto de quais episódios vem a identificação.
6. Teste os casos polares e diga quais os dados distinguem.

## Do choque ao equilíbrio

Para qualquer mecanismo, escreva a sequência: **impacto** (o que muda no período, e o que está preso por contrato ou informação) → **propagação** (quem reage em seguida, e a quê) → **ajuste** (o que fecha a distância até o equilíbrio, e a que velocidade) → **efeitos de segunda ordem** (o que o modelo de uma equação não vê).

Depois meça com o modelo: multiplicadores de impacto, acumulados e de longo prazo; fração do efeito realizada em 1, 2 e 5 anos; resposta ao impulso em um sistema. Diga onde a medida confirma a narrativa e onde não.

## Da economia à decisão

Para cada decisão aberta, uma linha com: o que o artigo fez (com página), o argumento econômico, o que se perde com a alternativa. Regras:

- Um critério estatístico que elimina um canal previsto pela teoria (por exemplo, zero defasagens de uma variável cuja dinâmica é o mecanismo) pede justificativa, não só o menor BIC.
- Uma restrição da teoria que os dados não rejeitam é informação: teste-a e reporte.
- Uma hipótese de identificação é uma afirmação sobre o mundo. Diga qual teoria rival ela exclui e teste o que for testável.
- Resultado frágil (muda com defasagem, amostra ou erro-padrão) se reporta como frágil.
- **Não decida pelo usuário.** Organize os argumentos; a escolha é dele.

## Regras de fonte

- Separe o que está no artigo (cite id e página do PDF) do que é interpretação a partir das definições; marque a segunda como interpretação.
- Não atribua ao autor um argumento que ele não fez.
- Parafraseie; não copie trechos.
- Se o material ingerido não cobre um ponto, procure com `scripts/buscar_material.R`; se ainda faltar, diga que falta.

## Ao terminar

O resultado é um caderno de leitura no formato dos demais (`estilo-r-series`, `investigar-questao`), com todo número vindo de R, e uma tabela "o que a economia diz sobre cada decisão". Atualize `FONTES.md` com as páginas novas.
