# Dossiê

O documento único de entrega.

| Arquivo | Conteúdo |
|---|---|
| [`DOSSIE-PsiConecta-AV3.pdf`](DOSSIE-PsiConecta-AV3.pdf) | **75 páginas.** Capa, sumário navegável (86 entradas), 13 capítulos, 16 diagramas embutidos em vetor e lista de figuras |

## Características do PDF

- **Vetorial:** os diagramas não são imagens coladas; o texto deles é extraível e amplia sem perder nitidez.
- **Navegável:** painel de marcadores com 86 entradas e sumário com o número de página de cada seção.
- **8 diagramas densos** (contexto, classes, três sequências, comunicação, atividades e pacotes) ocupam uma **página A4 em paisagem** própria, para não ficarem ilegíveis.
- **Rodapé** em todas as páginas com o nome do documento e `p. X / 75`.
- **Zero dados reais de paciente.**

## Mapa de páginas

| Página | Conteúdo |
|---:|---|
| 1 | Capa: turma, professor, data, equipe e matrículas |
| 2–3 | Sumário |
| 3–4 | Lista de figuras (16) |
| 5 | Resumo executivo |
| 6 | 1. Contexto, situação-problema, escopo e fronteiras |
| 11 | 2. Mapa de stakeholders, atores e glossário do domínio |
| 15 | 3. Requisitos, regras de negócio, histórias e critérios de aceite |
| 21 | 4. Casos de uso e especificações textuais |
| 28 | 5. Modelo de domínio, estrutura e princípios orientados a objetos |
| 35 | 6. Diagramas comportamentais e justificativas |
| 48 | 7. Arquitetura, pacotes, componentes e implantação |
| 53 | 8. Persistência e mapeamento objeto-relacional |
| 62 | 9. Plano de qualidade e aplicação das normas |
| 65 | 10. Processo e capacidade — autoavaliação simplificada |
| 68 | 11. Matriz de rastreabilidade e verificação de consistência |
| 74 | 12. Conclusão, limitações, próximos passos e referências |

## Como o PDF se relaciona com o repositório

O PDF é **gerado** a partir do texto dos capítulos e dos `.svg` de [`../03-uml/`](../03-uml/) e [`../04-persistencia/der/`](../04-persistencia/der/).
A ordem, numeração e legibilidade das figuras são conferidas antes de cada publicação:

- sumário × marcadores × páginas reais do PDF;
- orientação de página de cada figura;
- nenhuma página vazia ou quase vazia;
- nenhum texto fora das margens;
- fontes embutidas.

Se um diagrama mudar, o `.puml` é a fonte: regenere o `.svg`, regenere o PDF e confira se a paginação do sumário continua correta.
