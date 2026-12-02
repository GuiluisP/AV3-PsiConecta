# PsiConecta — AV3 de Modelagem Orientada a Objetos

Especificação modelada de uma plataforma unificada para psicólogos de diferentes áreas de atuação.
O repositório é organizado em **fases numeradas**; cada fase tem o seu `README.md` explicando o que existe ali e onde o conteúdo aparece no dossiê.

**Turma:** C · **Professor:** CELSO BARRETO · **Entrega:** 01/12/2026 · **Versão:** 1.0
**Documento principal:** [`07-dossie/DOSSIE-PsiConecta-AV3.pdf`](07-dossie/DOSSIE-PsiConecta-AV3.pdf) — 75 páginas

> Não há implementação nem dados reais de pacientes. Os 6 integrantes estão listados, mas **5 participaram**; o Aluno 2 (Guilherme Santana) não participou e não informou matrícula — registro em [`09-relatorio-equipe/`](09-relatorio-equipe/).

---

## Estrutura

```
01-planejamento/      checklist do enunciado, auditoria de cobertura e relatório de equipe
02-requisitos/        RF, RNF, RN, histórias, critérios de aceite, atores e casos de uso
03-uml/               uma pasta por tipo de diagrama: fonte .puml + export .svg
04-persistencia/      DDL MySQL e DER lógico
05-qualidade/         plano ISO/IEC 25010 e aplicação das normas
06-rastreabilidade/   matriz de rastreabilidade e verificação de consistência
07-dossie/            DOSSIE-PsiConecta-AV3.pdf (documento único de entrega)
08-pitch/             roteiro de 5:00, slides e imagens
09-relatorio-equipe/  relatório do item 19 em PDF e DOCX editável
```

## Situação da entrega

| Fase | Pasta | Situação |
|---|---|---|
| 1. Planejamento e conferência | `01-planejamento/` | ✅ checklist e auditoria concluídos |
| 2. Requisitos | `02-requisitos/` | ✅ 17 RF, 12 RNF, 18 RN, 18 CA, 19 UC (dossiê §2–§4) |
| 3. Modelagem UML | `03-uml/` | ✅ 15 diagramas UML com fonte e exportação |
| 4. Persistência | `04-persistencia/` | ✅ DER + DDL MySQL 8 |
| 5. Qualidade e normas | `05-qualidade/` | ✅ plano ISO/IEC 25010 (dossiê §9–§10) |
| 6. Rastreabilidade | `06-rastreabilidade/` | ✅ 20 tabelas, zero órfãos (dossiê §11) |
| 7. Dossiê | `07-dossie/` | ✅ PDF de 75 páginas, 16 figuras vetoriais |
| 8. Pitch | `08-pitch/` | ⚠️ roteiro e slides prontos; vídeo não gravado |
| 9. Relatório de equipe | `09-relatorio-equipe/` | ⚠️ documento pronto; assinaturas pendentes |

## Onde está cada coisa

| Pasta / arquivo | Conteúdo |
|---|---|
| [`07-dossie/DOSSIE-PsiConecta-AV3.pdf`](07-dossie/DOSSIE-PsiConecta-AV3.pdf) | **Documento único de entrega.** Capa, sumário navegável com 86 entradas, 13 capítulos, 16 diagramas embutidos em vetor e lista de figuras |
| [`03-uml/`](03-uml/) | Fontes `.puml` (editáveis) e exportações `.svg` (legíveis), agrupadas por tipo de diagrama |
| [`04-persistencia/`](04-persistencia/) | `ddl/ddl-mysql.sql` e `der/13-der.puml` + `.svg` |
| [`05-qualidade/`](05-qualidade/) | Normas aplicadas e plano de qualidade |
| [`06-rastreabilidade/`](06-rastreabilidade/) | Matriz que liga requisito → caso de uso → classe → tabela |
| [`08-pitch/`](08-pitch/) | `roteiro.md` (5:00), `slides.md` (Marp), imagens e PDF do roteiro |
| [`09-relatorio-equipe/`](09-relatorio-equipe/) | Relatório do item 19 em PDF (2 páginas, campos de assinatura) e `.docx` editável |
| [`01-planejamento/checklist-final.md`](01-planejamento/checklist-final.md) | Checklist dos 12 itens do item 21, com a evidência de cada um |
| [`01-planejamento/cobertura-enunciado.md`](01-planejamento/cobertura-enunciado.md) | Auditoria item a item do enunciado: o que está atendido e o que depende de execução |

## Como abrir e editar os diagramas

A ferramenta usada é **PlantUML**. Cada tipo de diagrama fica na sua pasta em `03-uml/`, sempre com dois arquivos: o `.puml` (fonte) e o `.svg` (exportação).

1. Abra a pasta do diagrama, por exemplo [`03-uml/sequencias/`](03-uml/sequencias/).
2. Edite o `.puml` em qualquer editor de texto (Bloco de Notas, VS Code, Notepad++). É texto puro:
   - classes: `class Psicologo { + criarTriagem() }`
   - sequência: `Psicologo -> Servico : registrar sinal`
   - estados: `A --> B : evento`
3. Renderize:
   - **sem instalar nada:** cole o conteúdo em <https://www.plantuml.com/plantuml/> e clique em *Submit*;
   - **VS Code:** *PlantUML Language Support* + *PlantUML: Preview* (Alt+D);
   - **CLI:** `java -jar plantuml.jar -tsvg "03-uml/**/*.puml"`.
4. Se a imagem mudar, atualize o PNG correspondente em [`08-pitch/imagens-slide/`](08-pitch/imagens-slide/) e o dossiê.

> Nunca edite o `.svg` ou o `.png` diretamente: a fonte é sempre o `.puml`.

## Convenções

| Convenção | Regra |
|---|---|
| Nome dos diagramas | O número no início (`01-` … `16-`) é a ordem das figuras no dossiê; o inventário completo está em [`03-uml/README.md`](03-uml/README.md) |
| Fonte × exportação | `.puml` é a verdade; `.svg` é derivado; o PDF do dossiê é gerado a partir do texto e dos `.svg` |
| Requisitos | `RF-` funcional, `RNF-` não funcional, `RN-` regra de negócio, `H-` história, `UC-` caso de uso, `CA-` critério de aceite, `CT-` teste conceitual, `Q-` qualidade, `PR-` processo |
| Rastreabilidade | Todo identificador precisa aparecer na matriz (`07-dossie/…pdf` §11); zero órfãos |
| Dados | Nenhum dado real de paciente, em nenhum arquivo |

## Equipe

| Integrante | Matrícula | Função |
|---|---|---|
| Guilherme Luis Paixão Costa | 2250104461 | Líder de projeto e arquiteto |
| Guilherme Santana | não informada | Não participou (item 19) |
| Cláudio Correa | 2260202601 | Modelador UML |
| Glebson S. Dos S Júnior | 2250108564 | Engenharia de dados e qualidade |
| Tarcísio O. Santana | 2250107773 | Documentação, processo e apresentação |
| Theo Tavares Argolo | 2250105092 | Segurança, inovação e ética |

Detalhamento por etapa em [`09-relatorio-equipe/`](09-relatorio-equipe/).

Vídeo Pitch  https://youtu.be/_uTwiEjdXjg
