---
aliases: [Lista 02 - plano de continuação]
tags: [lista02, harness, plano]
---

# Plano de continuação da Lista 02

Escrito em 17/12/2026, ao fim da etapa de contexto.
Serve para retomar o trabalho sem depender da memória da conversa.

## Onde estamos

Pronto:

- **Contexto e intuição:** `00_contexto_do_problema`, `A0_economia_do_artigo`, `A0b` a `A0f` (cunha, variáveis, taxa natural, testes e modelos, Phillips e curva de salários) e `B0_var_vecm_svar_do_zero`.
- **Investigação de cada questão:** `A1` a `A5` e `B1` a `B5`, com as alternativas lado a lado.
- **Sínteses:** `C1_caminhos` e `C2_leitura_dos_resultados`.
- **Código de entrega provisório:** `../lista02_ardl_var_svar.R`, que roda do início ao fim com as escolhas da primeira passada.

Em 2026-12-19 a A.1 foi fechada: sete decisões (D-A1.1 a D-A1.7), respostas (a), (b) e (c) em texto final e script `A1_ordem_integracao.R`.
No mesmo dia a A.2 foi fechada: cinco decisões (D-A2.1 a D-A2.5), respostas (a), (b) e (c) em texto final e script `A2_especificacao_ardl.R`.
A A.3 também: duas decisões (D-A3.1 e D-A3.2), respostas (a) e (b) em texto final e script `A3_bounds_test.R`.
E a A.4: duas decisões (D-A4.1 e D-A4.2), respostas (a), (b) e (c) em texto final e script `A4_longo_prazo.R`.
E a A.5, que encerra a Parte A: duas decisões (D-A5.1 e D-A5.2), respostas (a) a (d) em texto final e script `A5_exogeneidade_fraca.R`.
Em aberto: as outras 14 decisões, todas da Parte B, de `DECISOES.md`, e por isso as respostas discursivas da Parte B, marcadas como pendentes nos cadernos.

## O que falta, em uma frase

Fechar as decisões, reescrever cada resposta como texto final e alinhar o script de entrega ao que foi decidido.

## As decisões que mandam nas outras

Das 32, seis determinam quase todo o resto.
Vale decidi-las primeiro e em bloco; as demais seguem delas ou têm um padrão óbvio (o do script de aula ou o do artigo).

| Ordem | Decisão | Por que vem antes | O que arrasta |
|---|---|---|---|
| 1 | D-A2.1: AIC ou BIC no ARDL | muda os coeficientes da cunha e dos sindicatos | A.3, A.4, A.5 inteiras |
| 2 | D-A3.1: caso do teste de limites (III, IV ou V) | define tendência e valores críticos | D-A2.3, D-A3.2, a leitura da A.4 |
| 3 | D-B1.2: K do VAR | tudo na Parte B é estimado com esse K | B.2 a B.5 |
| 4 | D-B1.3 e D-B1.5: tendência no Johansen e posto r | define se há e qual é a relação de longo prazo | B.2, e a base do SVAR |
| 5 | D-B3.1: SVAR sobre o VAR em nível ou sobre o VECM | decide se os choques somem ou ficam | B.4 e B.5 |
| 6 | D-B5.2: ordenação alternativa | é o item (c) da B.5 | só a B.5 |

Critério de desempate proposto, a confirmar: quando a evidência não escolhe, seguir o artigo na Parte A (é uma replicação) e os scripts de aula na Parte B, e reportar a alternativa como robustez.

## Rotina da bateria, por questão

Para cada questão, na ordem A.1 a A.5 e B.1 a B.5:

1. Reler o enunciado e a seção "Em aberto" do caderno.
2. Decidir cada item da questão, com a evidência na tela; registrar em `DECISOES.md` opção, data e motivo.
3. Reescrever os blocos de resposta do caderno: de pendente para texto final, com hipóteses, estatística, decisão e leitura econômica.
4. Ajustar o trecho correspondente de `../lista02_ardl_var_svar.R` e rodá-lo.
5. Conferir que os números do texto, do caderno e do script batem.

Uma questão só é dada por encerrada quando os cinco passos estão feitos.

## Sequência sugerida

**Sessão 1: Parte A.**

- As decisões-mestras 1 e 2, olhando `C1_caminhos` (seção da Parte A) e a tabela de coeficientes da `C2`.
- A.1: decisões D-A1.1 a D-A1.7. São sete, mas a D-A1.7 (reportar as séries ambíguas como indefinidas e apoiar-se no teste de limites) resolve a maior parte.
- A.2 a A.5, na rotina acima.

**Sessão 2: Parte B.**

- As decisões-mestras 3 a 6, olhando `B0` e `C1_caminhos` (seção da Parte B).
- B.1 a B.5, na rotina acima.

**Sessão 3: fechamento.**

- Texto único com as respostas discursivas, na ordem da lista, a partir dos blocos finais dos cadernos.
- Script único revisado, comentado e rodando limpo do início ao fim.
- Revisão cruzada: cada número do texto conferido contra a saída do script.
- Leitura final contra o enunciado, item por item, para garantir que nada pedido ficou sem resposta.

## Detalhes finos que já estão na fila

Pontos que os cadernos levantaram e que as respostas finais precisam tratar com cuidado:

- **A.2:** o diagnóstico dos resíduos sob AIC e sob BIC; o que fazer se algum teste falhar (D-A2.5).
- **A.3:** a estatística t ao lado da F; no BIC, a t fica na zona inconclusiva.
- **A.4:** a comparação com os valores publicados (equação 31 do artigo) e a leitura das dummies de política de rendas.
- **A.5:** a cunha reage ao desvio; dizer o que isso implica para a equação única, sem exagerar.
- **B.1:** a produtividade sai com sinal contrário na relação de longo prazo; explicar pela disputa com a tendência.
- **B.3:** justificar a ordem com economia, e contar as seis restrições.
- **B.4:** VAR em nível contra VECM; dizer com clareza que os dados não decidem com folga.
- **B.5:** o zero da produtividade no primeiro trimestre é hipótese, e não achado.

## Perguntas que só você responde

1. Qual é o prazo de entrega?
2. O texto discursivo vai em que formato: PDF gerado do Quarto, ou documento à parte?
3. O critério de desempate acima (artigo na Parte A, scripts de aula na Parte B) vale?
4. Existem slides de cointegração, VAR, VECM e SVAR além da Aula 06? Se sim, entram como fonte antes da Sessão 2.
5. A entrega usa só o script único, ou também os cadernos?
