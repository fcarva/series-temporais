---
aliases: [Lista 02 - registro de decisões]
tags: [lista02, harness, decisoes]
---

# Registro de decisões da Lista 02

A lista não fixa testes, termos determinísticos, defasagens, critério de informação, replicações nem horizontes: cada uma dessas escolhas precisa de justificativa (LST02 p.1). Este arquivo lista as escolhas, as opções e onde está a evidência.

**Estado: 18 fechadas (toda a Parte A), 14 abertas (Parte B).** A coluna "1ª passada" mostra o que a resolução provisória usou, só para referência. Uma decisão só muda para *fechada* quando você escolher; aí entram a opção, a data e a justificativa em uma frase.

## Parte A

| ID | Decisão | Opções | 1ª passada | Evidência | Estado |
|---|---|---|---|---|---|
| D-A1.1 | Amostra dos testes de raiz unitária | 1970T1-1997T4; 1972T1-1997T4 (a da estimação) | completa | `A1_ordem_integracao`, "Dados, gráficos e amostra" | fechada (2026-12-19): banco inteiro, 1970T1-1997T4; usa as 112 observações, e a amostra de 1972T1 fica como conferência |
| D-A1.2 | Termos determinísticos por série | tendência para todas; por série, seguindo a sequência de PFAFF p.75-77; o que o gráfico sugere | por série | "Termos determinísticos" e "A sequência, série a série" | fechada (2026-12-19): por série, pela sequência de PFAFF p.75-77; cada termo é justificado por teste conjunto em vez de imposto |
| D-A1.3 | Defasagens do ADF | k máximo (Schwert ou outro) + AIC; + BIC; geral para específico; k fixo | Schwert + BIC | "Defasagens do ADF" e "A sequência com a regra escolhida" | fechada (2026-12-19): máximo de Schwert (12) + BIC; é a regra dos scripts de aula, e as outras regras ficam como sensibilidade |
| D-A1.4 | Bateria de testes | ADF; ADF + KPSS (roteiro RS-EG); + PP; + DF-GLS | ADF + PP + KPSS | "Outros testes" | fechada (2026-12-19): ADF + KPSS + PP + DF-GLS; hipóteses opostas confirmam a leitura, e o PP esclarece as diferenças em que o ADF não rejeita |
| D-A1.5 | `UR`: salto de 1972T3 | ignorar; testar só de 1972T4 em diante; Zivot-Andrews | completa, com ressalva | "Dois casos difíceis" | fechada (2026-12-19): para `UR`, testar de 1972T4 em diante; o degrau de um trimestre distorce o teste; sem ele a diferença rejeita raiz unitária, e o nível depende do máximo de defasagens |
| D-A1.6 | `Union`: constante desde 1981T1 | tratar como I(1); tratar como caso à parte | I(1), com ressalva | "Dois casos difíceis"; `A4_longo_prazo`, "Robustez: com e sem a densidade sindical" | fechada (2026-12-19): manter no modelo e tratar como caso à parte nos testes; a série é construída (constante desde 1980T4, PSS p.20 nota 22) e serve de proxy da mudança dos anos 1970 |
| D-A1.7 | Como reportar série ambígua | classificar pelo ADF; reportar "indefinida" e apoiar-se no bounds test | indefinida | "Quadro da evidência" e "A classificação, com as decisões fechadas" | fechada (2026-12-19): reportar como indefinida entre I(0) e I(1); é o que PSS fazem (p.21), e o bounds test só exige afastar I(2) |
| D-A2.1 | Critério de informação | AIC; BIC | BIC | `A2_especificacao_ardl`, "A rota de PSS" e "A busca completa"; `A0_economia_do_artigo`; `C1_caminhos`, "Parte A" | fechada (2026-12-19): AIC como principal, ARDL(6,0,5,4,5), e BIC como robustez, ARDL(4,0,0,4,2); o bounds test exige erros sem autocorrelação e sobrar defasagem custa menos que faltar, que é o argumento de PSS (p.22-25) |
| D-A2.2 | Ordem máxima da grade | 4; 6; 8 | 6 | "A busca completa" | fechada (2026-12-19): máximo 6; é o teto de PSS, o que permite comparar com o artigo, e o AIC da ordem comum é mínimo em p = 6; revisão do mesmo dia, confirmada pelo usuário: o teto limita o AIC (com 7 ou 8 defasagens de w o AIC ainda cai, o BIC não), e fica mantido por comparação com o artigo e parcimônia; 4 e 8 como sensibilidade |
| D-A2.3 | Tendência no ARDL | sem; com | sem | "Tendência no ARDL" | fechada (2026-12-19): sem tendência no modelo principal (caso III), com o caso IV como checagem na A.3; a tendência não é significativa nos dois modelos e piora os critérios, e é o roteiro de PSS (p.19 e p.22-25) |
| D-A2.4 | Testes de diagnóstico e defasagens de cada um | BG (ordens), BP ou White, ARCH, JB, RESET, CUSUM, CUSUMSQ | todos | "Diagnóstico dos resíduos" | fechada (2026-12-19): bateria completa (BG 1, 4 e 8, Breusch-Pagan, ARCH-LM, Jarque-Bera, RESET, CUSUM e CUSUMSQ), com a de PSS (p.25-26) como núcleo; a estabilidade importa porque a amostra atravessa as políticas de rendas e a mudança sindical |
| D-A2.5 | O que fazer se o diagnóstico falhar | aumentar defasagens; erros robustos; trocar de critério | manter e ressalvar | "Diagnóstico dos resíduos" e "Erros-padrão robustos" | fechada (2026-12-19): manter o modelo e reportar erros robustos (White e Newey-West) como checagem; as falhas são de variância (Breusch-Pagan e CUSUMSQ), a autocorrelação passa, e nenhum termo de nível perde significância; o bounds test segue do jeito usual, com ressalva |
| D-A3.1 | Caso do bounds test | III; IV; V; reportar mais de um | III e V | `A3_bounds_test`, "O caso dos termos determinísticos" | fechada (2026-12-19): reportar III, IV e V; III é a conclusão (tendência não significativa, D-A2.3), IV a checagem e V o registro, lido com o argumento de PSS (p.23-24) contra a tendência livre; é a tabela II do artigo por inteiro e não omite o teste t que não rejeita |
| D-A3.2 | Valores críticos | assintóticos de PSS; exatos por simulação (`exact = TRUE`) | assintóticos | `A3_bounds_test`, "Valores críticos: assintóticos ou exatos" | fechada (2026-12-19): só assintóticos; são os das tabelas de PSS e do material de aula, e os exatos para T = 104 não mudam nenhuma decisão a 5% |
| D-A4.1 | Erro-padrão dos multiplicadores | método delta (`multipliers()`); Bewley | delta | `A4_longo_prazo`, "Erros-padrão: MQO ou robustos" | fechada (2026-12-19): método delta com a variância usual como principal e a robusta (HC1) ao lado, na mesma tabela; segue da D-A2.5, e nenhum multiplicador muda de significância a 5% |
| D-A4.2 | Relação de nível reportada | a do modelo escolhido; também a de PSS | as duas | `A4_longo_prazo`, "Multiplicadores de longo prazo" | fechada (2026-12-19): reportar a do modelo principal, a do BIC como robustez e a publicada por PSS (p.25, equação 31) como referência; a coluna de PSS mostra que a estimativa reproduz o artigo até a segunda casa |
| D-A5.1 | k das equações marginais | fixo; por critério em cada equação; igual ao do ARDL | 3 | `A5_exogeneidade_fraca`, "Quantas defasagens nas equações marginais" e "Sensibilidade a k" | fechada (2026-12-19): k = 5 (p - 1 do modelo principal), com k de 1 a 4 como sensibilidade; coerente com o ARDL(6, 0, 5, 4, 5), e a conclusão sobre a cunha não depende de k |
| D-A5.2 | Erros-padrão do teste de λ | MQO; HC; HAC | MQO e HC | `A5_exogeneidade_fraca`, "As equações marginais" | fechada (2026-12-19): os três, lado a lado: usual, White (HC1) e Newey-West; as equações marginais têm autocorrelação ou heterocedasticidade nos resíduos, e nenhuma decisão a 5% muda entre os três |

