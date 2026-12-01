# AV3 — PROJETO DE MODELAGEM

## Modelagem Orientada a Objetos de uma Plataforma para Psicólogos

**PsiConecta:** especificação, UML, persistência, qualidade e processos do ciclo de vida de software

| Componente | Definição |
|---|---|
| Unidade curricular | Modelagem Orientada a Objetos |
| Modalidade | Projeto em grupo — AV3 |
| Valor | 10,0 pontos |
| Produto | Dossiê completo e rastreável de modelagem do sistema |
| Notação principal | UML 2.x (ISO/IEC 19505-2:2012) e modelo relacional de persistência |
| Entrega | Dossiê, fontes editáveis, script DDL, roteiro/slides do pitch e relatório de equipe |
| Versão do dossiê | 1.0 |
| Turma | ____________ |
| Professor(a) | CELSO BARRETO |
| Data de entrega | ____ / ____ / ______ |

### Identificação da equipe

| Integrante | Matrícula | Função principal | Atuação resumida |
|---|---|---|---|
| Guilherme Luis Paixão Costa | 2250104461 | Líder de projeto e arquitetura | Visão, fronteiras, pacotes, componentes, implantação e decisões |
| Guilherme Santana | não informada | Não participou | Não contribuiu com a elaboração nem com o pitch; listado apenas para atendimento ao item 19 |
| Cláudio Correa | não informada | Modelador UML | Casos de uso, classes, objetos, sequência, comunicação, atividades e estados |
| Glebson S. Dos S Júnior | 2250108564 | Engenheiro de dados e qualidade | DER, modelo relacional, DDL, dicionário, ISO 25010 e testes conceituais |
| Tarcísio O. Santana | 2250107773 | Documentação e apresentação | Consolidação do dossiê, processo/330xx, roteiro e slides do pitch |
| Theo Tavares Argolo | 2250105092 | Segurança, inovação e ética | Triagem de risco com consentimento, regras RN-010…RN-018, revisão ética e demonstração da inovação |

> O relatório completo de funções e atuação por etapa está em `../relatorio-equipe/funcoes-e-atuacao.md`. Dos 6 integrantes listados, **5 participaram** da elaboração; a ausência do Aluno 2 está registrada na seção 5 daquele relatório.

---

## Resumo executivo

A organização contratante reúne psicólogos clínicos, organizacionais, escolares, hospitalares, sociais, jurídicos, esportivos e de outras áreas. Hoje, cadastros, permissões, agenda, atendimentos e documentos estão espalhados em planilhas e ferramentas sem integração, sem uma visão clara de quem pode acessar cada informação.

Este dossiê responde à questão norteadora da AV3 — **como a Modelagem Orientada a Objetos pode reduzir ambiguidades e transformar necessidades reais de psicólogos em uma especificação consistente, rastreável, segura e pronta para orientar o desenvolvimento de software?** — por meio de um modelo único do sistema **PsiConecta**, com:

- **17 requisitos funcionais**, **12 requisitos não funcionais** e **18 regras de negócio**, com identificadores estáveis;
- **19 casos de uso** com atores, relacionamentos `include`/`extend`/generalização e especificações textuais;
- **19 classes de domínio** com responsabilidades, visibilidade, multiplicidades, herança, composição e agregação;
- **16 artefatos gráficos** (15 diagramas UML + 1 DER) em fontes PlantUML editáveis e exportações SVG;
- **persistência relacional completa**: DER, 20 tabelas, dicionário de dados, mapeamento objeto-relacional e script DDL MySQL 8;
- **inovação modelada**: módulo *Triagem de Risco com Consentimento*, que classifica sinais de risco, exige consentimento válido para encaminhamento e registra auditoria de cada ação sensível;
- **plano de qualidade** com as nove características da ISO/IEC 25010:2023 e critérios mensuráveis, complementado pela ISO/IEC 25019:2023;
- **autoavaliação de processo** baseada na família ISO/IEC 330xx e no ciclo de vida da ISO/IEC/IEEE 12207:2026;
- **matriz de rastreabilidade** bidirecional sem elementos órfãos, ligando problema → requisito → caso de uso → classe → mensagem → tabela → qualidade → teste.

### Resultado esperado

Outra equipe deve ser capaz de ler apenas este dossiê, compreender o domínio, as regras, os estados, as interações e a persistência, e iniciar a implementação sem precisar perguntar ao autor. A coerência entre os artefatos — e não a quantidade isolada de diagramas — é a principal evidência de qualidade deste trabalho.

### Aviso ético e legal

Não há **nenhum dado real de paciente** neste dossiê. Nomes, códigos e descrições são fictícios e categóricos. O modelo de triagem é uma estrutura conceitual de registro e encaminhamento; não substitui instrumentos clínicos validados nem a decisão profissional.
