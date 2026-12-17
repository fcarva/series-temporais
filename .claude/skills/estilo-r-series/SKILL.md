---
name: estilo-r-series
description: Escreve ou revisa código R de econometria de séries temporais (raiz unitária, ARDL, VAR, VECM, SVAR, GARCH) no estilo limpo e canônico dos scripts de aula e de Pfaff (2008), com chamadas diretas a urca, vars, ARDL e dynlm. Use ao criar ou simplificar scripts e chunks de Quarto neste repositório, ou quando o usuário pedir código "mais limpo", "canônico" ou "como o do professor".
---

# estilo-r-series

Siga `lista02/investigacao/ESTILO_R.md`. Em resumo:

- script linear; chamada direta do pacote; toda escolha econométrica como argumento nomeado;
- `ts`, `window()`, `diff()`, `dynlm`; `summary()` do pacote antes de qualquer tabela;
- H0, H1 e regra de decisão em comentário acima do teste;
- sem embrulhos, sem `.rds` intermediário; cores dos gráficos só por `lista02/investigacao/_tema.R` (pastel);
- `set.seed()` junto de todo bootstrap.

Antes de escrever um bloco, veja como a mesma coisa é feita na referência:

| Assunto | Referência |
|---|---|
| Raiz unitária | `materiais/scripts/One_equation_EG_ARDL.R` l.51-79; PFAFF *R Code* 5.1 a 5.5 (p.102-114) |
| Engle-Granger, ECM | `One_equation_EG_ARDL.R` l.83-177; PFAFF *R Code* 7.1 e 7.2 (p.129-130) |
| ARDL, bounds test | `One_equation_EG_ARDL.R` l.178-246; documentação do pacote ARDL |
| VAR | `materiais/scripts/codigos_VAR.R`; PFAFF *R Code* 2.1 a 2.7 (p.43-57) |
| Johansen, VECM | `materiais/scripts/codigos_VECM.R`; PFAFF *R Code* 8.1 a 8.3 (p.137-142) |
| SVAR, IRF, FEVD | `materiais/scripts/codigos_SVAR.R`; PFAFF *R Code* 2.8 a 2.11 (p.61-63) |

Ao revisar código existente, a pergunta de controle é: um colega que conhece o `urca` e o `vars` entende cada linha sem abrir outro arquivo? Se não, simplifique. Rode o código depois de mexer e confira que os números não mudaram.
