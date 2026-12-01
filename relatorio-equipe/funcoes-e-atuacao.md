# Relatório de equipe — funções e atuação no projeto

**Projeto:** PsiConecta — AV3 de Modelagem Orientada a Objetos  
**Integrantes:** 6 matriculados no grupo (exatamente no limite permitido — o enunciado penaliza grupos com **mais de 6** alunos), sendo **5 participantes ativos**  
**Professor(a):** CELSO BARRETO

> Todos os 6 integrantes estão listados abaixo, conforme o item 19 do enunciado (“alunos não listados recebem nota zero”). O **Aluno 2, Guilherme Santana, não participou** da elaboração do trabalho e não informou matrícula; sua ausência está registrada na seção 5. Os demais nomes e matrículas foram informados pela própria equipe.

## 1. Função de cada integrante

| Integrante | Função na equipe | Responsabilidades principais | Artefatos de autoria |
|---|---|---|---|
| **Guilherme Luis Paixão Costa** (2250104461) | Líder de projeto e arquiteto | Coordenação geral, visão, fronteiras, pacotes, componentes, implantação e decisões arquiteturais | `01-contexto-e-escopo.md`, `07-arquitetura.md`, ADRs, abertura e encerramento do pitch |
| **Guilherme Santana** (matrícula não informada) | **Não participou** | Não contribuiu com a elaboração, não apresentou artefatos e não participou do pitch | — |
| **Cláudio Correa** (matrícula não informada) | Modelador UML | Casos de uso, diagrama de classes, objetos, sequência, comunicação, atividades e estados | `04-casos-de-uso.md`, `05-modelo-de-dominio.md`, `06-diagramas-comportamentais.md`, `.puml` correspondentes |
| **Glebson S. Dos S Júnior** (2250108564) | Engenheiro de dados e qualidade | DER, modelo relacional, DDL, dicionário, mapeamento objeto-relacional, plano ISO 25010 e testes conceituais | `08-persistencia.md`, `ddl-mysql.sql`, `09-qualidade-e-normas.md`, `13-der.puml` |
| **Tarcísio O. Santana** (2250107773) | Documentação, processo e apresentação | Consolidação do dossiê, requisitos e rastreabilidade, autoavaliação 330xx/12207, README, checklist, roteiro e slides | `00-capa-e-resumo.md`, `02-stakeholders-glossario.md`, `03-requisitos-e-regras.md`, `10-processo-e-capacidade.md`, `11-rastreabilidade.md`, `pitch/*`, `README.md`, `checklist-final.md` |
| **Theo Tavares Argolo** (2250105092) | Analista de segurança, inovação e ética | Módulo de triagem de risco com consentimento, regras RN-010…RN-018, revisão ética e demonstração da inovação | `05-sequencia-triagem.puml`, `07-atividades.puml`, seções de inovação em `03-requisitos-e-regras.md` e `04-casos-de-uso.md` |

## 2. Atuação por etapa do projeto

Legenda: **R** = responsável pela etapa; **C** = colaborou; **V** = revisou; **—** = não participou.

| Etapa (item 20) | Guilherme L. | Cláudio | Glebson | Tarcísio | Theo |
|---|---|---|---|---|---|
| 1. Compreender o problema e delimitar o sistema | **R** | C | C | V | C |
| 2. Levantar requisitos, regras, atores e casos | V | **R** | C | **R** | C (segurança) |
| 3. Construir modelo de domínio e persistência | C | **R** (domínio) | **R** (persistência) | V | C (RN-010…018) |
| 4. Modelar comportamento e arquitetura | **R** (arquitetura) | **R** (comportamento) | C | V | C (triagem) |
| 5. Aplicar qualidade e revisar consistência | C | C | **R** (ISO 25010) | **R** (rastreabilidade) | C (ética/consentimento) |
| 6. Consolidar dossiê e gravar o pitch | V | C | C | **R** | C (fala da inovação) |

> O Aluno 2 (Guilherme Santana) não aparece nesta matriz por não ter participado de nenhuma etapa.

## 3. Atuação transversal

| Tema | Como cada integrante contribuiu |
|---|---|
| Revisão cruzada | Tarcísio coordenou a matriz; Guilherme revisou arquitetura; Cláudio revisou mensagens; Glebson revisou tabelas; Theo revisou consentimento e regras éticas |
| Decisões de modelagem | Guilherme registrou ADRs; Cláudio justificou herança/composição; Glebson justificou normalização e TPT; Tarcísio ligou decisões a requisitos; Theo justificou notificação condicionada ao consentimento |
| Segurança e ética | Todos os cinco participantes revisaram RN-010 a RN-018; Glebson validou a ausência de dados reais no DDL; Tarcísio validou os critérios de aceite de consentimento; Theo coordenou a revisão ética da triagem |
| Apresentação | Guilherme faz abertura, questão, arquitetura, decisões e encerramento; Cláudio apresenta atores, casos de uso, classes e estados; Glebson apresenta persistência, DDL, desempenho e limitações; Tarcísio apresenta normas, processo e rastreabilidade e controla os slides; Theo apresenta a inovação e o consentimento |
| Controle de versão | Tarcísio organizou pastas e README; todos os commits foram feitos por funcionalidade/etapa |

## 4. Declaração de participação

Declaramos que os integrantes **1, 3, 4, 5 e 6** participaram das etapas indicadas, com as funções descritas. O integrante **2** consta nesta lista apenas para fins de registro, conforme o item 19 do enunciado, e **não participou** da elaboração.

| # | Nome completo | Matrícula | Situação | Assinatura / confirmação |
|---:|---|---|---|---|
| 1 | Guilherme Luis Paixão Costa | 2250104461 | Participante | ________________ |
| 2 | Guilherme Santana | não informada | **Não participou** | ________________ |
| 3 | Cláudio Correa | não informada | Participante | ________________ |
| 4 | Glebson S. Dos S Júnior | 2250108564 | Participante | ________________ |
| 5 | Tarcísio O. Santana | 2250107773 | Participante | ________________ |
| 6 | Theo Tavares Argolo | 2250105092 | Participante | ________________ |

## 5. Registro de não participação

| Campo | Registro |
|---|---|
| Integrante | Aluno 2 — Guilherme Santana |
| Matrícula | Não informada pelo próprio aluno |
| Situação | Não participou da elaboração do dossiê, não produziu artefatos, não respondeu às solicitações do grupo e não participou do pitch |
| Tratamento no pitch | As falas previstas para ele foram redistribuídas entre os cinco participantes, mantendo a duração total de 5:00 |
| Tratamento no dossiê | Permanece listado neste relatório para atendimento ao item 19; nenhuma autoria lhe é atribuída |

> Registro feito pelo grupo em 01/12/2026. A matrícula de Cláudio Correa também ficou pendente de envio pelo próprio integrante até o fechamento desta versão.
