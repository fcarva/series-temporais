---
aliases: [Lista 02 - mapa de fontes]
tags: [lista02, harness, fontes]
---

# Mapa questão → fonte

As páginas são as do **arquivo PDF** (as que o leitor de PDF mostra), não as impressas no rodapé. Nos scripts (`RS-*`), o número é a linha. Para abrir uma página: `Rscript scripts/buscar_material.R --pagina <ID> <n>`.

IDs: LST02 (lista), PSS (Pesaran, Shin e Smith, 2001), PFAFF (Pfaff, 2008), MAT (Mattos, tendências e raízes unitárias), AU06 (aula 06), RS-EG, RS-VAR, RS-VECM, RS-SVAR (scripts de aula). NT2022 é referência bibliográfica, não ingerida: Natsiopoulos e Tzeremes (2022), *Journal of Applied Econometrics* 37(5), 1079-1090, a replicação de PSS em R com o pacote `ARDL`.

## Contexto (caderno 00)

| Assunto | Fontes |
|---|---|
| Graus de exogeneidade, defasagens distribuídas, hipóteses e propriedades do ARDL, multiplicadores, ECM, causalidade de Granger | AU06 p.4-56 (ECM com séries I(1): p.49) |
| Motivação do artigo, hipótese de variáveis forçantes de longo prazo, aplicação e roteiro dos autores | PSS p.1-2, p.5, p.19-26 |
| Modelo de Jacobson, Vredin e Warne para o mercado de trabalho, dados do Canadá, restrições do SVEC | PFAFF p.152-161 |
| Roteiro de Engle-Granger em duas etapas e passagem ao ARDL | RS-EG l.86-150 |
| Literatura econômica e econométrica fora do material ingerido | lista de referências do próprio caderno, conferidas por registro de editora ou repositório |

## Parte A

| Questão | Assunto | Fontes |
|---|---|---|
| A.0 | Teoria de barganha, equação (29), cunha, *dummies*, hipótese de identificação | PSS p.18-20 |
| A.0 | Construção das variáveis (fórmula da cunha; `Union` constante desde 1980T4, nota 22) | PSS p.20 |
| A.0 | Leitura do coeficiente da cunha e da participação dos salários | PSS p.25 |
| A.1 | Tendência determinística e estocástica, processo integrado | MAT p.4-19; PFAFF p.67-69 |
| A.1 | ADF: regressão de teste e escolha de defasagens | PFAFF p.74-75, p.101-104; MAT p.22-31 |
| A.1 | Sequência de testes (tendência, constante, I(2)) | PFAFF p.75-77 (fig. 3.3); MAT p.28 |
| A.1 | PP, ERS (DF-GLS), KPSS | PFAFF p.104-115; MAT p.32-41 |
| A.1 | Raiz unitária com quebra (Zivot-Andrews) | PFAFF p.116-121; MAT p.44-45 |
| A.1 | Roteiro ADF + KPSS em nível e diferença | RS-EG l.51-79; RS-VECM l.25-42 |
| A.1 | O que PSS dizem das séries | PSS p.20-22 |
| A.1(c) | Por que I(2) fica de fora | PSS p.3 (hipótese 1), p.10-11 |
| A.2 | Do AR ao ARDL, hipóteses, estimação por MQO | AU06 p.31-37 |
| A.2 | Quantas defasagens incluir | AU06 p.29 |
| A.2 | Equação estimada, papel das defasagens, amostra comum | PSS p.19-20 |
| A.2 | Escolha de defasagens e de tendência em PSS | PSS p.22-23 (tabela I) |
| A.2 | `auto_ardl()` com amostra fixa | RS-EG l.188-195 |
| A.2 | Diagnóstico: BG, BP, CUSUM | RS-EG l.197-204 |
| A.3 | VAR subjacente, ECM condicional, casos I a V | PSS p.3-8 |
| A.3 | Estatísticas F e t, limites críticos | PSS p.8-11; tabelas CI p.12-13 e CII p.15-16 |
| A.3 | Resultado de PSS para a equação de salários | PSS p.23-24 (tabela II) |
| A.4 | Multiplicador de longo prazo no ARDL | AU06 p.43-45 |
| A.4 | Do ARDL ao ECM | AU06 p.48-49 |
| A.4 | Relação de nível e ECM estimados por PSS | PSS p.24-27 (tabela III na p.25) |
| A.5 | Exogeneidade (contemporânea, estrita) | AU06 p.3-18 |
| A.5 | Exogeneidade fraca dos regressores no ECM condicional | PSS p.5-6 |
| A.5 | ECM e "quem corrige o desequilíbrio" | RS-EG l.129-177 e l.247 em diante; PFAFF p.128-130 |
| A.5 | Exogeneidade fraca em sistema (restrição em α) | PFAFF p.142 |

## Parte B

| Questão | Assunto | Fontes |
|---|---|---|
| B.1 | Ordem de integração das séries do Canadá | RS-VECM l.24-42; PFAFF p.155-156 |
| B.1 | Johansen: traço, autovalor máximo, termos determinísticos | PFAFF p.91-98, p.135-141; RS-VECM l.59-73 |
| B.1 | Ordem do VAR, autovalores da companheira, diagnóstico | PFAFF p.38-49; RS-VAR l.23-55; RS-VECM l.44-57 e l.125-134 |
| B.2 | VECM: α, β, normalização | PFAFF p.135-141, p.151-160; RS-VECM l.75-122 (previsão: l.136-142) |
| B.2 | Causalidade de Granger | AU06 p.51-56; PFAFF p.49-51; RS-VAR l.57-88 |
| B.2 | Exogeneidade fraca como restrição em α | PFAFF p.142 |
| B.3 | SVAR: modelos A, B e AB, identificação | PFAFF p.58-62; RS-SVAR l.10-89 e l.108-118 |
| B.4 | Impulso-resposta e bootstrap | PFAFF p.55, p.63; RS-SVAR l.91-100 |
| B.5 | Decomposição da variância | PFAFF p.57, p.63; RS-SVAR l.102-106 e l.108-118 |
| B.3-B.5 | SVEC do Canadá (aplicação original) | PFAFF p.151-160 |

Este mapa é ponto de partida: ao abrir uma questão, confirme as páginas com `buscar_material.R` e acrescente o que faltar.

## Cunha, do zero (caderno A0b)

| Fonte | O que se usa |
|---|---|
| OCDE (2026), *Taxing Wages 2026* | Definição da cunha como proporção do custo do trabalho; média da OCDE e valor do Reino Unido em 2025. |
| PSS p.20, p.25 | Definição de `Wedge`; comparação com a estimativa do Tesouro. |

## Densidade sindical como proxy (D-A1.6 e caderno A4)

| Fonte | O que se usa |
|---|---|
| PSS p.20, nota 22; p.21; p.27 | A série supõe sindicalização constante desde 1980T4; testes de raiz unitária mistos; não é preciso classificar `UR` nem `Union`. |
| PFAFF p.116-119 | Quebra estrutural e a perda de confiabilidade dos testes do tipo Dickey-Fuller. |
| OBR (2013), *The macroeconomic model*, cap. 4 | `UDEN` como variável imposta, constante desde 1980T4; equação de salários estimada de 1972T4 a 2007T4. |
| Nickell (2004), *Employment and Taxes*, CEP DP 634 | Evidência sobre o efeito de curto e de longo prazo da cunha. |
| Dezhbakhsh e Levy (1994), *Economics Letters* 44 | Séries interpoladas e inferência sobre raiz unitária. |
| Cavaliere e Xu (2014), *Journal of Econometrics* 178 | Testes de raiz unitária em séries limitadas. |
