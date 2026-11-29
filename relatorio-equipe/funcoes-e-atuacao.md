# Relatório de equipe — funções e atuação no projeto

**Projeto:** PsiConecta — AV3 de Modelagem Orientada a Objetos  
**Integrantes:** 6 (exatamente no limite permitido — o enunciado penaliza grupos com **mais de 6** alunos)

> Substitua os marcadores `[Aluno 1]` … `[Aluno 6]` pelos nomes completos antes da entrega. **Alunos não listados neste relatório recebem nota zero**, conforme o item 19 do enunciado.

## 1. Função de cada integrante

| Integrante | Função na equipe | Responsabilidades principais | Artefatos de autoria |
|---|---|---|---|
| **[Aluno 1]** | Líder de projeto e arquiteto | Coordenação geral, visão, fronteiras, pacotes, componentes, implantação e decisões arquiteturais | `01-contexto-e-escopo.md`, `07-arquitetura.md`, ADRs, abertura e encerramento do pitch |
| **[Aluno 2]** | Analista de requisitos e rastreabilidade | Stakeholders, atores, glossário, RF/RNF/RN, histórias, critérios de aceite, matriz e verificação de consistência | `02-stakeholders-glossario.md`, `03-requisitos-e-regras.md`, `11-rastreabilidade.md` |
| **[Aluno 3]** | Modelador UML | Casos de uso, diagrama de classes, objetos, sequência, comunicação, atividades e estados | `04-casos-de-uso.md`, `05-modelo-de-dominio.md`, `06-diagramas-comportamentais.md`, `.puml` correspondentes |
| **[Aluno 4]** | Engenheiro de dados e qualidade | DER, modelo relacional, DDL, dicionário, mapeamento objeto-relacional, plano ISO 25010 e testes conceituais | `08-persistencia.md`, `ddl-mysql.sql`, `09-qualidade-e-normas.md`, `13-der.puml` |
| **[Aluno 5]** | Documentação, processo e apresentação | Consolidação do dossiê, autoavaliação 330xx/12207, README, checklist, roteiro e slides | `00-capa-e-resumo.md`, `10-processo-e-capacidade.md`, `pitch/*`, `README.md`, `checklist-final.md` |
| **[Aluno 6]** | Analista de segurança, inovação e ética | Módulo de triagem de risco com consentimento, regras RN-010…RN-018, revisão ética e demonstração da inovação | `05-sequencia-triagem.puml`, `07-atividades.puml`, seções de inovação em `03-requisitos-e-regras.md` e `04-casos-de-uso.md` |

## 2. Atuação por etapa do projeto

Legenda: **R** = responsável pela etapa; **C** = colaborou; **V** = revisou.

| Etapa (item 20) | [Aluno 1] | [Aluno 2] | [Aluno 3] | [Aluno 4] | [Aluno 5] | [Aluno 6] |
|---|---|---|---|---|---|---|
| 1. Compreender o problema e delimitar o sistema | **R** | C | C | C | V | C |
| 2. Levantar requisitos, regras, atores e casos | V | **R** | C | C | C | C (segurança) |
| 3. Construir modelo de domínio e persistência | C | C | **R** (domínio) | **R** (persistência) | V | C (RN-010…018) |
| 4. Modelar comportamento e arquitetura | **R** (arquitetura) | C | **R** (comportamento) | C | V | C (triagem) |
| 5. Aplicar qualidade e revisar consistência | C | **R** (rastreabilidade) | C | **R** (ISO 25010) | C | C (ética/consentimento) |
| 6. Consolidar dossiê e gravar o pitch | V | C | C | C | **R** | C (fala da inovação) |

## 3. Atuação transversal

| Tema | Como cada integrante contribuiu |
|---|---|
| Revisão cruzada | [Aluno 2] coordenou a matriz; [Aluno 1] revisou arquitetura; [Aluno 3] revisou mensagens; [Aluno 4] revisou tabelas; [Aluno 5] consolidou o checklist; [Aluno 6] revisou consentimento e regras éticas |
| Decisões de modelagem | [Aluno 1] registrou ADRs; [Aluno 3] justificou herança/composição; [Aluno 4] justificou normalização e TPT; [Aluno 2] ligou decisões a requisitos; [Aluno 6] justificou notificação condicionada ao consentimento |
| Segurança e ética | Todos revisaram RN-010 a RN-018; [Aluno 4] validou a ausência de dados reais no DDL; [Aluno 2] validou os critérios de aceite de consentimento; [Aluno 6] coordenou a revisão ética da triagem |
| Apresentação | [Aluno 1] faz abertura, arquitetura e encerramento; [Aluno 2] faz requisitos, casos de uso e rastreabilidade; [Aluno 3] apresenta classes/sequência/estados; [Aluno 4] apresenta persistência/DDL; [Aluno 5] apresenta processo/normas e controla os slides; [Aluno 6] apresenta a inovação e o consentimento |
| Controle de versão | [Aluno 5] organizou pastas e README; todos os commits foram feitos por funcionalidade/etapa |

## 4. Declaração de participação

Declaramos que todos os integrantes listados participaram das etapas indicadas, com as funções descritas, e que nenhum outro aluno participou da elaboração deste dossiê.

| Integrante | Nome completo | Matrícula | Assinatura / confirmação |
|---|---|---|---|
| [Aluno 1] | ______________________ | ____________ | ________________ |
| [Aluno 2] | ______________________ | ____________ | ________________ |
| [Aluno 3] | ______________________ | ____________ | ________________ |
| [Aluno 4] | ______________________ | ____________ | ________________ |
| [Aluno 5] | ______________________ | ____________ | ________________ |
| [Aluno 6] | ______________________ | ____________ | ________________ |