## Parte B

| ID | Decisão | Opções | 1ª passada | Evidência | Estado |
|---|---|---|---|---|---|
| D-B1.1 | Testes e termos determinísticos por série | roteiro RS-VECM (PFAFF tab. 8.12); bateria própria | roteiro RS-VECM | `B1_especificacao`, "Item (a), passo 1 do script" e "Além do script: outras defasagens e o KPSS" | fechada (2026-12-19): só o roteiro de aula (PFAFF tab. 8.12); a Parte B segue os scripts do professor, e as quatro séries entram no Johansen como I(1) |
| D-B1.2 | K do VAR em nível | 1 (SC); 2 (HQ); 3 (AIC/FPE) | 3 | `B1_especificacao`, "Item (b), passo 2 do script" e "Além do script: testes de autocorrelação de ordem baixa" | fechada (2026-12-19): K = 3 (AIC/FPE), como no script de aula; é a única ordem sem autocorrelação residual a 5% e o posto do Johansen não muda entre K = 2, 3 e 4 |
| D-B1.3 | Termo determinístico no Johansen | `const`; `trend`; `none` | `trend` | `B1_especificacao`, "Item (b), passo 3 do script" e "Além do script: K, termo determinístico e spec" | fechada (2026-12-19): `trend` (tendência restrita à cointegração), como no script de aula; coerente com os termos da D-B1.1, o teste LR rejeita excluir a tendência do vetor (p 0,031) e o posto é 1 nas três opções com K = 3 |
| D-B1.4 | `spec` do VECM | `transitory`; `longrun` | `transitory` | `B1_especificacao`, "Além do script: K, termo determinístico e spec" | aberta |
| D-B1.5 | Posto r | 1; 2 | 1 | `B1_especificacao`, "Item (b), passo 3 do script" | aberta |
| D-B1.6 | "VAR(p) padrão": em nível, e com qual termo determinístico | `const`; `both` | `both` | `B1_especificacao`, "Item (c): o VAR(p), pelos passos 2 a 4 de RS-VAR" | aberta |
| D-B2.1 | Normalização de β | em `rw` (PFAFF); em outra variável | `prod` na estimação e `rw` na leitura (RS-VECM) | `B2_vecm_granger`, "Item (a), passo 4.1 do script" | aberta |
| D-B2.2 | Estatística dos testes de causalidade | F da regressão; Wald robusto | as duas, lado a lado (RS-VAR) | `B2_vecm_granger`, "Item (c), passo 5 de RS-VAR levado ao VECM" | aberta |
| D-B3.1 | Base do SVAR | VAR em nível; `vec2var` com r imposto | VAR em nível | `B3_identificacao_recursiva`, "Além do script: outras bases para o SVAR"; `B4_impulso_resposta`, "Além do script: o que muda com o VECM"; `C1_caminhos`, "Parte B" | aberta |
| D-B3.2 | Estimação | modelo A com `direct`; modelo AB com `scoring` | modelo A com `direct` (RS-SVAR) | `B3_identificacao_recursiva`, "Item (c), passo 3 do script" e "Além do script: o modelo AB com scoring" | aberta |
| D-B4.1 | Horizonte e replicações | horizonte 20, 40; `runs` 100, 500, 1000 | 40 e 500 (500 é o de RS-SVAR) | `B4_impulso_resposta`, "Além do script: intervalo e replicações" | aberta |
| D-B4.2 | Intervalo | 68%; 90%; 95% | 95% | `B4_impulso_resposta`, "Além do script: intervalo e replicações" | aberta |
| D-B5.1 | Horizontes da FEVD | 1, 4, 8, 20, 40 | 1, 4, 8, 20, 40 | `B5_fevd_ordenacao`, "Item (a), passo 5 do script" | aberta |
| D-B5.2 | Ordenação alternativa | inverter `e` e `U`; ordem inversa | as duas | `B5_fevd_ordenacao`, "Item (c), passo 6 do script" | aberta |

## Como fechar uma decisão

1. Leia a seção de evidência no caderno da questão.
2. Diga a opção (ou uma nova) e o motivo.
3. A linha passa a `fechada (data): opção; motivo`, e as decisões que dependem dela são reabertas para conferência.
