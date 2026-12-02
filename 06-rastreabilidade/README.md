# Rastreabilidade

A matriz que liga cada identificador a casos de uso, classes, tabelas, testes e evidências — e prova que nada ficou órfão.

Documento: [`../07-dossie/DOSSIE-PsiConecta-AV3.pdf`](../07-dossie/DOSSIE-PsiConecta-AV3.pdf) — §11 (páginas 68 a 73).

## O que está no dossiê

| Assunto | Seção | Página |
|---|---|---:|
| Requisitos funcionais → UC, classe, tabela, teste | §11.1 | 68 |
| Requisitos não funcionais → critério `Q-` e evidência | §11.2 | 69 |
| Regras de negócio → onde são aplicadas | §11.3 | 70 |
| Casos de uso → artefatos (verificação inversa) | §11.4 | 71 |
| Verificação das regras de consistência do enunciado (item 9) | §11.5 | 72 |
| Contagem de cobertura e análise de órfãos | §11.6 | 72 |
| Como usar a matriz na defesa (pitch) | §11.7 | 73 |

## Contagem de cobertura

| Elemento | Total | Rastreado | Órfãos |
|---|---:|---:|---:|
| Requisitos funcionais (`RF-`) | 17 | 17 | 0 |
| Requisitos não funcionais (`RNF-`) | 12 | 12 | 0 |
| Regras de negócio (`RN-`) | 18 | 18 | 0 |
| Casos de uso (`UC-`) | 19 | 19 | 0 |
| Histórias de usuário (`H-`) | 6 | 6 | 0 |
| Critérios de aceite (`CA-`) | 18 | 18 | 0 |
| Testes conceituais (`CT-`) | 12 | 12 | 0 |
| Critérios de qualidade (`Q-`) | 9 | 9 | 0 |

## Como manter zero órfãos

1. Ao criar um requisito, dê-lhe um caso de uso ou um artefato que o realize.
2. Ao criar uma classe, ligue-a a uma mensagem de sequência ou a uma tabela.
3. Ao criar uma tabela no DDL, ligue-a a uma classe do modelo de domínio.
4. Registre a linha nova na matriz (§11) no mesmo commit.

> Se a mudança alterar requisitos, classes ou tabelas, revise a matriz no mesmo commit. Ela é o teste de consistência do pacote.
