# Requisitos

Esta fase não tem arquivos próprios: os requisitos são texto e vivem no dossiê, onde ficam ao lado das justificativas.
Aqui está o mapa do que existe e onde encontrar.

## O que está no dossiê

| Artefato | Quantidade | Seção do dossiê | Página |
|---|---:|---|---:|
| Mapa de stakeholders | 1 tabela | §2.1 | 11 |
| Atores | 6 | §2.2 | 11 |
| Glossário do domínio | 1 | §2.3 | 12 |
| Requisitos funcionais (RF) | 17 | §3.1 | 15 |
| Requisitos não funcionais (RNF) | 12 | §3.2 | 15 |
| Regras de negócio (RN) | 18 | §3.3 | 16 |
| Histórias de usuário (H) | 6 | §3.4 | 18 |
| Critérios de aceite (CA) | 18 | §3.4 | 18 |
| Testes conceituais (CT) | 12 | §3.5 | 19 |
| Casos de uso (UC) | 19 | §4.1–§4.2 | 21 |
| Especificações textuais de UC | 19 | §4.2 | 22 |

Documento: [`../07-dossie/DOSSIE-PsiConecta-AV3.pdf`](../07-dossie/DOSSIE-PsiConecta-AV3.pdf).

## Identificadores

| Prefixo | Significado | Exemplo |
|---|---|---|
| `RF-` | Requisito funcional | `RF-012` |
| `RNF-` | Requisito não funcional | `RNF-003` |
| `RN-` | Regra de negócio | `RN-012` |
| `H-` | História de usuário | `H-04` |
| `CA-` | Critério de aceite | `CA-07` |
| `CT-` | Teste conceitual | `CT-07` |
| `UC-` | Caso de uso | `UC-012` |

Cada requisito tem identificador único e critério de aceite verificável. A ligação requisito → caso de uso → classe → tabela está na matriz de rastreabilidade (dossiê §11).

## Regras que valem para esta fase

- Nenhum requisito sem critério de aceite.
- Nenhum requisito sem caso de uso ou artefato que o realize (zero órfãos).
- Toda regra de negócio citada em caso de uso precisa existir em §3.3.
- O diagrama de casos de uso correspondente está em [`../03-uml/casos-de-uso/`](../03-uml/casos-de-uso/).
