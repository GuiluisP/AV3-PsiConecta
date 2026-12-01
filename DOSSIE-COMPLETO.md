# DOSSIÊ DE MODELAGEM ORIENTADA A OBJETOS — PsiConecta (AV3)

> Versão consolidada para leitura única. Os capítulos também estão separados em `dossie/`. As fontes editáveis dos diagramas estão em `diagramas/plantuml/`.


---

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


---

# 1. Contexto, situação-problema, escopo e fronteiras

## 1.1 Contexto

Equipes de desenvolvimento costumam começar a programar antes de compreender o problema, os usuários, as regras e as responsabilidades dos objetos. O resultado é código difícil de manter: classes sem coesão, relacionamentos incorretos, regras duplicadas e banco incompatível com o domínio.

Nesta AV3, a equipe atua como analista e projetista de uma plataforma para psicólogos de diferentes áreas. O produto **não é o sistema programado**, mas um conjunto integrado de modelos que valida a solução e orienta a futura implementação. A modelagem é a ponte entre o problema e o código: outra equipe deve conseguir implementar o sistema usando somente este dossiê.

## 1.2 Situação-problema

Uma organização que reúne psicólogos clínicos, organizacionais, escolares, hospitalares, sociais, jurídicos, esportivos e de outras áreas necessita de uma plataforma unificada. Atualmente:

- cadastros e vínculos estão em planilhas dispersas;
- permissões são informais e não rastreáveis;
- agenda e atendimentos não conversam entre si;
- documentos administrativos não têm controle de acesso;
- não existe visão clara de quem pode acessar cada informação nem de como as entidades se relacionam.

**Questão do problema:** como modelar uma plataforma flexível e segura para profissionais de Psicologia, garantindo que todos os diagramas, requisitos, regras, dados e critérios de qualidade descrevam o mesmo produto?

## 1.3 Objetivo do sistema

Oferecer um ambiente único para identidade e acesso, administração, gestão de psicólogos, clientes/pacientes, agenda, registro conceitual de atendimentos e triagem de risco com consentimento, com segurança, auditoria e rastreabilidade desde o projeto.

## 1.4 Escopo mínimo atendido

| Módulo | Responsabilidade modelada | Evidência |
|---|---|---|
| Identidade e acesso | Login, usuários, perfis, permissões, ativação e bloqueio | RF-001 a RF-003, UC-001 a UC-003, classes `Usuario`, `Perfil`, `Permissao` |
| Administração | Painel geral, gestão de usuários, profissionais, clientes e auditoria | RF-002, RF-004, RF-005, RF-015, RF-016, UC-015, UC-016 |
| Psicólogos | Perfil profissional, área de atuação e vínculo com clientes | RF-004, RF-006, classes `Psicologo`, `AreaAtuacao`, `Vinculo` |
| Clientes/pacientes | Cadastro administrativo, situação e vínculo com psicólogo | RF-005, RF-006, classe `Cliente` |
| Agenda | Disponibilidade, agendamento, confirmação, cancelamento e situação | RF-007 a RF-009, UC-007 a UC-009, `Disponibilidade`, `Agendamento` |
| Atendimento | Registro conceitual e histórico, sem dados reais | RF-010, RF-011, `Atendimento`, `RegistroEvolucao` |
| Inovação | Triagem de risco com consentimento e encaminhamento | RF-012 a RF-014, UC-012 a UC-014, `TriagemRisco`, `Consentimento`, `Notificacao`, `PlanoSeguranca` |

## 1.5 Fronteiras do sistema

**Dentro da fronteira (PsiConecta):**

- autenticação e autorização internas (RBAC);
- cadastro e manutenção de usuários, perfis, profissionais, psicólogos e clientes;
- vínculos, disponibilidade, agendamentos e situações;
- registro conceitual de atendimentos e evoluções;
- triagem de risco, plano de segurança, consentimento e notificações gerenciadas;
- auditoria, indicadores agregados e documentos administrativos.

**Fora da fronteira (ambiente):**

- serviço externo de e-mail/SMS/push (`Serviço de Notificação Externo`);
- provedor de identidade corporativa, se adotado no futuro (não modelado como ator principal);
- ferramentas de prontuário clínico de terceiros (integração futura, fora desta versão);
- equipe jurídica/comitê de ética, representada como *stakeholder* externo e destinatário de encaminhamentos autorizados.

A fronteira está representada no diagrama de contexto: `../diagramas/plantuml/01-contexto.puml` (`../diagramas/exportados/01-contexto.svg`).

## 1.6 Stakeholders e atores resumidos

| Stakeholder | Interesse principal | Tipo |
|---|---|---|
| Organização contratante | Unificar cadastros, permissões e agenda | Interno |
| Administrador geral | Gerenciar usuários, perfis, permissões e auditoria | Ator primário |
| Psicólogos das diversas áreas | Gerenciar perfil, agenda, vínculos e atendimentos | Ator primário |
| Atendente | Fazer cadastros e consultas administrativas | Ator secundário |
| Cliente/paciente | Consultar informações disponibilizadas a ele e decidir sobre consentimento | Ator secundário |
| Comitê de ética / responsável de segurança | Receber encaminhamentos de risco autorizados | Stakeholder externo |
| Serviço externo de notificação | Entregar mensagens de e-mail/SMS | Sistema externo |

A definição completa de atores e responsabilidades está em `02-stakeholders-glossario.md`.

## 1.7 Premissas

- **P1.** A organização possui pelo menos um administrador geral com autoridade para criar perfis e permissões.
- **P2.** Psicólogos possuem registro profissional válido (CRP) informado no cadastro.
- **P3.** O sistema é multiusuário e multiprocesso, com acesso por navegador e dispositivos móveis.
- **P4.** A base de dados é relacional (MySQL 8 ou compatível).
- **P5.** A implementação futura usará autenticação com hash de senha e canais criptografados.
- **P6.** A escala prevista é de até 300 profissionais, 5.000 clientes e 100 usuários concorrentes no pico.

## 1.8 Restrições

- **R1.** É proibido registrar dados reais de pacientes neste dossiê e no sistema de exemplo.
- **R2.** O administrador nunca visualiza senhas em texto puro (RN-014, RNF-001).
- **R3.** Normas retiradas (ISO/IEC 9126-1:2001 e ISO/IEC 15504) devem ser tratadas apenas como referência histórica.
- **R4.** A entrega deve conter arquivos editáveis dos diagramas e histórico de versões.
- **R5.** O vídeo-pitch deve ter no mínimo dois alunos falando e corresponder aos artefatos entregues.
- **R6.** Equipes com **mais de seis alunos** são penalizadas; esta equipe tem **seis integrantes**, portanto está dentro do limite.

## 1.9 Decisões de escopo e não escopo

| Tema | Decisão | Justificativa |
|---|---|---|
| Prontuário clínico completo | Fora do escopo | Risco legal e ético; o sistema registra apenas resumo conceitual |
| Instrumentos de avaliação psicológica validados | Fora do escopo | Exige validação científica e critérios regulatórios específicos |
| Triagem de risco | **Dentro do escopo** como registro estruturado de sinais e encaminhamento | É a inovação do grupo e exercita segurança, consentimento e auditoria |
| Integração com agenda externa | Fora do escopo nesta versão | Modelada como sistema externo no diagrama de contexto, sem detalhamento |
| Relatórios individuais de pacientes | Fora do escopo | Apenas indicadores agregados e anônimos (RF-016, RN-017) |

## 1.10 Qualidade do texto de contexto

Os elementos deste capítulo são rastreáveis: a questão do problema alimenta `RF-001`–`RF-017`; as restrições R1–R6 alimentam `RN-010`, `RN-014`, `RNF-001`, `RNF-003`, `RNF-011` e o plano de qualidade (capítulo 9).


---

# 2. Mapa de stakeholders, atores e glossário do domínio

## 2.1 Mapa de stakeholders

| Stakeholder | Papel no sistema | Poder / Interesse | Concern (ISO/IEC/IEEE 42010:2022) | Como o modelo atende |
|---|---|---|---|---|
| Organização contratante | Patrocinadora | Alto / Alto | Unificação, governança, custo | Visão única, pacotes, auditoria |
| Administrador geral | Operador e gestor de acesso | Alto / Alto | Segurança, integridade, rastreabilidade | UC-002, UC-003, UC-015, `Perfil`, `Auditoria` |
| Psicólogo (todas as áreas) | Usuário principal | Médio / Alto | Agenda, vínculos, registro conceitual, agilidade | UC-004 a UC-014, `Psicologo`, `Agendamento`, `TriagemRisco` |
| Atendente | Usuário operacional | Baixo / Médio | Cadastro e consulta sem dados restritos | UC-004, UC-005, UC-008, permissões restritas |
| Cliente/paciente | Usuário final e titular dos dados | Baixo / Alto | Privacidade, consentimento, clareza | UC-013, `Consentimento`, `Cliente` |
| Comitê de ética / responsável de segurança | Destinatário autorizado | Médio / Alto | Encaminhamento de risco, sigilo | UC-014, `Notificacao`, `PlanoSeguranca` |
| Equipe de desenvolvimento futura | Consumidora do dossiê | Médio / Alto | Compreensão e implementabilidade | Diagramas, DDL, dicionário, matriz |
| Serviço externo de notificação | Sistema integrado | Baixo / Baixo | Interface e confiabilidade | `INotificador`, `Notificacao`, RNF-006 |

## 2.2 Atores definidos no documento

| Ator | Definição | Responsabilidades | Casos de uso |
|---|---|---|---|
| **Administrador** | Usuário com permissões plenas de governança | Gerenciar usuários, perfis, permissões, profissionais e clientes; consultar auditoria; executar operações autorizadas; **não visualiza senhas em texto puro** | UC-001 a UC-006, UC-009, UC-011, UC-015 a UC-017 |
| **Psicólogo** | Profissional com registro válido e vínculos ativos | Gerenciar perfil, disponibilidade, agenda, vínculos, atendimentos, triagem e consentimento dos clientes vinculados | UC-001, UC-004 a UC-014, UC-017 a UC-019 |
| **Atendente** (opcional) | Usuário administrativo de apoio | Cadastrar e consultar profissionais/clientes e agendar, sem acesso a conteúdo restrito de atendimento ou triagem | UC-001, UC-004, UC-005, UC-008, UC-017, UC-018 |
| **Cliente/paciente** (opcional) | Titular do cadastro administrativo | Consultar informações disponibilizadas a ele e conceder/revogar consentimento | UC-001, UC-009, UC-011, UC-013, UC-019 |
| **Serviço externo** | Sistema de e-mail/SMS/push | Receber solicitações de notificação e informar resultado de entrega | UC-014 |
| **Usuário autenticado** (generalização) | Super-tipo dos atores internos | Representar responsabilidade comum de autenticar-se | UC-001 (herdado por Administrador, Psicólogo, Atendente e Cliente) |

**Regra de consistência atendida:** todo ator do diagrama de casos de uso está definido nesta tabela. A generalização é justificada porque os quatro atores internos compartilham identidade, autenticação e bloqueio (`Usuario`), mas diferem nas permissões (`Perfil`).

Fonte editável: `../diagramas/plantuml/02-casos-de-uso.puml`.

## 2.3 Glossário do domínio

| Termo | Significado no sistema | Origem / relacionamento |
|---|---|---|
| **PsiConecta** | Nome do produto modelado: plataforma unificada de gestão para psicólogos | Visão (capítulo 1) |
| **Usuário** | Identidade que autentica no sistema; possui e-mail, hash de senha e estado (ativo, bloqueado, inativo) | Classe `Usuario`, RF-001, RF-002 |
| **Perfil** | Conjunto nomeado de permissões atribuído a usuários (RBAC) | `Perfil`, RF-003, RN-003 |
| **Permissão** | Direito elementar sobre uma operação ou módulo, identificado por código | `Permissao`, RF-003 |
| **Auditoria** | Registro imutável de operação sensível: ator, ação, entidade, identificador, hora e IP | `Auditoria`, RF-015, RN-013 |
| **Pessoa** | Abstração de dados comuns a profissionais e clientes (nome, código administrativo) | Classe abstrata `Pessoa` |
| **Profissional** | Abstração de pessoa que atua na organização; possui registro e área de atuação | Classe abstrata `Profissional` |
| **Psicólogo** | Profissional com CRP, especialidades e disponibilidade; atende clientes vinculados | `Psicologo`, RF-004, RN-004 |
| **Área de atuação** | Categoria que caracteriza a prática: clínica, organizacional, escolar, hospitalar, social, jurídica, esportiva ou outra | `AreaAtuacao`, RF-004 |
| **Cliente/paciente** | Pessoa com cadastro administrativo e situação (Ativo, Inativo, Suspenso), vinculada a um psicólogo | `Cliente`, RF-005 |
| **Vínculo** | Relação ativa entre psicólogo e cliente, com início, fim e situação | `Vinculo`, RF-006, RN-005 |
| **Disponibilidade** | Janela recorrente ou pontual em que o psicólogo aceita agendamentos | `Disponibilidade`, RF-007 |
| **Agendamento** | Reserva de horário para atendimento, com situação: Agendado, Confirmado, Realizado, Cancelado ou Falta | `Agendamento`, RF-008, RF-009 |
| **Atendimento** | Registro conceitual de uma sessão realizada, com resumo e evoluções; sem dados clínicos reais | `Atendimento`, RF-010, RN-010 |
| **Registro de evolução** | Anotação conceitual acrescentada a um atendimento; parte do agregado do atendimento | `RegistroEvolucao` (composição) |
| **Triagem de risco** | Registro estruturado de sinais observados durante o atendimento, classificado em Baixo, Moderado ou Alto | `TriagemRisco`, RF-012, RN-011 — **inovação** |
| **Sinal de risco** | Categoria observável (ex.: ideação suicida, autolesão, violência, grave descompensação), nunca um dado clínico livre | Atributo `sinais` de `TriagemRisco`, RN-010 |
| **Nível de risco** | Classificação determinística resultante dos sinais registrados | Enum `NivelRisco`, RN-011 |
| **Plano de segurança** | Conjunto de medidas e contatos autorizados definidos a partir de uma triagem | `PlanoSeguranca`, RF-012 |
| **Consentimento** | Autorização explícita, com versão do termo, para compartilhar informação ou enviar notificação; pode ser revogada | `Consentimento`, RF-013, RN-012, RN-018 |
| **Notificação** | Mensagem enviada a destinatário autorizado por e-mail/SMS/push, com situação e tentativas | `Notificacao`, RF-014 |
| **Documento** | Arquivo administrativo vinculado ao cliente (sem conteúdo clínico real) | `Documento`, RF-017, RN-016 |
| **Indicador agregado** | Métrica anônima calculada sobre atendimentos e agenda, com mínimo de 5 registros | RF-016, RN-017 |
| **Operação sensível** | Ação que altera acesso, vínculo, atendimento, triagem, consentimento ou notificação e exige auditoria | RN-013 |
| **Exclusão lógica** | Inativação de registro em vez de remoção física, para preservar histórico e integridade | RN-015 |
| **Teste conceitual** | Verificação descrita no dossiê, executável na implementação futura | `CT-001`…`CT-012` |

## 2.4 Convenções de modelagem adotadas

1. **Nomes em Portuguese do domínio**, com nomes de classes no singular e em `PascalCase`.
2. **Visibilidade explícita**: `-` privado, `+` público, `#` protegido.
3. **Multiplicidades** em todas as associações relevantes (ex.: `1` .. `*`).
4. **Composição** apenas quando há dependência de ciclo de vida (`Atendimento` → `RegistroEvolucao`, `TriagemRisco` → `PlanoSeguranca`); **agregação** para `Perfil` → `Permissao`.
5. **Herança** somente com relação “é um” genuína: `Pessoa` ← `Profissional`/`Cliente`; `Profissional` ← `Psicologo`.
6. **Interfaces** para contratos substituíveis (`INotificador`, `IRepositorio<T>`, `IAuditavel`).
7. **Sem dados reais**: todos os exemplos são fictícios e categóricos.


---

# 3. Requisitos, regras de negócio, histórias e critérios de aceite

Os identificadores desta página são a âncora do dossiê: todos aparecem na matriz de rastreabilidade (`11-rastreabilidade.md`) e nos testes conceituais ao final deste capítulo.

## 3.1 Requisitos funcionais

| ID | Requisito | Ator principal | UC | Critério de aceite resumido |
|---|---|---|---|---|
| **RF-001** | Autenticar usuário por e-mail e senha, com bloqueio após falhas repetidas | Todos os internos | UC-001 | CT-01 |
| **RF-002** | Cadastrar, editar, ativar, bloquear e inativar usuário, associando um perfil | Administrador | UC-002 | CT-02 |
| **RF-003** | Criar perfis e atribuir/revogar permissões por módulo | Administrador | UC-003 | CT-02 |
| **RF-004** | Cadastrar e atualizar profissional com registro (CRP), área de atuação e modalidade | Administrador, Atendente | UC-004 | CT-03 |
| **RF-005** | Cadastrar e atualizar cliente/paciente com código administrativo e situação | Administrador, Atendente | UC-005 | CT-03 |
| **RF-006** | Criar, renovar e encerrar vínculo entre psicólogo e cliente, permitindo histórico | Administrador, Psicólogo | UC-006 | CT-04 |
| **RF-007** | Definir, ajustar e consultar disponibilidade recorrente do psicólogo | Psicólogo | UC-007 | CT-05 |
| **RF-008** | Verificar disponibilidade livre e criar agendamento para cliente vinculado | Psicólogo, Atendente, Cliente | UC-008 | CT-05 |
| **RF-009** | Confirmar ou cancelar agendamento, registrando motivo e situação resultante | Psicólogo, Cliente, Administrador | UC-009 | CT-06 |
| **RF-010** | Registrar atendimento conceitual com evoluções, sem dados clínicos reais | Psicólogo | UC-010 | CT-07 |
| **RF-011** | Consultar histórico conceitual de atendimentos do cliente vinculado | Psicólogo, Administrador | UC-011 | CT-07 |
| **RF-012** | Registrar triagem de risco com nível, sinais categóricos e plano de segurança | Psicólogo | UC-012 | CT-08 |
| **RF-013** | Conceder, renovar e revogar consentimento do cliente, com versão do termo | Cliente, Psicólogo | UC-013 | CT-09 |
| **RF-014** | Encaminhar notificação ao responsável autorizado quando houver risco alto e consentimento válido | Psicólogo, Serviço externo | UC-014 | CT-09 |
| **RF-015** | Registrar e consultar trilha de auditoria de operações sensíveis | Administrador | UC-015 | CT-10 |
| **RF-016** | Gerar indicadores agregados e anônimos de agenda e atendimentos | Administrador | UC-016 | CT-11 |
| **RF-017** | Vincular documento administrativo ao cliente, sem conteúdo clínico real | Administrador, Atendente | UC-017 | CT-12 |

## 3.2 Requisitos não funcionais

| ID | Requisito | Critério mensurável | Qualidade (ISO/IEC 25010:2023) | Evidência no modelo |
|---|---|---|---|---|
| **RNF-001** | Senhas armazenadas somente como hash com salt, nunca exibidas | Campo `senha_hash`; nenhuma operação retorna senha; algoritmo Argon2id ou bcrypt | Segurança | `Usuario.senhaHash`, RN-014, DDL `usuario.senha_hash` |
| **RNF-002** | Autorização RBAC com negação por padrão | Toda operação sensível valida `pode()`; negado quando sem permissão | Segurança | `ServicoAutorizacao`, `Perfil.possuiPermissao()` |
| **RNF-003** | Trilha de auditoria imutável por 5 anos | Tabela `auditoria` somente inserção; retenção configurada; 100% das operações sensíveis registradas | Segurança / Confiabilidade | `Auditoria`, UC-015, RN-013 |
| **RNF-004** | Consultas de agenda com p95 < 500 ms para 100 usuários concorrentes | Índice `(psicologo_id, inicio)` em `agendamento` e `(psicologo_id, dia_semana)` em `disponibilidade` | Eficiência de desempenho | DDL, Diagrama de implantação (réplica de leitura) |
| **RNF-005** | Disponibilidade de 99,5% em horário comercial; backup diário e restauração testada | 1 restauração por mês em ambiente de teste; RPO 24 h, RTO 4 h | Confiabilidade | Diagrama de implantação, plano de qualidade Q-05 |
| **RNF-006** | API REST documentada em OpenAPI e compatível com navegadores atuais | Contrato versionado `/api/v1`; dois clientes distintos consumindo o mesmo contrato | Compatibilidade | Diagrama de componentes, interface `IApiPsiConecta` |
| **RNF-007** | Interface acessível (WCAG 2.2 AA): contraste, foco, mensagens de erro claras | 0 erros críticos em roteiro de verificação; todos os campos com rótulo | Capacidade de interação | Especificações de UC, fluxos alternativos |
| **RNF-008** | TLS 1.2+ em trânsito e criptografia AES-256 em repouso para documentos | Teste de varredura sem protocolo obsoleto; arquivo cifrado no armazenamento | Segurança | Diagrama de implantação, `Documento.uri` |
| **RNF-009** | Logs e auditoria sem dados sensíveis; mascaramento de e-mail e código de cliente | Nenhum e-mail completo ou código de cliente em texto de log | Segurança | `Auditoria.detalhes`, RN-013 |
| **RNF-010** | Acoplamento entre pacotes limitado às dependências declaradas | Nenhuma seta invertida no diagrama de pacotes; `dominio` não depende de `infraestrutura` | Manutenibilidade | Diagrama de pacotes, DIP |
| **RNF-011** | Rastreabilidade bidirecional requisito ↔ UC ↔ classe ↔ tabela ↔ teste | 100% dos RF com pelo menos uma linha na matriz; 0 órfãos | Manutenibilidade | Capítulo 11 |
| **RNF-012** | Exceções com mensagens claras e estados recuperáveis | Todo fluxo de exceção dos UCs tem ação de recuperação definida | Confiabilidade / Capacidade de interação | Especificações de UC, máquina de estados |

## 3.3 Regras de negócio

| ID | Regra | Origem | Validação |
|---|---|---|---|
| **RN-001** | Somente usuário ativo e não bloqueado pode autenticar | RF-001 | CT-01 |
| **RN-002** | Após 3 falhas consecutivas a conta é bloqueada; o desbloqueio é feito só por administrador | RF-001, RF-002 | CT-01 |
| **RN-003** | Um perfil pode ter várias permissões e uma permissão pode pertencer a vários perfis (N:N) | RF-003 | CT-02 |
| **RN-004** | Registro profissional (CRP) é único e obrigatório para psicólogo ativo | RF-004 | CT-03 |
| **RN-005** | Um cliente mantém no máximo um vínculo ativo com um psicólogo por vez; vínculos antigos são encerrados e preservados | RF-006 | CT-04 |
| **RN-006** | Agendamento só é criado se houver vínculo ativo e disponibilidade livre no intervalo | RF-007, RF-008 | CT-05 |
| **RN-007** | Confirmar/cancelar é permitido a participantes do vínculo ou ao administrador | RF-009 | CT-06 |
| **RN-008** | Cancelamento até 2 horas antes do início; depois disso, o sistema registra falta ou cancelamento tardio | RF-009 | CT-06 |
| **RN-009** | Atendimento só é registrado para agendamento confirmado ou realizado | RF-010 | CT-07 |
| **RN-010** | É proibido registrar dado clínico real; apenas resumo conceitual e sinais categóricos | Restrição R1 | CT-07, CT-08 |
| **RN-011** | Triagem é classificada em Baixo, Moderado ou Alto por regra determinística sobre os sinais registrados | RF-012 | CT-08 |
| **RN-012** | Notificação externa de risco alto exige consentimento ativo e vigente; revogação bloqueia o envio | RF-013, RF-014 | CT-09 |
| **RN-013** | Toda operação sensível gera auditoria com ator, ação, entidade, ID, timestamp e IP mascarado | RF-015, RNF-003 | CT-10 |
| **RN-014** | Nenhuma tela, relatório ou log exibe senha em texto puro | RNF-001 | CT-01, CT-10 |
| **RN-015** | Entidades sensíveis são inativadas, nunca excluídas fisicamente; evoluções e auditoria são somente leitura | RNF-003 | CT-10, CT-12 |
| **RN-016** | Documento é visível apenas ao cliente titular, ao psicólogo vinculado e ao administrador | RF-017 | CT-12 |
| **RN-017** | Indicadores agregados só são exibidos quando há no mínimo 5 registros na fonte | RF-016 | CT-11 |
| **RN-018** | Consentimento registra versão do termo; revogação prevalece sobre concessão anterior | RF-013 | CT-09 |

### 3.3.1 Regra de classificação da triagem (detalhamento de RN-011)

| Sinais registrados | Nível resultante | Ação prevista |
|---|---|---|
| Nenhum sinal selecionado | Baixo | Registrar e encerrar triagem |
| 1–2 sinais de alerta moderado (ex.: isolamento, perda de funcionalidade) | Moderado | Definir plano de segurança e acompanhar |
| Presença de sinal crítico (ideação suicida, autolesão, violência iminente) ou ≥ 3 sinais moderados | Alto | Plano de segurança + notificação ao responsável autorizado **se** consentimento válido |

> A regra é determinística e auditável: o sistema registra `sinais`, `nivel` e a versão da regra aplicada. Ela não substitui o julgamento do profissional, que pode registrar observação conceitual complementar.

## 3.4 Histórias de usuário e critérios de aceite

### H-01 — Autenticação segura (RF-001, RN-001, RN-002, RN-014)

**Como** usuário da plataforma, **quero** entrar com meu e-mail e senha, **para** acessar apenas as funções do meu perfil.

- **CA-01.1 (CT-01):** *Dado* um usuário ativo com credenciais válidas, *quando* autentico, *então* recebo uma sessão autorizada e a auditoria registra `LOGIN`.
- **CA-01.2 (CT-01):** *Dado* três tentativas inválidas consecutivas, *quando* tento novamente, *então* a conta é bloqueada e a mensagem orienta a contatar o administrador.
- **CA-01.3 (CT-01):** *Dado* um usuário bloqueado ou inativo, *quando* tento autenticar, *então* o acesso é negado e nenhuma senha é exibida.

### H-02 — Criar e confirmar agendamento (RF-006, RF-007, RF-008, RN-005, RN-006)

**Como** psicólogo, **quero** oferecer horários e agendar sessões para clientes vinculados, **para** organizar minha agenda sem conflitos.

- **CA-02.1 (CT-05):** *Dado* disponibilidade livre e vínculo ativo, *quando* crio o agendamento, *então* ele nasce no estado `Agendado` e ocupa o intervalo.
- **CA-02.2 (CT-05):** *Dado* intervalo já ocupado, *quando* tento agendar, *então* o sistema recusa e informa o conflito.
- **CA-02.3 (CT-04):** *Dado* um cliente sem vínculo ativo, *quando* tento agendar, *então* a operação é negada.

### H-03 — Cancelar com regra de prazo (RF-009, RN-007, RN-008)

**Como** cliente vinculado, **quero** cancelar uma sessão, **para** liberar o horário quando não puder comparecer.

- **CA-03.1 (CT-06):** *Dado* cancelamento com mais de 2 horas de antecedência, *quando*confirmo, *então* o estado vira `Cancelado` e o motivo é registrado.
- **CA-03.2 (CT-06):** *Dado* cancelamento dentro das 2 horas, *quando* confirmo, *então* o sistema registra `CancelamentoTardio` e mantém a auditoria.
- **CA-03.3 (CT-06):** *Dado* usuário sem vínculo com o agendamento, *quando* tenta cancelar, *então* recebe negação por autorização.

### H-04 — Registro conceitual do atendimento (RF-010, RF-011, RN-009, RN-010)

**Como** psicólogo, **quero** registrar um resumo conceitual da sessão realizada, **para** consultar o histórico sem expor dados clínicos reais.

- **CA-04.1 (CT-07):** *Dado* agendamento confirmado, *quando* registro o atendimento e finalizo, *então* o estado vira `Finalizado` e o agendamento vira `Realizado`.
- **CA-04.2 (CT-07):** *Dado* texto com dado identificável de paciente, *quando* tento salvar, *então* o sistema rejeita e explica a restrição (RN-010).
- **CA-04.3 (CT-07):** *Dado* psicólogo sem vínculo com o cliente, *quando* consulta o histórico, *então* não recebe os registros.

### H-05 — Triagem de risco com consentimento (RF-012, RF-013, RF-014, RN-011, RN-012, RN-018) — **INOVAÇÃO**

**Como** psicólogo, **quero** registrar sinais de risco durante o atendimento e encaminhar ao responsável autorizado **somente com consentimento válido**, **para** agir com rapidez sem violar a privacidade do cliente.

- **CA-05.1 (CT-08):** *Dado* um sinal crítico marcado, *quando* registrar a triagem, *então* o nível calculado é `Alto` e um plano de segurança é criado.
- **CA-05.2 (CT-09):** *Dado* risco alto e consentimento ativo com termo vigente, *quando* encaminho, *então* uma notificação é criada e enviada ao destinatário autorizado.
- **CA-05.3 (CT-09):** *Dado* consentimento revogado, *quando* tento encaminhar, *então* o envio é bloqueado, a triagem permanece registrada e a auditoria registra a tentativa.
- **CA-05.4 (CT-08):** *Dado* nenhum sinal, *quando* registro a triagem, *então* o nível é `Baixo` e nenhuma notificação é gerada.

### H-06 — Auditoria e indicadores (RF-015, RF-016, RN-013, RN-017)

**Como** administrador, **quero** consultar auditoria e indicadores agregados, **para** governar o sistema sem acessar dados clínicos individuais.

- **CA-06.1 (CT-10):** *Dado* uma operação sensível realizada, *quando* consulto a auditoria, *então* encontro ator, ação, entidade, data e IP mascarado.
- **CA-06.2 (CT-11):** *Dado* menos de 5 registros na fonte, *quando* solicito o indicador, *então* o painel exibe “dados insuficientes” em vez do número.
- **CA-06.3 (CT-10):** *Dado* um administrador, *quando* consulto qualquer registro, *então* não vejo senha em texto puro.

## 3.5 Testes conceituais

| ID | Teste conceitual | Entrada / cenário | Resultado esperado | Rastreia |
|---|---|---|---|---|
| **CT-01** | Autenticação e bloqueio | 3 senhas erradas + 4ª tentativa | Conta bloqueada, `LOGIN_FALHA` auditado, sem senha em claro | RF-001, RN-001, RN-002, RN-014 |
| **CT-02** | RBAC e permissões | Perfil sem permissão `AGENDA.CRIAR` | Operação negada; `Perfil.possuiPermissao()` = falso | RF-002, RF-003, RN-003 |
| **CT-03** | Cadastro de profissional e cliente | CRP duplicado; código de cliente duplicado | Primeiro caso rejeitado (UNIQUE); segundo aceito se código diferente | RF-004, RF-005, RN-004 |
| **CT-04** | Vínculo único ativo | Tentativa de segundo vínculo ativo | Rejeitado; vínculo anterior preservado como encerrado | RF-006, RN-005 |
| **CT-05** | Agendamento sem conflito | Intervalo sobreposto à disponibilidade ocupada | `Disponibilidade.conflitaCom()` = verdadeiro; agendamento recusado | RF-007, RF-008, RN-006 |
| **CT-06** | Cancelamento e prazo | Cancelamento a 1h do início por participante | Estado `Cancelado`, motivo gravado, auditoria gerada | RF-009, RN-007, RN-008 |
| **CT-07** | Atendimento conceitual | Texto com nome de paciente real | Rejeitado por RN-010; texto conceitual aceito | RF-010, RF-011, RN-009, RN-010 |
| **CT-08** | Classificação da triagem | Sinal crítico selecionado | Nível `Alto`, `PlanoSeguranca` criado, sem notificação automática ainda | RF-012, RN-011 |
| **CT-09** | Consentimento e encaminhamento | Risco alto com consentimento revogado | Envio bloqueado; tentativa auditada; triagem mantida | RF-013, RF-014, RN-012, RN-018 |
| **CT-10** | Auditoria e sigilo | Consulta de trilha após 5 operações sensíveis | 5 registros, IP mascarado, nenhuma senha visível | RF-015, RNF-003, RN-013, RN-014, RN-015 |
| **CT-11** | Agregação segura | 4 atendimentos no filtro | “Dados insuficientes”; com 5, indicador exibido | RF-016, RN-017 |
| **CT-12** | Documento e exclusão lógica | Inativar cliente com documento anexo | Cliente inativo, documento preservado e acessível só a perfis autorizados | RF-017, RN-015, RN-016 |

## 3.6 Cobertura e consistência

- 17 RF, 12 RNF e 18 RN **todos** possuem identificador e critério verificável.
- 6 histórias cobrem os fluxos críticos e desdobram-se em 18 critérios de aceite.
- 12 testes conceituais cobrem 100% dos RF e das RN de validação comportamental.
- A matriz completa com UC, classes, mensagens, tabelas e qualidade está no capítulo 11.


---

# 4. Casos de uso e especificações textuais

**Diagrama:** `../diagramas/plantuml/02-casos-de-uso.puml` · exportação: `../diagramas/exportados/02-casos-de-uso.svg`

## 4.1 Catálogo e rastreabilidade imediata

| UC | Nome | Atores | Requisito | Tipo |
|---|---|---|---|---|
| UC-001 | Autenticar-se | Usuário autenticado (herdado por todos os atores internos) | RF-001 | Essencial |
| UC-002 | Gerenciar usuários | Administrador | RF-002 | Essencial |
| UC-003 | Gerenciar perfis e permissões | Administrador | RF-003 | Essencial |
| UC-004 | Gerenciar profissional | Administrador, Atendente, Psicólogo (próprio perfil) | RF-004 | Essencial |
| UC-005 | Gerenciar cliente/paciente | Administrador, Atendente | RF-005 | Essencial |
| UC-006 | Gerenciar vínculo | Administrador, Psicólogo | RF-006 | Essencial |
| UC-007 | Definir disponibilidade | Psicólogo | RF-007 | Essencial |
| UC-008 | Agendar sessão | Psicólogo, Atendente, Cliente | RF-008 | Essencial |
| UC-009 | Confirmar/cancelar sessão | Psicólogo, Cliente, Administrador | RF-009 | Essencial |
| UC-010 | Registrar atendimento | Psicólogo | RF-010 | Essencial |
| UC-011 | Consultar histórico | Psicólogo, Administrador, Cliente (próprio) | RF-011 | Essencial |
| UC-012 | Registrar triagem de risco | Psicólogo | RF-012 | **Inovação** |
| UC-013 | Gerenciar consentimento | Cliente, Psicólogo (mediação) | RF-013 | **Inovação** |
| UC-014 | Encaminhar notificação de risco | Psicólogo, Serviço externo | RF-014 | **Inovação** |
| UC-015 | Consultar auditoria | Administrador | RF-015 | Essencial |
| UC-016 | Gerar indicadores agregados | Administrador | RF-016 | Essencial |
| UC-017 | Gerenciar documentos | Administrador, Atendente, Psicólogo | RF-017 | Essencial |
| UC-018 | Verificar disponibilidade | Integrado por UC-008; executado por Psicólogo/Atendente/Cliente | RF-007, RF-008 | `include` |
| UC-019 | Verificar consentimento | Integrado por UC-012; executado por Psicólogo/Cliente | RF-013 | `include` |

### 4.1.1 Relacionamentos justificados

| Relacionamento | Justificativa |
|---|---|
| UC-008 `<<include>>` UC-018 | Todo agendamento **deve** verificar disponibilidade livre; sem isso violaria RN-006. |
| UC-012 `<<include>>` UC-019 | Toda triagem envolve a checagem de consentimento vigente, mesmo quando o nível é baixo; decisão de envio depende dela. |
| UC-012 `<<extend>>` UC-010 | A triagem só ocorre no contexto de um atendimento **quando há sinais observados**; é comportamento opcional condicionado. |
| UC-014 `<<extend>>` UC-012 | O encaminhamento só acontece quando o nível é Alto **e** o consentimento é válido (RN-012). |
| Generalização dos atores internos → Usuário autenticado | Compartilham identidade, autenticação e estados de conta; diferem apenas nas permissões. |

## 4.2 Especificações textuais

### UC-001 — Autenticar-se

- **Objetivo:** validar credenciais e estabelecer sessão autorizada.
- **Atores:** Usuário autenticado (primário); Serviço de Auditoria (secundário, via `ServicoAuditoria`).
- **Pré-condição:** existir usuário cadastrado com e-mail único.
- **Pós-condição:** sessão criada e `LOGIN` auditado; ou conta bloqueada após 3 falhas.
- **Fluxo principal:** 1) informa e-mail/senha → 2) `Usuario.autenticar()` valida hash → 3) `ServicoAutorizacao` carrega permissões do perfil → 4) `ServicoAuditoria.registrar(LOGIN)` → 5) sistema abre a sessão.
- **Fluxos alternativos:** A1) senha inválida: incrementa `tentativasLogin`, registra `LOGIN_FALHA`; A2) usuário inativo/bloqueado: nega e encerra.
- **Exceções:** E1) serviço de auditoria indisponível: operação é negada por falha de segurança (fail-closed); E2) e-mail malformado: mensagem de erro sem revelar se o e-mail existe.
- **Regras:** RN-001, RN-002, RN-014. **Qualidade:** Segurança (Q-06). **Teste:** CT-01.

### UC-002 — Gerenciar usuários

- **Objetivo:** manter o ciclo de vida das contas e associar perfil.
- **Ator:** Administrador. **Pré:** administrador autenticado com permissão `USUARIO.GERENCIAR`.
- **Pós:** usuário criado/atualizado/ativado/bloqueado/inativado e operação auditada.
- **Fluxo principal:** 1) seleciona operação → 2) informa dados → 3) sistema valida e-mail único e perfil existente → 4) `Usuario.ativar()/bloquear()/alterarSenha()` → 5) auditoria → 6) confirma.
- **Alternativos:** A1) e-mail já cadastrado: solicita outro; A2) desbloqueio: somente administrador (RN-002).
- **Exceções:** E1) perfil inexistente: operação abortada; E2) tentativa de visualizar senha: negada (RN-014).
- **Regras:** RN-002, RN-003, RN-013, RN-014, RN-015. **Teste:** CT-02, CT-10.

### UC-003 — Gerenciar perfis e permissões

- **Objetivo:** definir conjuntos de permissões RBAC e atribuí-los.
- **Ator:** Administrador. **Pré:** permissão `PERFIL.GERENCIAR`.
- **Pós:** perfil com permissões atualizadas; associação N:N preservada.
- **Fluxo:** 1) cria/edita perfil → 2) seleciona permissões → 3) `Perfil.adicionarPermissao()/removerPermissao()` → 4) auditoria → 5) confirma.
- **Alternativos:** A1) remover última permissão crítica: exige confirmação explícita; A2) perfil sem usuários: exclusão lógica permitida.
- **Exceções:** E1) código de permissão duplicado: rejeitado; E2) perfil associado a usuário ativo não pode ser removido fisicamente.
- **Regras:** RN-003, RN-013. **Teste:** CT-02.

### UC-004 — Gerenciar profissional

- **Objetivo:** manter perfil profissional, registro (CRP), área de atuação e modalidade.
- **Atores:** Administrador, Atendente (cadastro); Psicólogo (próprio perfil).
- **Pré:** usuário vinculado; área de atuação cadastrada.
- **Pós:** profissional atualizado; CRP único.
- **Fluxo:** 1) informa dados → 2) valida CRP único e área → 3) `Psicologo.atualizarPerfil()` → 4) auditoria → 5) confirma.
- **Alternativos:** A1) alteração de área: mantém vínculos ativos; A2) inativação: vínculos são encerrados (RN-015).
- **Exceções:** E1) CRP duplicado: rejeitado; E2) psicólogo sem usuário: cadastro bloqueado.
- **Regras:** RN-004, RN-013, RN-015. **Teste:** CT-03.

### UC-005 — Gerenciar cliente/paciente

- **Objetivo:** manter cadastro administrativo e situação do cliente.
- **Atores:** Administrador, Atendente. **Pré:** permissão `CLIENTE.GERENCIAR`.
- **Pós:** cliente criado/atualizado/inativado; código administrativo único.
- **Fluxo:** 1) informa nome e código → 2) valida unicidade → 3) salva → 4) auditoria → 5) confirma.
- **Alternativos:** A1) situação Suspensa: bloqueia novos agendamentos; A2) inativação lógica preserva vínculos históricos.
- **Exceções:** E1) código duplicado: rejeitado; E2) dado clínico informado no cadastro: rejeitado (RN-010).
- **Regras:** RN-010, RN-013, RN-015, RN-016. **Teste:** CT-03, CT-12.

### UC-006 — Gerenciar vínculo

- **Objetivo:** criar, renovar e encerrar a relação psicólogo–cliente.
- **Atores:** Administrador, Psicólogo. **Pré:** psicólogo ativo e cliente ativo.
- **Pós:** no máximo um vínculo ativo por cliente (RN-005).
- **Fluxo:** 1) seleciona psicólogo e cliente → 2) verifica vínculo ativo → 3) encerra anterior se existir → 4) cria novo `Vinculo` → 5) auditoria.
- **Alternativos:** A1) renovação: atualiza data fim; A2) encerramento manual: registra motivo.
- **Exceções:** E1) tentativa de segundo vínculo ativo: rejeitada; E2) cliente inativo: rejeitada.
- **Regras:** RN-005, RN-013. **Teste:** CT-04.

### UC-007 — Definir disponibilidade

- **Objetivo:** publicar janelas recorrentes de atendimento.
- **Ator:** Psicólogo. **Pré:** perfil ativo.
- **Pós:** disponibilidade vigente criada/ajustada.
- **Fluxo:** 1) informa dia, início, fim, recorrência → 2) valida intervalo → 3) `Disponibilidade` salva → 4) confirma.
- **Alternativos:** A1) ajuste pontual: recorrência falsa e vigência limitada; A2) remoção: inativação lógica.
- **Exceções:** E1) início ≥ fim: rejeitado; E2) sobreposição com outra janela do mesmo psicólogo: solicitada revisão.
- **Regras:** RN-006. **Teste:** CT-05.

### UC-008 — Agendar sessão

- **Objetivo:** reservar horário livre para cliente vinculado.
- **Atores:** Psicólogo, Atendente, Cliente. **Pré:** vínculo ativo.
- **Pós:** agendamento no estado `Agendado`.
- **Fluxo:** 1) escolhe cliente/início/fim → 2) `<<include>> UC-018` verifica disponibilidade → 3) cria `Agendamento` → 4) auditoria → 5) confirma.
- **Alternativos:** A1) sem disponibilidade: sugere janelas próximas; A2) cliente sem vínculo: negado.
- **Exceções:** E1) conflito detectado entre checagem e gravação: transação revertida e mensagem de nova tentativa; E2) serviço indisponível: nenhum agendamento parcial.
- **Regras:** RN-005, RN-006, RN-013. **Teste:** CT-04, CT-05. **Diagrama de sequência:** `05-sequencia-agendamento.puml`.

### UC-009 — Confirmar/cancelar sessão

- **Objetivo:** alterar a situação do agendamento com regras de prazo e autorização.
- **Atores:** Psicólogo, Cliente, Administrador. **Pré:** agendamento existente.
- **Pós:** `Confirmado`, `Cancelado` ou `CancelamentoTardio`, com motivo e auditoria.
- **Fluxo:** 1) seleciona agendamento → 2) `ServicoAutorizacao.pode()` → 3) `Agendamento.confirmar()/cancelar(motivo)` → 4) auditoria → 5) confirma.
- **Alternativos:** A1) cancelamento > 2h: `Cancelado`; A2) cancelamento ≤ 2h: `CancelamentoTardio`; A3) não comparecimento: `registrarFalta()`.
- **Exceções:** E1) ator sem vínculo: negado (RN-007); E2) agendamento já `Realizado`: operação indisponível.
- **Regras:** RN-007, RN-008, RN-013. **Teste:** CT-06. **Diagramas:** `05-sequencia-cancelamento.puml`, `08-estados-agendamento.puml`.

### UC-010 — Registrar atendimento

- **Objetivo:** registrar conceitualmente a sessão realizada.
- **Ator:** Psicólogo. **Pré:** agendamento confirmado/realizado e vínculo ativo.
- **Pós:** `Atendimento` criado, evoluções anexadas e agendamento `Realizado`.
- **Fluxo:** 1) abre agendamento → 2) informa resumo conceitual → 3) `Atendimento.adicionarEvolucao()` → 4) `Atendimento.finalizar()` → 5) auditoria.
- **Alternativos:** A1) salvar rascunho: permite edição posterior; A2) sinais de risco observados: `<<extend>> UC-012`.
- **Exceções:** E1) dado identificável de paciente: rejeitado (RN-010); E2) agendamento sem confirmação: negado (RN-009).
- **Regras:** RN-009, RN-010, RN-013. **Teste:** CT-07.

### UC-011 — Consultar histórico

- **Objetivo:** consultar registros conceituais permitidos.
- **Atores:** Psicólogo, Administrador, Cliente (apenas o próprio).
- **Pré:** autorização por vínculo/perfil.
- **Pós:** lista de atendimentos conceituais; nada é exibido a não autorizados.
- **Fluxo:** 1) filtra por cliente/período → 2) autoriza → 3) retorna histórico → 4) auditoria de consulta sensível.
- **Alternativos:** A1) cliente consulta próprio histórico: visão simplificada; A2) sem resultados: mensagem clara.
- **Exceções:** E1) tentativa de acesso a cliente não vinculado: negado e auditado.
- **Regras:** RN-010, RN-013, RN-016. **Teste:** CT-07.

### UC-012 — Registrar triagem de risco (INOVAÇÃO)

- **Objetivo:** registrar sinais de risco de forma estruturada, classificar e definir plano de segurança.
- **Ator:** Psicólogo. **Pré:** atendimento em andamento ou finalizado recentemente.
- **Pós:** `TriagemRisco` com nível, `PlanoSeguranca` quando necessário e `<<include>> UC-019`.
- **Fluxo principal:** 1) seleciona sinais categóricos → 2) `TriagemRisco.classificar(sinais)` → 3) registra descrição conceitual → 4) define `PlanoSeguranca` → 5) auditoria → 6) exibe nível e ações possíveis.
- **Alternativos:** A1) nível Baixo: encerrar sem plano; A2) nível Alto: habilita UC-014 se consentimento válido.
- **Exceções:** E1) dado clínico livre com identificação: rejeitado (RN-010); E2) consentimento inválido: triagem é salva, envio bloqueado.
- **Regras:** RN-010, RN-011, RN-012, RN-013. **Teste:** CT-08. **Diagramas:** `05-sequencia-triagem.puml`, `06-comunicacao.puml`, `07-atividades.puml`.

### UC-013 — Gerenciar consentimento (INOVAÇÃO)

- **Objetivo:** conceder, renovar ou revogar autorização explícita com versão do termo.
- **Atores:** Cliente (titular), Psicólogo (mediação e registro), Administrador (consulta).
- **Pré:** cliente identificado; termo versionado disponível.
- **Pós:** consentimento ativo ou revogado, com data e versão.
- **Fluxo:** 1) apresenta termo → 2) registra decisão → 3) `Cliente.concederConsentimento()/revogarConsentimento()` → 4) auditoria → 5) confirma.
- **Alternativos:** A1) renovação: nova versão do termo; A2) revogação parcial por tipo de consentimento.
- **Exceções:** E1) termo sem versão: operação bloqueada; E2) revogamento de titular divergente: negado.
- **Regras:** RN-012, RN-013, RN-018. **Teste:** CT-09.

### UC-014 — Encaminhar notificação de risco (INOVAÇÃO)

- **Objetivo:** avisar responsável autorizado quando risco alto e consentimento válido.
- **Atores:** Psicólogo (inicia), Serviço externo (entrega).
- **Pré:** triagem `Alto` e `<<extend>>` de UC-012; `<<include>>` implícito de UC-019 via UC-012.
- **Pós:** `Notificacao` criada com situação `Pendente` → `Enviada` ou `Falha`.
- **Fluxo:** 1) solicita encaminhamento → 2) valida consentimento → 3) `Notificacao.enviar()` via `INotificador` → 4) registra resultado → 5) auditoria.
- **Alternativos:** A1) falha no provedor: `registrarFalha()` e `reagendar()`; A2) consentimento revogado: envio bloqueado.
- **Exceções:** E1) destinatário não autorizado: bloqueio; E2) serviço externo indisponível: notificação permanece `Pendente` com nova tentativa.
- **Regras:** RN-012, RN-013, RN-018. **Teste:** CT-09.

### UC-015 — Consultar auditoria

- **Objetivo:** consultar trilha imutável de operações sensíveis.
- **Ator:** Administrador. **Pré:** permissão `AUDITORIA.LER`.
- **Pós:** lista filtrada por ator, ação, entidade e período; sem senhas.
- **Fluxo:** 1) define filtros → 2) consulta `Auditoria` → 3) exibe resultados mascarados.
- **Alternativos:** A1) exportação: arquivo sem dados sensíveis; A2) período vazio: lista vazia informativa.
- **Exceções:** E1) filtro com e-mail completo: máscara aplicada antes da exibição (RNF-009).
- **Regras:** RN-013, RN-014, RN-015. **Teste:** CT-10.

### UC-016 — Gerar indicadores agregados

- **Objetivo:** produzir métricas anônimas para governança.
- **Ator:** Administrador. **Pré:** permissão `INDICADORES.LER`.
- **Pós:** indicadores exibidos somente com ≥ 5 registros (RN-017).
- **Fluxo:** 1) escolhe período/módulo → 2) agrega dados → 3) aplica limiar de privacidade → 4) exibe.
- **Alternativos:** A1) menos de 5 registros: “dados insuficientes”; A2) comparação entre períodos: mesma regra aplicada a cada conjunto.
- **Exceções:** E1) tentativa de drill-down individual: bloqueado.
- **Regras:** RN-017. **Teste:** CT-11.

### UC-017 — Gerenciar documentos

- **Objetivo:** anexar e localizar documento administrativo do cliente.
- **Atores:** Administrador, Atendente, Psicólogo vinculado.
- **Pré:** cliente ativo; permissão `DOCUMENTO.GERENCIAR`.
- **Pós:** documento indexado e vinculado, sem conteúdo clínico real.
- **Fluxo:** 1) informa título/tipo/arquivo → 2) valida tipo → 3) grava URI cifrada → 4) auditoria.
- **Alternativos:** A1) substituição: nova versão, anterior preservada; A2) inativação: exclusão lógica (RN-015).
- **Exceções:** E1) arquivo com dado clínico: rejeitado (RN-010); E2) acesso de psicólogo sem vínculo: negado (RN-016).
- **Regras:** RN-010, RN-015, RN-016. **Teste:** CT-12.

### UC-018 — Verificar disponibilidade

- **Objetivo:** determinar se o intervalo solicitado está livre.
- **Atores:** integrado por UC-008; executado por Psicólogo, Atendente e Cliente.
- **Pré:** psicólogo e intervalo informados.
- **Pós:** resultado booleano e, se livre, janela confirmada.
- **Fluxo:** 1) recebe intervalo → 2) `Disponibilidade.conflitaCom()` → 3) verifica agendamentos ativos → 4) retorna livre/ocupado.
- **Alternativos:** A1) janela recorrente: expande para a data; A2) sem disponibilidade cadastrada: retorna ocupado.
- **Exceções:** E1) intervalo inválido (fim ≤ início): erro de validação.
- **Regras:** RN-006. **Teste:** CT-05.

### UC-019 — Verificar consentimento

- **Objetivo:** determinar se há consentimento válido para um tipo e cliente.
- **Atores:** integrado por UC-012; executado por Psicólogo e Cliente.
- **Pré:** cliente e tipo de consentimento informados.
- **Pós:** `Consentimento.estaValido(tipo)` com versão do termo considerada.
- **Fluxo:** 1) recebe cliente/tipo → 2) localiza consentimento → 3) verifica `ativo`, vigência e versão → 4) retorna válido/inválido.
- **Alternativos:** A1) consentimento renovado: considera a última versão; A2) revogado: sempre inválido (RN-018).
- **Exceções:** E1) nenhum consentimento registrado: retorna inválido, sem bloquear o registro da triagem.
- **Regras:** RN-012, RN-018. **Teste:** CT-09.

## 4.3 Leitura cruzada

| Caso rastreado | Diagrama de sequência | Máquina de estados | Tabela principal |
|---|---|---|---|
| UC-001 | `05-sequencia-autenticacao.puml` | `09-estados-usuario.puml` | `usuario`, `auditoria` |
| UC-008 / UC-018 | `05-sequencia-agendamento.puml` | `08-estados-agendamento.puml` | `disponibilidade`, `agendamento` |
| UC-009 | `05-sequencia-cancelamento.puml` | `08-estados-agendamento.puml` | `agendamento`, `auditoria` |
| UC-010 | `05-sequencia-triagem.puml` (contexto) | — | `atendimento`, `registro_evolucao` |
| UC-012 / UC-013 / UC-014 / UC-019 | `05-sequencia-triagem.puml`, `06-comunicacao.puml` | — | `triagem_risco`, `consentimento`, `notificacao` |
| UC-016 | — | — | `atendimento`, `agendamento` (agregação) |


---

# 5. Modelo de domínio, estrutura e princípios orientados a objetos

**Diagrama de classes:** `../diagramas/plantuml/03-classes-dominio.puml` · SVG: `../diagramas/exportados/03-classes-dominio.svg`  
**Diagrama de objetos:** `../diagramas/plantuml/04-objetos.puml` · SVG: `../diagramas/exportados/04-objetos.svg`

## 5.1 Leitura do diagrama de classes

O modelo foi dividido em cinco agrupamentos lógicos, que depois se tornam pacotes (capítulo 7):

1. **Identidade e acesso:** `Usuario`, `Perfil`, `Permissao`, `Auditoria`;
2. **Pessoas e vínculos:** `Pessoa` (abstrata), `Profissional` (abstrata), `Psicologo`, `Cliente`, `AreaAtuacao`, `Vinculo`;
3. **Agenda e atendimento:** `Disponibilidade`, `Agendamento`, `Atendimento`, `RegistroEvolucao`;
4. **Inovação — triagem segura:** `TriagemRisco`, `PlanoSeguranca`, `Consentimento`, `Notificacao`;
5. **Contratos e serviços:** `IRepositorio<T>`, `INotificador`, `IAuditavel`, `ServicoAutorizacao`, `ServicoAuditoria`, `ServicoNotificacao`, `ServicoTriagem`, `EmailNotificador`, `SmsNotificador`, `PushNotificador`.

## 5.2 Classes, responsabilidades e operações

| Classe | Responsabilidade (coesão) | Atributos principais (visibilidade `-`) | Operações públicas (`+`) |
|---|---|---|---|
| `Pessoa` (abstrata) | Dados comuns a profissionais e clientes | `id`, `nome`, `codigoExterno`, `criadoEm` | `atualizarNome()` |
| `Profissional` (abstrata) | Dados comuns de quem atua na organização | `registroProfissional`, `ativo` | `atualizarPerfil()`, `inativar()` |
| `Psicologo` | Perfil profissional, agenda e registro de atendimentos | `especialidades`, `cargaHoraria`, `modalidade` | `definirDisponibilidade()`, `vincularCliente()`, `registrarAtendimento()` |
| `Cliente` | Cadastro administrativo, situação e consentimentos | `situacao` | `atualizarSituacao()`, `concederConsentimento()`, `revogarConsentimento()`, `consentimentoValido()` |
| `Usuario` | Identidade, credenciais e estado da conta | `id`, `email`, `senhaHash`, `tentativasLogin`, `ativo`, `bloqueado` | `autenticar()`, `bloquear()`, `ativar()`, `alterarSenha()` |
| `Perfil` | Agrupar permissões e responder perguntas de autorização | `id`, `nome`, `descricao` | `adicionarPermissao()`, `removerPermissao()`, `possuiPermissao()` |
| `Permissao` | Representar um direito elementar | `id`, `codigo`, `descricao` | `possuiCodigo()` |
| `AreaAtuacao` | Classificar a prática do profissional | `id`, `nome`, `codigo` | — (entidade de referência) |
| `Vinculo` | Relação psicólogo–cliente, com vigência e situação | `id`, `inicio`, `fim`, `situacao` | `ativar()`, `encerrar()` |
| `Disponibilidade` | Janela aceita de agendamento e checagem de conflito | `id`, `diaSemana`, `horaInicio`, `horaFim`, `recorrente`, `vigenteAte` | `conflitaCom()` |
| `Agendamento` | Ciclo de vida da reserva de horário | `id`, `inicio`, `fim`, `situacao`, `motivoCancelamento`, `origem` | `confirmar()`, `cancelar()`, `registrarFalta()`, `concluir()` |
| `Atendimento` | Registro conceitual da sessão e suas evoluções | `id`, `resumoConceitual`, `situacao`, `iniciadoEm`, `finalizadoEm` | `adicionarEvolucao()`, `finalizar()`, `arquivar()` |
| `RegistroEvolucao` | Anotação conceitual imutável do atendimento | `id`, `descricaoConceitual`, `criadoEm` | — (parte do agregado) |
| `TriagemRisco` | Registrar/classificar sinais e coordenar encaminhamento | `id`, `sinais`, `descricaoConceitual`, `nivel`, `situacao`, `criadoEm` | `classificar()`, `definirPlano()`, `encaminhar()`, `encerrar()` |
| `PlanoSeguranca` | Medidas e contatos autorizados da triagem | `id`, `medidas`, `contatosAutorizados`, `ativo`, `revisadoEm` | `atualizar()`, `ativar()` |
| `Consentimento` | Autorização explícita com versão e vigência | `id`, `tipo`, `ativo`, `concedidoEm`, `revogadoEm`, `versaoTermo` | `estaValido()`, `renovar()` |
| `Notificacao` | Entregar e controlar resultado do aviso | `id`, `destinatario`, `canal`, `conteudo`, `situacao`, `tentativas` | `enviar()`, `registrarFalha()`, `reagendar()` |
| `Documento` | Indexar arquivo administrativo do cliente | `id`, `titulo`, `tipo`, `uri`, `criadoEm` | — (controlado pelo serviço de documentos) |
| `Auditoria` | Registro imutável de operação sensível | `id`, `acao`, `entidade`, `entidadeId`, `atorId`, `ipMascarado`, `criadoEm`, `detalhes` | `registrar()` (via `IAuditavel`) |

**Classes de serviço (estereótipo `<<service>>`):** `ServicoAutorizacao.pode()`, `ServicoAuditoria.registrar()`, `ServicoNotificacao.notificar()`, `ServicoTriagem.avaliar()/encaminhar()`. Elas não substituem entidades: concentram regras que atravessam objetos e são o alvo dos diagramas de sequência.

## 5.3 Associações e multiplicidades

| Origem | Multiplicidade | Destino | Significado | Regra |
|---|---|---|---|---|
| `Perfil` | 1 → 0..* | `Usuario` | perfil é atribuído a vários usuários | RN-003 |
| `Perfil` | 1 → 1..* (agregação `o--`) | `Permissao` | perfil agrega permissões reutilizáveis | RN-003 |
| `Profissional` | 1 → 1 | `Usuario` | todo profissional tem uma identidade | P2 |
| `AreaAtuacao` | 1 → 0..* | `Profissional` | área classifica profissionais | RF-004 |
| `Psicologo` | 1 → 0..* | `Vinculo` | histórico de vínculos | RN-005 |
| `Cliente` | 1 → 0..* | `Vinculo` | histórico de vínculos | RN-005 |
| `Vinculo` | 1 → 0..* | `Agendamento` | agendamentos pertencem a um vínculo | RN-006 |
| `Disponibilidade` | 1 → 0..* | `Agendamento` | origem do horário reservado | RN-006 |
| `Agendamento` | 1 → 0..1 | `Atendimento` | no máximo um atendimento por sessão | RN-009 |
| `Atendimento` | 1 → 1..* (composição `*--`) | `RegistroEvolucao` | evolução não existe sem atendimento | RN-010 |
| `Atendimento` | 1 → 0..1 | `TriagemRisco` | triagem opcional no atendimento | RN-011 |
| `TriagemRisco` | 1 → 0..1 (composição) | `PlanoSeguranca` | plano pertence à triagem | RF-012 |
| `Cliente` | 1 → 0..* (composição) | `Consentimento` | consentimento pertence ao titular | RN-018 |
| `TriagemRisco` | 1 → 0..* | `Notificacao` | triagem pode gerar várias tentativas | RF-014 |
| `Cliente` | 1 → 0..* (agregação) | `Documento` | documento sobrevive à inativação do cliente | RN-015 |
| `Usuario` | 1 → 0..* | `Auditoria` | ator realiza ações auditadas | RN-013 |

A relação many-to-many direta `Psicólogo ↔ Cliente` foi **explicitamente resolvida** pela classe de associação `Vinculo`, evitando uma tabela de junção sem semântica.

## 5.4 Diagrama de objetos — cenário relevante

O diagrama de objetos materializa o cenário das histórias H-04 e H-05: `psi1` (CRP fictício) possui `disp1`; `cli1` está vinculada por `vin1` e tem `ag1` confirmado; `atend1` registra a sessão com `evol1`; `tri1` classifica risco `ALTO` com `plano1`; `cons1` está ativo na versão `v2.1`; `not1` está pendente para o responsável autorizado.

Esse cenário é reutilizado nos testes **CT-08** e **CT-09** e nos diagramas de sequência e comunicação, garantindo que as visões estrutural e comportamental descrevam o mesmo exemplo.

## 5.5 Aplicação dos princípios de orientação a objetos

| Princípio | Evidência concreta no modelo | Por que não é apenas declaração |
|---|---|---|
| **Abstração** | `Pessoa` e `Profissional` capturam apenas o que é comum; `TriagemRisco` expõe `sinais`, `nivel` e ações, não detalhes de persistência | A classe expõe operações de negócio, não getters de banco |
| **Encapsulamento** | Atributos privados (`-`); senha só como `senhaHash`; estado de `Agendamento` mudado por `confirmar()/cancelar()` | RN-014 e RN-007 são impostos por métodos, não por convenção de tela |
| **Coesão** | `Usuario` cuida de identidade; `Perfil` de autorização; `Auditoria` de trilha; `TriagemRisco` de classificação | Nenhuma classe acumula responsabilidades de agenda + pagamento + auditoria |
| **Baixo acoplamento** | Serviços dependem de `INotificador` e `IRepositorio<T>`, não de implementações | Trocar e-mail por SMS não altera `Notificacao` (OCP/DIP) |
| **Herança** | `Pessoa ← Profissional ← Psicologo` e `Pessoa ← Cliente` (“é um” legítimo) | `Profissional` concentra `registroProfissional`; evita duplicar em `Psicologo` e futuros tipos |
| **Polimorfismo** | `INotificador` com `EmailNotificador`, `SmsNotificador`, `PushNotificador`; `ServicoNotificacao.escolhe canal` em tempo de execução | Mesma chamada `enviar()`, comportamentos diferentes, sem `if` de canal no domínio |
| **Composição** | `Atendimento *-- RegistroEvolucao`; `TriagemRisco *-- PlanoSeguranca` | Ciclo de vida dependente refletido em `ON DELETE CASCADE` no DDL |
| **Agregação** | `Perfil o-- Permissao` | Permissão sobrevive se um perfil for inativado |
| **SOLID — SRP** | `Usuario`, `Perfil`, `Auditoria` separam autenticação, autorização e registro | Cada uma tem uma única razão para mudar |
| **SOLID — OCP** | Novo canal de notificação é uma nova implementação de `INotificador` | Não é preciso editar `Notificacao.enviar()` |
| **SOLID — LSP** | `Psicologo` substitui `Profissional` em `AreaAtuacao.classifica()` | Contrato de `atualizarPerfil()` preservado na subclasse |
| **SOLID — ISP** | `IAuditavel`, `INotificador`, `IRepositorio<T>` são interfaces pequenas | Cliente não é forçado a implementar envio para ser auditável |
| **SOLID — DIP** | `ServicoTriagem` depende de `INotificador`/`IRepositorio`, não de MySQL ou SMTP | Domínio permanece testável sem infraestrutura |

## 5.6 Padrões de projeto adotados (quando justificáveis)

| Padrão | Onde aparece | Justificativa |
|---|---|---|
| **Strategy** | `INotificador` + três implementações | Canal de entrega é uma política variável |
| **State** | `SituacaoAgendamento` e transições por `confirmar()/cancelar()/registrarFalta()` | Evita cadeias de `if` e torna explícitas as regras RN-007/RN-008 |
| **Repository** | `IRepositorio<T>` implementado na camada de infraestrutura | Isola domínio do MySQL e facilita testes conceituais |
| **Aggregate Root** | `Atendimento` (com `RegistroEvolucao`) e `TriagemRisco` (com `PlanoSeguranca`) | Define limites transacionais e de exclusão em cascata |
| **Service** | `ServicoAutorizacao`, `ServicoAuditoria`, `ServicoTriagem` | Regras que atravessam entidades ficam fora delas |

## 5.7 Decisões de modelagem e alternativas consideradas

| Decisão | Alternativa considerada | Por que foi escolhida |
|---|---|---|
| `Vinculo` como classe de associação | N:N direto entre `Psicologo` e `Cliente` | Preserva início, fim e situação; evita perda do histórico (RN-005) |
| `Consentimento` como entidade própria | Booleano em `Cliente` | É necessário tipo, versão do termo e data de revogação (RN-018) |
| `Notificacao` como entidade com estado | Chamada direta ao serviço externo | Permite falha, nova tentativa e auditoria (RF-014) |
| Triagem ligada a `Atendimento` | Triagem solta, sem contexto | Garante rastreabilidade clínica conceitual e evita registros órfãos |
| `senhaHash` no `Usuario` | `senha` em texto puro | RN-014 e RNF-001 |
| Herança de `Pessoa` | Duplicar campos em `Psicologo` e `Cliente` | Reduz duplicação e mantém “é um” coerente |
| Inativação lógica | `DELETE` físico | Preserva auditoria e histórico (RN-015) |

## 5.8 Verificação de consistência estrutural

- Todo conceito dos casos de uso aparece aqui: usuário, perfil, permissão, profissional, cliente, vínculo, disponibilidade, agendamento, atendimento, triagem, consentimento, notificação e auditoria.
- Toda classe entidade (exceto abstratas e contratos) terá tabela correspondente no capítulo 8.
- Toda operação usada nos diagramas de sequência existe nesta classe ou em um serviço declarado.
- Nenhuma classe “onipotente”: a maior responsabilidade concentrada é `ServicoTriagem`, limitada a avaliar e encaminhar.


---

# 6. Diagramas comportamentais e justificativas

## 6.1 Visão geral

| Diagrama | Fonte editável | Caso de uso / entidade | O que demonstra |
|---|---|---|---|
| Sequência — Autenticação | `../diagramas/plantuml/05-sequencia-autenticacao.puml` | UC-001 | Validação de hash, bloqueio por 3 falhas, carga de permissões e auditoria |
| Sequência — Agendamento | `../diagramas/plantuml/05-sequencia-agendamento.puml` | UC-008 + UC-018 | Autorização, verificação de disponibilidade, criação do agendamento e transação |
| Sequência — Triagem de risco | `../diagramas/plantuml/05-sequencia-triagem.puml` | UC-012 + UC-019 + UC-014 | Classificação, plano, consentimento, notificação e auditoria |
| Sequência — Cancelamento | `../diagramas/plantuml/05-sequencia-cancelamento.puml` | UC-009 | Autorização por vínculo e regra de 2 horas |
| Comunicação | `../diagramas/plantuml/06-comunicacao.puml` | UC-012 | Colaboração numerada entre 10 objetos |
| Atividades | `../diagramas/plantuml/07-atividades.puml` | UC-012 + UC-014 | Decisões, paralelismo envio/auditoria e responsabilidades por participante |
| Estados — Agendamento | `../diagramas/plantuml/08-estados-agendamento.puml` | `Agendamento` | 6 estados com eventos, guardas e ações |
| Estados — Usuário | `../diagramas/plantuml/09-estados-usuario.puml` | `Usuario` | Criado → Ativo → Bloqueado → Ativo → Inativo |

> **Notação:** PlantUML não tem um gerador dedicado ao UML *Communication Diagram*. O arquivo `06-comunicacao.puml` usa a notação de **objetos com mensagens numeradas**, que é semanticamente equivalente à visão de comunicação: os mesmos objetos do cenário de triagem aparecem como nós e as mensagens `1..15` correspondem exatamente às operações do diagrama de classes.

## 6.2 Sequência: autenticação (UC-001)

A interface envia `autenticar(email, senha)` ao serviço, que consulta o repositório e delega a validação a `Usuario.autenticar()`. Em caso de sucesso, `Perfil.possuiPermissao()` fornece as permissões e `ServicoAuditoria.registrar()` grava `LOGIN`. Em caso de falha, o contador `tentativasLogin` é incrementado; ao atingir 3, `Usuario.bloquear()` é chamado. A mensagem de erro é genérica para não revelar se o e-mail existe.

**Coerência:** mensagens = operações de `Usuario`, `Perfil` e `ServicoAuditoria` no diagrama de classes; estados = `09-estados-usuario.puml`; tabelas = `usuario`, `auditoria`.

## 6.3 Sequência: agendamento (UC-008 + UC-018)

Após `ServicoAutorizacao.pode()`, `ServicoAgenda` valida `Vinculo` ativo e chama `Disponibilidade.conflitaCom(inicio, fim)`. Se livre, cria `Agendamento` no estado `Agendado`, persiste e registra auditoria. Se ocupado, sugere janelas próximas. A transação é revertida em caso de falha na gravação, evitando agendamento parcial.

**Coerência:** `Vinculo "1" -- "0..*" Agendamento` e `Disponibilidade "1" -- "0..*" Agendamento` no modelo de domínio; estado inicial em `08-estados-agendamento.puml`; FK `vinculo_id` e `disponibilidade_id` no DDL.

## 6.4 Sequência: triagem de risco (UC-012 — inovação)

O cenário reusa os objetos do diagrama de objetos (`psi1`, `cli1`, `tri1`, `plano1`, `cons1`, `not1`). A sequência mostra:

1. `TriagemRisco.classificar(sinais)` aplica RN-011 e retorna `ALTO`;
2. `TriagemRisco.definirPlano(medidas)` cria `PlanoSeguranca` ativo;
3. `Consentimento.estaValido(COMPARTILHAMENTO_RISCO)` retorna resultado **e versão do termo**;
4. com consentimento válido, `ServicoNotificacao.notificar()` delega a `INotificador.enviar()`; o provedor externo confirma a entrega e `Notificacao` vira `ENVIADA`;
5. com consentimento revogado, o envio é bloqueado mas a triagem permanece gravada e a tentativa é auditada;
6. falha do provedor gera `registrarFalha()` + `reagendar()` + auditoria.

**Coerência:** todas as mensagens existem como operações no diagrama de classes; `INotificador` possui três implementações (polimorfismo); as tabelas envolvidas são `triagem_risco`, `plano_seguranca`, `consentimento`, `notificacao` e `auditoria`.

## 6.5 Sequência: cancelamento (UC-009)

`ServicoAutorizacao.pode()` consulta os participantes do vínculo. Se autorizado, `Agendamento.cancelar(motivo)` aplica a guarda de 2 horas: antes → `Cancelado`; dentro do prazo → `CancelamentoTardio`. O ramo opcional `registrarFalta()` cobre não comparecimento. Todas as saídas geram auditoria.

## 6.6 Diagrama de comunicação

As 15 mensagens numeradas mostram a colaboração entre ator, interface, serviços, entidades de domínio e repositório implícito. É a mesma leitura da sequência de triagem, mas com foco na **estrutura de colaboração**, não no tempo. Isso atende ao critério “troca de mensagens corresponde a operações conhecidas”.

## 6.7 Diagrama de atividades

O fluxo começa no psicólogo (seleção de sinais e descrição conceitual), passa pelo sistema (classificação e plano), inclui decisões:

- `nível = ALTO?` — sim → plano + encaminhamento; não → encerrar triagem;
- `consentimento válido?` — sim → envio; não → bloqueio auditado.

O **paralelismo** é explícito: o envio da notificação e o registro da auditoria ocorrem em garfos independentes (`fork`/`fork again`), com responsabilidades separadas por participantes (`Psicólogo`, `Sistema`, `Serviço externo`).

## 6.8 Máquinas de estados

### Agendamento

| Estado | Evento de entrada | Transições de saída |
|---|---|---|
| `Agendado` | reservar intervalo | `confirmar()`, `cancelar()` antes de 2h / dentro de 2h |
| `Confirmado` | notificar participantes | `concluir()`, `cancelar()`, `registrarFalta()` |
| `Realizado` | vincular `Atendimento` | → final |
| `Cancelado` | liberar intervalo | → final |
| `CancelamentoTardio` | liberar intervalo e auditar | → final |
| `Falta` | registrar ausência | → final |

Toda transição possui evento, guarda e/ou ação, atendendo à regra 9 de consistência do enunciado.

### Usuário

`Criado` → `Ativo` (ativação pelo administrador) → `Bloqueado` (3 falhas) → `Ativo` (desbloqueio exclusivo do administrador) → `Inativo`. A transição para `Inativo` preserva auditoria (RN-015). Nenhum estado expõe senha.

## 6.9 Verificação cruzada dos comportamentos

| Caso de uso | Mensagem do diagrama | Operação no modelo | Estado afetado | Tabela |
|---|---|---|---|---|
| UC-001 | `Usuario.autenticar()` | `autenticar()` | Usuário | `usuario`, `auditoria` |
| UC-002 | `Usuario.bloquear()` | `bloquear()` | Usuário | `usuario` |
| UC-008 | `Disponibilidade.conflitaCom()` | `conflitaCom()` | — | `disponibilidade`, `agendamento` |
| UC-009 | `Agendamento.cancelar(motivo)` | `cancelar()` | Agendamento | `agendamento`, `auditoria` |
| UC-010 | `Atendimento.adicionarEvolucao()` | `adicionarEvolucao()` | Atendimento | `atendimento`, `registro_evolucao` |
| UC-012 | `TriagemRisco.classificar()` | `classificar()` | — | `triagem_risco` |
| UC-013 | `Consentimento.estaValido()` | `estaValido()` | — | `consentimento` |
| UC-014 | `INotificador.enviar()` | `enviar()` (Strategy) | Notificação | `notificacao` |
| UC-015 | `ServicoAuditoria.registrar()` | `registrar()` | — | `auditoria` |


---

# 7. Arquitetura, pacotes, componentes e implantação

A descrição arquitetural segue a ISO/IEC/IEEE 42010:2022: explícita sobre **stakeholders**, **concerns**, **viewpoints** e **views**, em vez de apenas desenhar diagramas.

## 7.1 Visão arquitetural (viewpoints e views)

| Viewpoint | Stakeholders atendidos | Concerns | View (artefato) |
|---|---|---|---|
| Contexto | Contratante, comitê de ética | Fronteira, integrações, sigilo | `01-contexto.puml` |
| Casos de uso | Analistas, psicólogos, administrador | Comportamento observável | `02-casos-de-uso.puml` |
| Lógico / estrutural | Desenvolvedores, modelador | Domínio, regras, responsabilidades | `03-classes-dominio.puml` |
| Comportamental | Desenvolvedores, testadores | Interações, estados, exceções | `05-*`, `06-*`, `07-*`, `08-*`, `09-*` |
| Implementação | Arquitetos, infraestrutura | Módulos, interfaces, dependências | `10-pacotes.puml`, `11-componentes.puml` |
| Implantação | Infraestrutura, contratante | Nós, disponibilidade, segurança | `12-implantacao.puml` |
| Dados | DBA, desenvolvedores | Persistência, integridade, rastreabilidade | `13-der.puml`, capítulo 8 |

## 7.2 Diagrama de pacotes

**Fonte:** `../diagramas/plantuml/10-pacotes.puml` · SVG: `../diagramas/exportados/10-pacotes.svg`

| Pacote | Conteúdo | Dependências permitidas |
|---|---|---|
| `Interface` | Web/Mobile e API REST `/api/v1` | → Aplicação, → Segurança |
| `Aplicação` | Serviços de caso de uso (`ServicoAgenda`, `ServicoTriagem`, `ServicoNotificacao`) | → Domínio, → Segurança |
| `Domínio` | Entidades, enums e contratos (`IRepositorio<T>`, `INotificador`, `IAuditavel`) | Nenhuma (núcleo estável) |
| `Segurança` | Autenticação, RBAC e auditoria | → Domínio |
| `Infraestrutura` | Repositórios MySQL, adaptadores de notificação e armazenamento de documentos | realiza Domínio; → Integração |
| `Integração` | Provedor externo de e-mail/SMS/push | Nenhuma |

**Regra arquitetural (RNF-010):** as dependências apontam para dentro. `Domínio` não conhece `Infraestrutura` nem `Interface`. O diagrama não contém ciclos.

## 7.3 Diagrama de componentes

**Fonte:** `../diagramas/plantuml/11-componentes.puml` · SVG: `../diagramas/exportados/11-componentes.svg`

| Componente | Interface fornecida / consumida | Responsabilidade |
|---|---|---|
| API REST | Fornece `/api/v1` (OpenAPI) | Expõe casos de uso e valida token |
| Serviços de Aplicação | Consome `IRepositorio<T>` e `INotificador` | Orquestra transações de caso de uso |
| Núcleo de Domínio | Fornece entidades e regras | Mantém invariantes (RN-001…RN-018) |
| Autenticação/RBAC | Consome `Perfil`, `Usuario` | `pode()` com negação por padrão |
| Serviço de Auditoria | Implementa `IAuditavel` | Gravação append-only |
| Repositório MySQL | Implementa `IRepositorio<T>` | Persistência InnoDB |
| Adaptadores E-mail/SMS/Push | Implementam `INotificador` | Estratégia de entrega (polimorfismo) |
| Armazenamento de documentos | Consome serviço de aplicação | URI cifrada, sem conteúdo clínico |

**Contratos principais:**

```text
IRepositorio<T> : salvar(T): T | buscarPorId(Long): T | listar(): List<T>
INotificador    : enviar(destinatario: String, mensagem: String): boolean
IAuditavel      : registrar(acao: String, detalhes: String): void
```

**Justificativa:** trocar o provedor de notificação ou o banco não altera o núcleo de domínio (OCP/DIP). A API é versionada para compatibilidade (RNF-006).

## 7.4 Diagrama de implantação

**Fonte:** `../diagramas/plantuml/12-implantacao.puml` · SVG: `../diagramas/exportados/12-implantacao.svg`

| Nó | Artefatos | Protocolo / evidência |
|---|---|---|
| Dispositivo do usuário | Cliente Web/Mobile | HTTPS para o gateway |
| Gateway / balanceador | TLS 1.2+, WAF | RNF-008 (sem protocolo obsoleto) |
| Servidor de aplicação A e B | API REST v1 + serviços de domínio | Duas instâncias → RNF-005 |
| Servidor de banco | MySQL 8 primário, réplica de leitura, backup diário | FK/CHECK no DDL; RNF-004 e RNF-005 |
| Armazenamento de objetos | Documentos cifrados AES-256 | RNF-008, RN-016 |
| Ambiente externo | Provedor e-mail/SMS e destinatário autorizado | UC-014, RN-012 |

**Decisão de desempenho:** consultas de agenda usam a réplica de leitura e índices `(psicologo_id, inicio)` e `(psicologo_id, dia_semana)` para atender p95 < 500 ms com 100 usuários concorrentes (RNF-004).

## 7.5 Decisões arquiteturais registradas (ADRs simplificadas)

| ID | Decisão | Alternativa | Consequência |
|---|---|---|---|
| ADR-01 | Monolito modular em camadas, com API REST | Microsserviços | Escopo de 300 profissionais não justifica complexidade distribuída; módulos preservam coesão |
| ADR-02 | MySQL 8 com InnoDB | Document store | Integridade referencial e CHECK são centrais (RN-005, RN-011) |
| ADR-03 | RBAC com negação por padrão | ACL por objeto | Perfis são compreensíveis e auditáveis (RNF-002) |
| ADR-04 | Notificação atrás de `INotificador` | Chamada direta ao SMTP | Testabilidade, troca de canal e falhas controladas (CT-09) |
| ADR-05 | Inativação lógica | Exclusão física | Histórico clínico conceitual e auditoria preservados (RN-015) |
| ADR-06 | Réplica de leitura | Escala vertical | Custo baixo e atende RNF-004 |
| ADR-07 | Contrato OpenAPI versionado | Endpoint sem contrato | Compatibilidade entre cliente web e móvel (RNF-006) |

## 7.6 Verificação de dependências

| Verificação | Resultado |
|---|---|
| `Domínio` não importa `Infraestrutura` | Atendido — repositórios são implementações de contratos declarados no domínio |
| Componentes e pacotes coerentes | `Aplicação` usa os mesmos serviços em ambos os diagramas |
| Nenhuma dependência circular | Atendido — cadeia `Interface → Aplicação → Domínio` e `Infraestrutura → Domínio` |
| Implantação compatível com componentes | API, domínio, repositório, adaptadores e armazenamento aparecem nos nós |
| Segurança transversal | Gateway (TLS), RBAC e auditoria presentes em todas as visões relevantes |


---

# 8. Persistência e mapeamento objeto-relacional

**DER lógico:** `../diagramas/plantuml/13-der.puml` · SVG: `../diagramas/exportados/13-der.svg`  
**Script DDL:** `../persistencia/ddl-mysql.sql` (MySQL 8 / InnoDB, com PK, FK, UNIQUE, CHECK e índices)

## 8.1 Modelo relacional resumido

| # | Tabela | PK | FKs / cardinalidades | Restrições principais |
|---|---|---|---|---|
| 1 | `perfil` | `id` | — | `nome UNIQUE` |
| 2 | `permissao` | `id` | — | `codigo UNIQUE` |
| 3 | `perfil_permissao` | `(perfil_id, permissao_id)` | → `perfil`, → `permissao` | N:N resolvida |
| 4 | `usuario` | `id` | → `perfil` (N:1) | `email UNIQUE`, `senha_hash NOT NULL`, `tentativas_login ≤ 3` |
| 5 | `area_atuacao` | `id` | — | `nome UNIQUE`, `codigo UNIQUE` |
| 6 | `pessoa` | `id` | — | `tipo IN ('PROFISSIONAL','CLIENTE')` |
| 7 | `profissional` | `id` (= `pessoa.id`) | → `pessoa`, → `area_atuacao` | `registro_profissional UNIQUE` |
| 8 | `psicologo` | `id` (= `profissional.id`) | → `profissional` | 1:1 de especialização |
| 9 | `cliente` | `id` (= `pessoa.id`) | → `pessoa` | `situacao` enumerada |
| 10 | `vinculo` | `id` | → `psicologo`, → `cliente` | `UNIQUE(cliente_id, ativo_virtual)` (RN-005) |
| 11 | `disponibilidade` | `id` | → `psicologo` | `hora_fim > hora_inicio` |
| 12 | `agendamento` | `id` | → `vinculo` (composto), → `disponibilidade` | `UNIQUE(disponibilidade_id, inicio)`, `fim > inicio` |
| 13 | `atendimento` | `id` | → `agendamento` | `agendamento_id UNIQUE` (0..1) |
| 14 | `registro_evolucao` | `id` | → `atendimento` | `ON DELETE CASCADE` (composição) |
| 15 | `triagem_risco` | `id` | → `atendimento` | `atendimento_id UNIQUE`, `nivel` enumerado |
| 16 | `plano_seguranca` | `id` | → `triagem_risco` | `triagem_id UNIQUE`, cascade |
| 17 | `consentimento` | `id` | → `cliente` | `UNIQUE(cliente_id, tipo)`, `versao_termo NOT NULL` |
| 18 | `notificacao` | `id` | → `triagem_risco` | `tentativas ≤ 5`, `situacao` enumerada |
| 19 | `documento` | `id` | → `cliente` | `uri NOT NULL` (cifrada) |
| 20 | `auditoria` | `id` | → `usuario` | append-only, retenção 5 anos |

## 8.2 Dicionário de dados

Legenda: **O** = obrigatório, **N** = opcional. A coluna *Origem* liga o campo ao requisito/regra e à classe de domínio.

### 8.2.1 Identidade e acesso

| Tabela | Coluna | Tipo | O/N | Domínio / regra | Origem |
|---|---|---|---|---|---|
| `perfil` | `id` | BIGINT PK | O | Auto incremento | `Perfil.id` / RF-003 |
| `perfil` | `nome` | VARCHAR(80) | O | Único; ex.: `ADMIN_GERAL`, `PSICOLOGO`, `ATENDENTE`, `CLIENTE` | RF-003, RN-003 |
| `perfil` | `descricao` | VARCHAR(255) | N | Texto livre | RF-003 |
| `permissao` | `id` | BIGINT PK | O | Auto incremento | `Permissao.id` |
| `permissao` | `codigo` | VARCHAR(80) | O | Único; `MODULO.ACAO` | RF-003 |
| `perfil_permissao` | `perfil_id` | BIGINT PK/FK | O | → `perfil.id` | RN-003 |
| `perfil_permissao` | `permissao_id` | BIGINT PK/FK | O | → `permissao.id` | RN-003 |
| `usuario` | `id` | BIGINT PK | O | Auto incremento | `Usuario.id` |
| `usuario` | `perfil_id` | BIGINT FK | O | → `perfil.id`; um perfil por usuário | RF-002, RN-003 |
| `usuario` | `email` | VARCHAR(255) | O | Único; formato e-mail; mascarado em logs | RF-001, RNF-009 |
| `usuario` | `senha_hash` | VARCHAR(255) | O | Argon2id/bcrypt + salt; **nunca texto puro** | `Usuario.senhaHash`, RNF-001, RN-014 |
| `usuario` | `tentativas_login` | INT | O | 0..3; 3 → bloqueio | `Usuario.tentativasLogin`, RN-002 |
| `usuario` | `ativo` | BOOLEAN | O | true/false | RN-001 |
| `usuario` | `bloqueado` | BOOLEAN | O | true/false; desbloqueio só por admin | RN-002 |
| `usuario` | `criado_em` / `atualizado_em` | DATETIME | O | Data/hora do servidor | Auditoria |

### 8.2.2 Pessoas, profissionais e clientes

| Tabela | Coluna | Tipo | O/N | Domínio / regra | Origem |
|---|---|---|---|---|---|
| `area_atuacao` | `id` / `nome` / `codigo` | BIGINT / VARCHAR | O | `nome` e `codigo` únicos; clínica, organizacional, escolar, hospitalar, social, jurídica, esportiva, outra | RF-004 |
| `pessoa` | `id` | BIGINT PK | O | Auto incremento | `Pessoa.id` |
| `pessoa` | `nome` | VARCHAR(150) | O | Nome fictício nas amostras | `Pessoa.nome` |
| `pessoa` | `codigo_externo` | VARCHAR(60) | N | Código administrativo; mascarado em logs | `Pessoa.codigoExterno`, RF-005 |
| `pessoa` | `tipo` | ENUM | O | `PROFISSIONAL` ou `CLIENTE` | Estratégia TPT |
| `pessoa` | `criado_em` | DATETIME | O | Data/hora | RF-005 |
| `profissional` | `id` | BIGINT PK/FK | O | = `pessoa.id` | `Profissional.id` |
| `profissional` | `area_atuacao_id` | BIGINT FK | O | → `area_atuacao.id` | RF-004 |
| `profissional` | `registro_profissional` | VARCHAR(30) | O | Único; CRP | `Profissional.registroProfissional`, RN-004 |
| `profissional` | `ativo` | BOOLEAN | O | Inativação lógica | RN-015 |
| `psicologo` | `id` | BIGINT PK/FK | O | = `profissional.id` | `Psicologo.id` |
| `psicologo` | `especialidades` | VARCHAR(255) | N | Lista conceitual separada por `;` | RF-004 |
| `psicologo` | `carga_horaria` | INT | N | Horas semanais | RF-004 |
| `psicologo` | `modalidade` | VARCHAR(40) | N | Presencial, remoto ou híbrido | RF-004 |
| `cliente` | `id` | BIGINT PK/FK | O | = `pessoa.id` | `Cliente.id` |
| `cliente` | `situacao` | ENUM | O | `ATIVO`, `INATIVO`, `SUSPENSO` | RF-005 |

### 8.2.3 Agenda e atendimento

| Tabela | Coluna | Tipo | O/N | Domínio / regra | Origem |
|---|---|---|---|---|---|
| `vinculo` | `id` | BIGINT PK | O | Auto incremento | `Vinculo.id` |
| `vinculo` | `psicologo_id` | BIGINT FK | O | → `psicologo.id` | RF-006 |
| `vinculo` | `cliente_id` | BIGINT FK | O | → `cliente.id`; único com `ativo_virtual` | RN-005 |
| `vinculo` | `inicio` / `fim` | DATE | O / N | `fim ≥ inicio` quando presente | RF-006 |
| `vinculo` | `situacao` | ENUM | O | `ATIVO` ou `ENCERRADO` | RN-005 |
| `vinculo` | `ativo_virtual` | TINYINT GERADO | O | 1 se `ATIVO`, senão NULL; sustenta UNIQUE parcial | RN-005 |
| `disponibilidade` | `id` | BIGINT PK | O | Auto incremento | `Disponibilidade.id` |
| `disponibilidade` | `psicologo_id` | BIGINT FK | O | → `psicologo.id` | RF-007 |
| `disponibilidade` | `dia_semana` | TINYINT | N | 1..7; NULL se pontual | RF-007 |
| `disponibilidade` | `hora_inicio` / `hora_fim` | TIME | O | `hora_fim > hora_inicio` | RF-007 |
| `disponibilidade` | `recorrente` | BOOLEAN | O | Default true | RF-007 |
| `disponibilidade` | `vigente_ate` | DATE | N | Limite da recorrência | RF-007 |
| `agendamento` | `id` | BIGINT PK | O | Auto incremento | `Agendamento.id` |
| `agendamento` | `vinculo_id` | BIGINT FK | O | → `vinculo.id`; FK composta com psicólogo e cliente | RN-006 |
| `agendamento` | `psicologo_id` / `cliente_id` | BIGINT FK | O | Cópia controlada do vínculo para índice | RNF-004 |
| `agendamento` | `disponibilidade_id` | BIGINT FK | N | → `disponibilidade.id`; `SET NULL` se removida | RF-008 |
| `agendamento` | `inicio` / `fim` | DATETIME | O | `fim > inicio`; `UNIQUE(disponibilidade_id, inicio)` | RN-006 |
| `agendamento` | `situacao` | ENUM | O | 6 estados da máquina | RN-007, RN-008 |
| `agendamento` | `motivo_cancelamento` | VARCHAR(255) | N | Obrigatório quando cancelado | RN-008 |
| `agendamento` | `origem` | VARCHAR(40) | N | WEB, MOBILE, ATENDENTE | RF-008 |
| `atendimento` | `id` | BIGINT PK | O | Auto incremento | `Atendimento.id` |
| `atendimento` | `agendamento_id` | BIGINT FK | O | Único: no máximo 1 atendimento por sessão | RN-009 |
| `atendimento` | `resumo_conceitual` | TEXT | N | Sem dado identificável | `Atendimento.resumoConceitual`, RN-010 |
| `atendimento` | `situacao` | ENUM | O | `RASCUNHO`, `FINALIZADO`, `ARQUIVADO` | RF-010 |
| `atendimento` | `iniciado_em` / `finalizado_em` | DATETIME | N | Data/hora da sessão conceitual | RF-010 |
| `registro_evolucao` | `id` | BIGINT PK | O | Auto incremento | `RegistroEvolucao.id` |
| `registro_evolucao` | `atendimento_id` | BIGINT FK | O | `ON DELETE CASCADE` (composição) | RF-010 |
| `registro_evolucao` | `descricao_conceitual` | TEXT | O | Sem dado clínico real | RN-010 |

### 8.2.4 Inovação e governança

| Tabela | Coluna | Tipo | O/N | Domínio / regra | Origem |
|---|---|---|---|---|---|
| `triagem_risco` | `id` | BIGINT PK | O | Auto incremento | `TriagemRisco.id` |
| `triagem_risco` | `atendimento_id` | BIGINT FK | O | Único | RF-012 |
| `triagem_risco` | `sinais` | JSON | O | Categorias: `IDEACAO_SUICIDA`, `AUTOLESAO`, `VIOLENCIA`, `ISOLAMENTO`, etc. | `TriagemRisco.sinais`, RN-010/011 |
| `triagem_risco` | `descricao_conceitual` | TEXT | N | Sem identificação de paciente | RN-010 |
| `triagem_risco` | `nivel` | ENUM | O | `BAIXO`, `MODERADO`, `ALTO` | RN-011 |
| `triagem_risco` | `situacao` | ENUM | O | `ABERTA`, `PLANO_DEFINIDO`, `ENCAMINHADA`, `ENCERRADA` | RF-012 |
| `triagem_risco` | `regra_versao` | VARCHAR(20) | O | Versão da regra aplicada, ex.: `RN-011-v1.0` | CT-08 |
| `triagem_risco` | `criado_em` | DATETIME | O | Data/hora | RF-012 |
| `plano_seguranca` | `id` | BIGINT PK | O | Auto incremento | `PlanoSeguranca.id` |
| `plano_seguranca` | `triagem_id` | BIGINT FK | O | Único; cascade | RF-012 |
| `plano_seguranca` | `medidas` | JSON | O | Lista de medidas conceituais | RF-012 |
| `plano_seguranca` | `contatos_autorizados` | JSON | N | Destinatários autorizados | RN-012 |
| `plano_seguranca` | `ativo` / `revisado_em` | BOOLEAN / DATETIME | O / N | Controle de vigência | RF-012 |
| `consentimento` | `id` | BIGINT PK | O | Auto incremento | `Consentimento.id` |
| `consentimento` | `cliente_id` | BIGINT FK | O | → `cliente.id` | RF-013 |
| `consentimento` | `tipo` | ENUM | O | `COMPARTILHAMENTO_RISCO`, `NOTIFICACAO`, `TELEATENDIMENTO`; único por cliente | RF-013 |
| `consentimento` | `ativo` | BOOLEAN | O | Revogação prevalece | RN-012, RN-018 |
| `consentimento` | `concedido_em` / `revogado_em` | DATETIME | N | Data/hora das decisões | RF-013 |
| `consentimento` | `versao_termo` | VARCHAR(20) | O | Versão do termo aceito | RN-018 |
| `notificacao` | `id` | BIGINT PK | O | Auto incremento | `Notificacao.id` |
| `notificacao` | `triagem_id` | BIGINT FK | N | → `triagem_risco.id` | RF-014 |
| `notificacao` | `destinatario` | VARCHAR(255) | O | Responsável autorizado | RN-012 |
| `notificacao` | `canal` | ENUM | O | `EMAIL`, `SMS`, `PUSH` | Polimorfismo `INotificador` |
| `notificacao` | `conteudo` | TEXT | O | Sem dado clínico identificável | RNF-009 |
| `notificacao` | `situacao` | ENUM | O | `PENDENTE`, `ENVIADA`, `FALHA` | RF-014 |
| `notificacao` | `tentativas` | INT | O | 0..5 | RF-014 |
| `documento` | `id` | BIGINT PK | O | Auto incremento | `Documento.id` |
| `documento` | `cliente_id` | BIGINT FK | O | → `cliente.id` | RN-016 |
| `documento` | `titulo` / `tipo` | VARCHAR | O / N | Título obrigatório | RF-017 |
| `documento` | `uri` | VARCHAR(512) | O | Referência cifrada no storage | RNF-008 |
| `auditoria` | `id` | BIGINT PK | O | Auto incremento | `Auditoria.id` |
| `auditoria` | `ator_id` | BIGINT FK | N | → `usuario.id` | RN-013 |
| `auditoria` | `acao` / `entidade` | VARCHAR(80) | O | Ex.: `LOGIN`, `AGENDAMENTO_CRIADO` | RN-013 |
| `auditoria` | `entidade_id` | BIGINT | N | Identificador do objeto afetado | RN-013 |
| `auditoria` | `detalhes` | JSON | N | Sem senha, sem e-mail completo | RNF-009 |
| `auditoria` | `ip_mascarado` | VARCHAR(64) | N | Ex.: `192.0.2.xxx` | RNF-009 |
| `auditoria` | `criado_em` | DATETIME | O | Data/hora; retenção 5 anos | RNF-003 |

## 8.3 Mapeamento classe ↔ tabela e atributo ↔ coluna

| Classe de domínio | Tabela | Observações de mapeamento |
|---|---|---|
| `Pessoa` (abstrata) | `pessoa` | Colunas comuns `id`, `nome`, `codigoExterno → codigo_externo`, `criadoEm → criado_em` |
| `Profissional` (abstrata) | `profissional` | `registroProfissional → registro_profissional`, `ativo`; PK = FK para `pessoa` |
| `Psicologo` | `psicologo` | `especialidades`, `cargaHoraria → carga_horaria`, `modalidade`; PK = FK para `profissional` |
| `Cliente` | `cliente` | `situacao`; PK = FK para `pessoa` |
| `Usuario` | `usuario` | `senhaHash → senha_hash`, `tentativasLogin → tentativas_login` |
| `Perfil` | `perfil` | — |
| `Permissao` | `permissao` | — |
| Associação `Perfil`–`Permissao` | `perfil_permissao` | Tabela de junção com PK composta |
| `AreaAtuacao` | `area_atuacao` | — |
| `Vinculo` | `vinculo` | Classe de associação mapeada como entidade com `ativo_virtual` para unicidade parcial |
| `Disponibilidade` | `disponibilidade` | — |
| `Agendamento` | `agendamento` | `motivoCancelamento → motivo_cancelamento`; `psicologo_id`/`cliente_id` derivados do vínculo |
| `Atendimento` | `atendimento` | `resumoConceitual → resumo_conceitual` |
| `RegistroEvolucao` | `registro_evolucao` | `descricaoConceitual → descricao_conceitual`; cascade |
| `TriagemRisco` | `triagem_risco` | `sinais` JSON; `regraVersao → regra_versao` |
| `PlanoSeguranca` | `plano_seguranca` | `contatosAutorizados → contatos_autorizados` JSON |
| `Consentimento` | `consentimento` | `versaoTermo → versao_termo`, `concedidoEm → concedido_em` |
| `Notificacao` | `notificacao` | `tentativas`, `situacao`; `destinatario` mascarado em logs |
| `Documento` | `documento` | `uri` aponta para storage cifrado |
| `Auditoria` | `auditoria` | `ipMascarado → ip_mascarado`, `criadoEm → criado_em` |

**Convenção de nomes:** classes/atributos em `PascalCase`/`camelCase` no código; tabelas/colunas em `snake_case` no banco. O mapper é explícito, sem inferência mágica, facilitando revisão.

## 8.4 Estratégia para herança

Adotou-se **Table-per-Type (TPT)**:

```
pessoa (id, nome, codigo_externo, tipo)
   ├── profissional (id = pessoa.id, registro_profissional, ativo, area_atuacao_id)
   │      └── psicologo (id = profissional.id, especialidades, carga_horaria, modalidade)
   └── cliente (id = pessoa.id, situacao)
```

**Justificativa:** evita many colunas nulas (TPH) e evita junções redundantes para consultas de Pessoa (TPC). `Psicologo substitui Profissional` (LSP) sem duplicar `registroProfissional`. O `tipo` em `pessoa` permite validação rápida de consistência.

## 8.5 Associações muitos-para-muitos

| Relação N:N | Resolução | Tabela | Cardinalidade persistida |
|---|---|---|---|
| `Perfil` ↔ `Permissao` | Tabela de junção com PK composta | `perfil_permissao` | 1:N + N:1 |
| `Psicologo` ↔ `Cliente` | Classe de associação `Vinculo` | `vinculo` | 1:N de cada lado, com vigência |

A unicidade de vínculo ativo por cliente usa uma **coluna gerada** `ativo_virtual` e `UNIQUE(cliente_id, ativo_virtual)`: quando o vínculo é encerrado, a coluna vira `NULL` e o índice permite novo vínculo ativo — implementando RN-005 sem lógica de aplicação frágil.

## 8.6 Integridade, exclusão/inativação e normalização

- **Integridade referencial:** todas as FKs usam `ON DELETE RESTRICT` ou `ON UPDATE CASCADE`; composições usam `CASCADE`; `disponibilidade` removida vira `NULL` em `agendamento` (`SET NULL`).
- **Exclusão lógica:** `usuario.ativo`, `profissional.ativo`, `cliente.situacao`, `vinculo.situacao` e `documento` preservam histórico (RN-015). Nenhum `DELETE` físico em entidades sensíveis.
- **Auditoria append-only:** privilégios de `UPDATE`/`DELETE` devem ser revogados na conta da aplicação; retenção de 5 anos (RNF-003).
- **Normalização:** modelo em **3FN** — atributos dependem de chave, chave inteira e nada além da chave. A única desnormalização controlada é `agendamento.psicologo_id`/`cliente_id`, justificada pelo índice `(psicologo_id, inicio)` para RNF-004; a FK **composta** para `vinculo(id, psicologo_id, cliente_id)` garante que as cópias não divirjam.
- **Segurança de dados:** `senha_hash` nunca é lido por telas; `detalhes` de auditoria e logs são mascarados; `sinais` e `resumo_conceitual` são categóricos/conceituais (RN-010).

## 8.7 Verificação ORM ↔ UML ↔ DER

| Verificação | Resultado |
|---|---|
| Toda entidade persistente tem tabela | Sim — 19 classes mapeadas para 20 tabelas (incluindo junção) |
| Toda associação 1:N tem FK | Sim — ver coluna *FKs* da tabela 8.1 |
| Toda multiplicidade respeitada | Sim — `Agendamento 0..1 Atendimento` → `UNIQUE`; `Perfil 1..* Permissao` → tabela de junção |
| Composições em cascata | `registro_evolucao` e `plano_seguranca` com `ON DELETE CASCADE` |
| Herança mapeada explicitamente | TPT com PK = FK |
| Nenhum dado real de paciente | Sim — todos os valores de exemplo são fictícios |


---

# 9. Plano de qualidade e aplicação das normas

## 9.1 ISO/IEC 25010:2023 — plano com critérios mensuráveis

Foram selecionadas as **nove** características do modelo de qualidade do produto da ISO/IEC 25010:2023, convertidas em requisitos e critérios verificáveis. Cada critério possui identificador `Q-xx`, meta e evidência no dossiê.

| ID | Característica (25010:2023) | Critério de qualidade | Meta mensurável | Evidência no dossiê | Verificação |
|---|---|---|---|---|---|
| **Q-01** | Adequação funcional | Cobertura dos RF e das regras pelos casos de uso e modelos | 100% dos 17 RF rastreados a UC, classe, tabela e teste; 0 órfãos | Capítulo 11; catálogo de UCs | Revisão cruzada, CT-01…CT-12 |
| **Q-02** | Eficiência de desempenho | Consultas de agenda e disponibilidade com índice adequado | p95 < 500 ms com 100 usuários concorrentes; 2 índices presentes no DDL | `idx_ag_psi_inicio`, `idx_disp_psi_dia`; réplica de leitura | CT-05 + teste de carga conceitual |
| **Q-03** | Compatibilidade | API REST versionada e contrato comum a web/mobile | `/api/v1` documentado em OpenAPI; cliente web e móvel consomem o mesmo contrato | Componentes, ADR-07, RNF-006 | Revisão de contrato |
| **Q-04** | Capacidade de interação | Fluxos claros, erros legíveis e acessibilidade | 100% dos fluxos alternativos especificados; 0 erros críticos de acessibilidade no roteiro WCAG 2.2 AA | UCs, RNF-007 | CT-01, CT-05, CT-09 |
| **Q-05** | Confiabilidade | Estados recuperáveis, exceções modeladas, backup testado | 100% dos estados com evento/guarda/ação; 1 restauração de backup/mês | Máquinas de estados, RNF-005, RNF-012 | CT-06, CT-09, CT-12 |
| **Q-06** | Segurança | Autenticação, RBAC, hash de senha, auditoria e consentimento | 0 senhas em claro; 100% das operações sensíveis auditadas; RBAC com negação por padrão | UC-001, UC-013/014, `Auditoria`, RN-012…RN-014 | CT-01, CT-09, CT-10 |
| **Q-07** | Manutenibilidade | Coesão, baixo acoplamento, modularidade, testabilidade, rastreabilidade | 0 dependências circulares; 100% das mensagens de sequência correspondem a operações conhecidas | Pacotes, componentes, matriz | Revisão de arquitetura; capítulo 11 |
| **Q-08** | Flexibilidade | Adaptação às diferentes áreas da Psicologia e troca de canais | Nova área = novo registro em `area_atuacao`, sem mudança de código; novo canal = nova classe `INotificador` | `AreaAtuacao`, Strategy, ADR-04 | Revisão de modelo; CT-03 |
| **Q-09** | Proteção operacional (*Safety*) | Riscos de uso indevido e falhas críticas reconhecidos | Triagem classificada; encaminhamento exige consentimento; agregação mínima de 5; dado real proibido | UC-012/014, RN-010…012, RN-017 | CT-08, CT-09, CT-11 |

**Relação com os RNF:** RNF-001/002/003/008/009 → Q-06 e Q-05; RNF-004 → Q-02; RNF-005 → Q-05; RNF-006 → Q-03; RNF-007 → Q-04; RNF-010/011 → Q-07; RNF-012 → Q-05 e Q-04.

### 9.1.1 Por que cada característica importa para este produto

- **Adequação funcional:** a organização contratante precisa que cadastro, agenda, atendimento e triagem funcionem como um todo, não como ilhas.
- **Desempenho:** consultas de agenda ocorrem no pico de agendamentos; sem índice, a experiência degrada.
- **Compatibilidade:** dois clientes (web e móvel) devem consumir o mesmo contrato sem adaptações especiais.
- **Capacidade de interação:** profissionais sob pressão precisam de mensagens de erro claras e navegação acessível.
- **Confiabilidade:** cancelamento e bloqueio mudam estados; a recuperação precisa ser previsível.
- **Segurança:** é o requisito mais sensível do domínio (dados de saúde e consentimento).
- **Manutenibilidade:** outra equipe implementará o sistema lendo apenas este dossiê.
- **Flexibilidade:** há oito áreas de atuação listadas e a organização prevê outras.
- **Proteção operacional:** uma triagem mal encaminhada ou um indicador que reidentifique uma pessoa são riscos reais de uso indevido.

## 9.2 ISO/IEC 25019:2023 — qualidade em uso

A norma de qualidade em uso complementa a 25010 ao avaliar o valor do produto **em contexto real de uso**. Não é um segundo conjunto de diagramas, mas uma análise de efetividade para os cenários modelados.

| Característica de qualidade em uso | Cenário do PsiConecta | Medida conceitual | Evidência |
|---|---|---|---|
| Efetividade (*effectiveness*) | Psicólogo consegue registrar triagem e definir plano sem perder dados | 100% dos campos obrigatórios salvos; 0 triagens órfãs | UC-012, CT-08 |
| Eficiência em uso (*efficiency*) | Agendar sessão em poucos passos | UC-008 com 5 passos principais; sem dupla digitação de cliente | UC-008, CT-05 |
| Satisfação (*satisfaction*) | Cliente entende o consentimento e pode revogá-lo | Termo versionado e decisão reversível com confirmação | UC-013, RN-018 |
| Liberdade de risco (*freedom from risk*) | Risco alto não é omitido; dado não é vazado | Encaminhamento exige consentimento; agregação mínima de 5 | UC-014, CT-09, CT-11 |
| Cobertura de contexto (*context coverage*) | Uso por clínico, escolar, organizacional e outras áreas | `AreaAtuacao` configurável; perfis por área | RF-004, Q-08 |

## 9.3 Aplicação das referências normativas

| Referência | Situação | Como influenciou este dossiê |
|---|---|---|
| **ISO/IEC 9126-1:2001** | **Retirada** — referência histórica | Usada apenas para explicar a evolução para a família SQuaRE/25010. Não é citada como norma atual em requisitos nem em critérios |
| **ISO/IEC 25010:2023** | Vigente | Estruturou o plano de qualidade (9 características), Q-01…Q-09 e os RNF mensuráveis |
| **ISO/IEC 25019:2023** | Vigente | Orientou a análise de qualidade em uso por contexto (item 9.2) |
| **ISO/IEC 15504-2:2003** | **Retirada** — referência histórica | Substituída pela família 330xx; mencionada apenas no histórico do capítulo 10 |
| **Família ISO/IEC 330xx** | Vigente | Base da autoavaliação de processo com evidências e níveis de capacidade (capítulo 10) |
| **ISO/IEC/IEEE 12207:2026** | Vigente | Estruturou as atividades de concepção, desenvolvimento, operação, manutenção e retirada (capítulo 10) |
| **ISO/IEC/IEEE 29148:2018** | Vigente | Orientou requisitos com identificadores, critérios de aceite e rastreabilidade (capítulos 3 e 11) |
| **ISO/IEC/IEEE 42010:2022** | Vigente | Orientou a descrição de arquitetura por stakeholders, concerns, viewpoints e views (capítulo 7) |
| **ISO/IEC 19505-2:2012 / UML 2** | Vigente | Notação dos 15 diagramas UML e do DER em fontes PlantUML editáveis |

### 9.3.1 Evolução histórica — como explicar na defesa

> “A ISO/IEC 9126-1:2001 foi o modelo clássico de qualidade de produto, com seis características. Ela foi retirada e absorvida pela família SQuaRE; hoje usamos a **ISO/IEC 25010:2023**, com nove características, que nos permitiu transformar segurança, confiabilidade e manutenibilidade em critérios mensuráveis para o PsiConecta. Da mesma forma, a ISO/IEC 15504 foi retirada e substituída pela família **ISO/IEC 330xx**, que usamos para avaliar nosso próprio processo com base em evidências, e não apenas com uma nota subjetiva.”

## 9.4 Matriz de verificação de qualidade

| Critério | Artefato verificado | Método de verificação | Resultado esperado |
|---|---|---|---|
| Q-01 | Matriz de rastreabilidade | Contagem de órfãos | 0 órfãos |
| Q-02 | DDL + implantação | Inspeção de índices + plano de consulta conceitual | Índices presentes |
| Q-03 | Componentes + API | Revisão do contrato `/api/v1` | Contrato único |
| Q-04 | Especificações de UC | Leitura dos fluxos alternativos | Cobertura completa |
| Q-05 | Máquinas de estados | Revisão de transições e backup | Guardas e ações presentes |
| Q-06 | UC-001, UC-013, UC-014, DDL | CT-01, CT-09, CT-10 | Sem senha; auditoria; consentimento |
| Q-07 | Pacotes, componentes, sequências | Busca de dependência circular e mensagem órfã | Nenhuma |
| Q-08 | `AreaAtuacao`, `INotificador` | Adição conceitual de área/canal | Sem mudança no núcleo |
| Q-09 | Triagem, consentimento, indicadores | CT-08, CT-09, CT-11 | Risco tratado; privacidade preservada |


---

# 10. Processo e capacidade — autoavaliação simplificada

Esta autoavaliação usa a **família ISO/IEC 330xx** (sucessora da ISO/IEC 15504, retirada) para descrever a capacidade do **processo de modelagem**, com base em evidências produzidas pelo próprio grupo, e a **ISO/IEC/IEEE 12207:2026** para estruturar o ciclo de vida.

**Escala simplificada de capacidade (330xx):** 1 = realizado; 2 = gerenciado; 3 = estabelecido; 4 = quantitativamente gerenciado; 5 = otimizando. A avaliação é simplificada e educacional: não substitui uma avaliação formal de processos.

## 10.1 Quadro Processo → Objetivo → Atividades → Produto → Evidência → Situação → Melhoria

| ID | Processo | Objetivo | Atividades realizadas | Produto de trabalho | Evidência | Situação (330xx) | Melhoria proposta |
|---|---|---|---|---|---|---|---|
| **PR-01** | Planejamento e distribuição de responsabilidades | Definir escopo, papéis e cronograma da modelagem | Reunião inicial; leitura do enunciado; divisão em 6 funções; marcos por etapa | Plano de trabalho e `relatorio-equipe/funcoes-e-atuacao.md` | Matriz de funções com atuação por etapa | **3 — estabelecido** | Registrar decisões em ADR com data e responsável |
| **PR-02** | Levantamento e análise de requisitos | Converter o problema em requisitos verificáveis | Análise da situação-problema; identificação de atores; escrita de RF/RNF/RN; histórias e aceite | `01-contexto-e-escopo.md`, `02-stakeholders-glossario.md`, `03-requisitos-e-regras.md` | 17 RF, 12 RNF, 18 RN, 18 critérios de aceite, 12 testes | **3 — estabelecido** | Validar requisitos com um psicólogo real na próxima iteração |
| **PR-03** | Produção dos modelos | Representar estrutura, comportamento e arquitetura | Construção de 16 diagramas em PlantUML; escrita das especificações | `diagramas/plantuml/*.puml`, capítulos 4–8 | Fontes editáveis + exportações SVG + especificações textuais | **3 — estabelecido** | Padronizar estilos (skinparam) em arquivo compartilhado |
| **PR-04** | Verificação de consistência | Garantir que os artefatos descrevam o mesmo sistema | Revisão cruzada ator→UC→classe→mensagem→tabela; checklist do item 21 | `11-rastreabilidade.md`, `checklist-final.md` | Matriz com 0 órfãos; regras de consistência 9.1–9.9 do enunciado | **3 — estabelecido** | Automatizar checagem de IDs com script no repositório |
| **PR-05** | Controle de versão | Rastrear evolução dos artefatos | Organização em pastas; README; versionamento explícito do dossiê (v1.0) | Repositório com pastas e README | `README.md`, histórico de commits (a anexar na entrega) | **2 — gerenciado** | Definir convenção de mensagens de commit e tag de entrega |
| **PR-06** | Gestão de mudanças | Avaliar impacto de alterações antes de aplicá-las | Regra de revisão dos artefatos relacionados; ADRs registrados | Decisões em `05-modelo-de-dominio.md` e `07-arquitetura.md` | 7 ADRs com alternativa e consequência | **2 — gerenciado** | Criar formulário de impacto (artefatos afetados + aprovador) |
| **PR-07** | Validação com critérios de aceite | Confirmar que o modelo atende ao problema | Execução conceitual dos 12 testes e dos 18 critérios de aceite | `03-requisitos-e-regras.md` (testes e critérios) | CT-01…CT-12 com resultado esperado | **3 — estabelecido** | Registrar datas de execução e evidências de cada teste |
| **PR-08** | Lições aprendidas e melhorias | Capitalizar aprendizados para próximos projetos | Retrospectiva final; melhorias listadas nesta tabela | Este capítulo | 8 melhorias propostas, uma por processo | **2 — gerenciado** | Transformar melhorias em ações com responsável e prazo |

## 10.2 Cobertura do ciclo de vida (ISO/IEC/IEEE 12207:2026)

| Fase do ciclo de vida | Atividades executadas nesta AV3 | Produtos | O que fica para a implementação futura |
|---|---|---|---|
| **Concepção** | Entender problema, delimitar fronteiras, identificar stakeholders, formular questão norteadora | Visão, contexto, premissas, restrições | Contratação e aprovação do dossiê |
| **Desenvolvimento** | Requisitos, UML, persistência, arquitetura, qualidade, verificação | Dossiê completo, DDL, diagramas, matriz | Codificação, testes automatizados, integração contínua |
| **Operação** | Modelar autenticação, RBAC, notificação e implantação (conceitualmente) | UC-001, UC-014, diagrama de implantação | Deploy real, monitoramento, plantão |
| **Manutenção** | Prever inativação lógica, rastreabilidade e gestão de mudanças | RN-015, ADRs, PR-06 | Correções e evolução controlada por versão |
| **Retirada** | Prever retenção de auditoria e preservação de histórico | RNF-003, RN-015 | Arquivamento e descarte seguro após 5 anos |

## 10.3 Síntese da capacidade

| Nível 330xx | Processos neste nível | Interpretação |
|---|---|---|
| 3 — estabelecido | PR-01, PR-02, PR-03, PR-04, PR-07 | Processo padronizado, com produtos de trabalho definidos e evidências |
| 2 — gerenciado | PR-05, PR-06, PR-08 | Processo executado e acompanhado, mas sem padronização organizacional completa |
| 4 e 5 | Nenhum | Não há dados quantitivos nem otimização contínua formal nesta avaliação educacional |

**Situação geral:** capacidade média aproximada **2,6** — suficiente para um projeto acadêmico de modelagem, com espaço claro para evoluir para o nível 3 em controle de versão e gestão de mudanças.

## 10.4 Lições aprendidas

1. **Rastreabilidade desde o início economiza trabalho.** Definir `RF/UC/classe/tabela/CT` cedo evitou retrabalho quando a triagem foi acrescentada.
2. **Regras de negócio devem ser numeradas e testáveis.** RN-012 (consentimento) mudou a modelagem de notificação de “envio simples” para “entidade com estado e falha”.
3. **Diagramas sozinhos não demonstram domínio.** Cada um recebeu objetivo, leitura e relação com o sistema.
4. **Herança exige cuidado.** A cadeia `Pessoa → Profissional → Psicologo` foi mantida porque há “é um” real; agregações foram usadas quando o ciclo de vida é independente.
5. **Segurança é requisito de modelagem, não de implementação.** Hash, RBAC, auditoria e consentimento aparecem em classes, UCs, estados, tabelas e testes.
6. **Normas retiradas devem ser tratadas com clareza.** 9126-1 e 15504 aparecem apenas como contexto histórico.
7. **Fontes editáveis são parte da entrega.** `.puml` e `.sql` permitem que outra equipe revise e evolua o modelo.
8. **Consistência é verificável.** A matriz final com zero órfãos foi a evidência mais forte de qualidade.


---

# 11. Matriz de rastreabilidade e verificação de consistência

A matriz cobre problema → requisito → caso de uso → classe/operação → interação → persistência → qualidade → teste conceitual. **Não há elementos órfãos**: todo requisito possui UC (ou evidência arquitetural explícita), toda classe entidade possui tabela e todo teste rastreia a um requisito.

**Abreviaturas de interação:** `SEQ-A` = sequência de autenticação; `SEQ-G` = sequência de agendamento; `SEQ-T` = sequência de triagem; `SEQ-C` = sequência de cancelamento; `COM` = comunicação; `ATV` = atividades; `PAC` = pacotes; `CMP` = componentes; `IMP` = implantação; `ESP` = especificação textual do caso de uso.

## 11.1 Requisitos funcionais

| RF | Origem no problema | UC | Classe / operação | Interação | Persistência | Qualidade | Teste |
|---|---|---|---|---|---|---|---|
| RF-001 | Planilhas sem controle de acesso | UC-001 | `Usuario.autenticar()`, `Perfil.possuiPermissao()` | SEQ-A | `usuario`, `perfil`, `auditoria` | Q-06, Q-04 | CT-01 |
| RF-002 | Usuários e perfis dispersos | UC-002 | `Usuario.bloquear()`, `Usuario.ativar()` | SEQ-A | `usuario`, `perfil`, `auditoria` | Q-06 | CT-02, CT-10 |
| RF-003 | Permissões informais | UC-003 | `Perfil.adicionarPermissao()`, `removerPermissao()` | SEQ-A | `perfil`, `permissao`, `perfil_permissao` | Q-06, Q-07 | CT-02 |
| RF-004 | Diversas áreas de atuação | UC-004 | `Psicologo.atualizarPerfil()` | SEQ-G (contexto do profissional) | `pessoa`, `profissional`, `psicologo`, `area_atuacao` | Q-08 | CT-03 |
| RF-005 | Cadastro de clientes em planilhas | UC-005 | `Cliente.atualizarSituacao()` | SEQ-G (vínculo) | `pessoa`, `cliente`, `documento` | Q-04 | CT-03 |
| RF-006 | Falta de visão dos vínculos | UC-006 | `Vinculo.ativar()`, `Vinculo.encerrar()` | SEQ-G | `vinculo` | Q-01 | CT-04 |
| RF-007 | Agenda não integrada | UC-007, UC-018 | `Disponibilidade.conflitaCom()` | SEQ-G | `disponibilidade` | Q-02 | CT-05 |
| RF-008 | Agenda não integrada | UC-008 | `Agendamento` (criação), `ServicoAgenda.agendar()` | SEQ-G | `agendamento`, `disponibilidade`, `vinculo` | Q-02, Q-04 | CT-05 |
| RF-009 | Sem confirmação/cancelamento formal | UC-009 | `Agendamento.confirmar()`, `cancelar()` | SEQ-C, estado de agendamento | `agendamento`, `auditoria` | Q-05 | CT-06 |
| RF-010 | Atendimentos em ferramentas soltas | UC-010 | `Atendimento.adicionarEvolucao()`, `finalizar()` | SEQ-T (contexto), ESP | `atendimento`, `registro_evolucao` | Q-01, Q-09 | CT-07 |
| RF-011 | Histórico sem visão clara | UC-011 | `Atendimento` (consulta autorizada) | SEQ-T (`localizar`) | `atendimento`, `registro_evolucao` | Q-01 | CT-07 |
| RF-012 | Riscos não estruturados (inovação) | UC-012 | `TriagemRisco.classificar()`, `definirPlano()` | SEQ-T, COM, ATV | `triagem_risco`, `plano_seguranca` | Q-09, Q-06 | CT-08 |
| RF-013 | Privacidade sem controle (inovação) | UC-013, UC-019 | `Cliente.concederConsentimento()`, `revogarConsentimento()`, `Consentimento.estaValido()` | SEQ-T, ESP | `consentimento` | Q-06, Q-09 | CT-09 |
| RF-014 | Encaminhamento sem rastreio (inovação) | UC-014 | `Notificacao.enviar()`, `INotificador.enviar()` | SEQ-T, ATV | `notificacao` | Q-06, Q-09 | CT-09 |
| RF-015 | Auditoria inexistente | UC-015 | `Auditoria.registrar()` | SEQ-A, SEQ-G, SEQ-T | `auditoria` | Q-06, Q-05 | CT-10 |
| RF-016 | Sem indicadores confiáveis | UC-016 | Serviço de agregação (ESP UC-016) | ESP UC-016 | `agendamento`, `atendimento` | Q-09 | CT-11 |
| RF-017 | Documentos distribuídos | UC-017 | `Documento` (gerenciado por serviço) | ESP UC-017 | `documento` | Q-06, Q-09 | CT-12 |

## 11.2 Requisitos não funcionais

| RNF | UC / artefato | Classe / decisão | Interação | Persistência | Qualidade | Verificação |
|---|---|---|---|---|---|---|
| RNF-001 | UC-001 | `Usuario.senhaHash` | SEQ-A | `usuario.senha_hash` | Q-06 | CT-01 |
| RNF-002 | UC-001, UC-008, UC-009 | `ServicoAutorizacao.pode()`, `Perfil.possuiPermissao()` | SEQ-A, SEQ-G, SEQ-C | `perfil`, `perfil_permissao` | Q-06 | CT-02 |
| RNF-003 | UC-015 | `Auditoria` append-only | SEQ-A/G/T | `auditoria` | Q-06, Q-05 | CT-10 |
| RNF-004 | UC-008 | `Agendamento`, `Disponibilidade` | SEQ-G, IMP | `agendamento`, `disponibilidade` | Q-02 | CT-05 |
| RNF-005 | IMP | Duas instâncias + backup | IMP | `auditoria` (retenção) | Q-05 | Revisão de implantação |
| RNF-006 | CMP | API REST `/api/v1` | CMP | — | Q-03 | Revisão de contrato |
| RNF-007 | UC-001, UC-008, UC-009, UC-013 | Fluxos alternativos e exceções | SEQ-A/G/T/C | — | Q-04 | CT-01, CT-05, CT-09 |
| RNF-008 | UC-014, UC-017 | `Documento.uri`, `INotificador` | SEQ-T, IMP | `documento`, `notificacao` | Q-06 | CT-12 |
| RNF-009 | UC-015 | `Auditoria.detalhes` mascarado | SEQ-A | `auditoria` | Q-06 | CT-10 |
| RNF-010 | PAC | `Domínio` sem dependência externa | PAC | — | Q-07 | Revisão de pacotes |
| RNF-011 | — | Matriz de rastreabilidade | Este capítulo | Todas as tabelas | Q-07 | 0 órfãos |
| RNF-012 | UC-001…UC-014 | Máquinas de estados | 08-estados, 09-estados | `agendamento`, `usuario` | Q-05 | CT-06 |

## 11.3 Regras de negócio

| RN | Regra resumida | UC | Classe / operação | Tabela / restrição | Teste |
|---|---|---|---|---|---|
| RN-001 | Usuário ativo e não bloqueado autentica | UC-001 | `Usuario.autenticar()` | `usuario.ativo`, `bloqueado` | CT-01 |
| RN-002 | 3 falhas → bloqueio; desbloqueio por admin | UC-001, UC-002 | `Usuario.bloquear()` | `tentativas_login ≤ 3` + CHECK | CT-01 |
| RN-003 | Perfil N:N Permissão | UC-003 | `Perfil.adicionarPermissao()` | `perfil_permissao` PK composta | CT-02 |
| RN-004 | CRP único e obrigatório | UC-004 | `Profissional.registroProfissional` | `uq_prof_registro` | CT-03 |
| RN-005 | Um vínculo ativo por cliente | UC-006, UC-008 | `Vinculo.ativar()/encerrar()` | `uq_cliente_ativo` (coluna gerada) | CT-04 |
| RN-006 | Agendar exige vínculo e horário livre | UC-007, UC-008, UC-018 | `Disponibilidade.conflitaCom()` | `uq_ag_disponibilidade_inicio` | CT-05 |
| RN-007 | Participantes/admin podem confirmar/cancelar | UC-009 | `ServicoAutorizacao.pode()` | FK `vinculo_id` | CT-06 |
| RN-008 | Cancelamento até 2 horas antes | UC-009 | `Agendamento.cancelar()` | `situacao` ENUM + auditoria | CT-06 |
| RN-009 | Atendimento só para sessão confirmada | UC-010 | `Atendimento.finalizar()` | `uq_atend_agendamento` | CT-07 |
| RN-010 | Nenhum dado clínico real | UC-010, UC-012, UC-017 | `resumoConceitual`, `sinais` | `TEXT`/`JSON` conceituais | CT-07, CT-08 |
| RN-011 | Classificação determinística da triagem | UC-012 | `TriagemRisco.classificar()` | `nivel` ENUM + `regra_versao` | CT-08 |
| RN-012 | Envio exige consentimento ativo | UC-013, UC-014, UC-019 | `Consentimento.estaValido()` | `consentimento.ativo`, `versao_termo` | CT-09 |
| RN-013 | Operação sensível gera auditoria | Todos os UC sensíveis | `ServicoAuditoria.registrar()` | `auditoria` (append-only) | CT-10 |
| RN-014 | Nenhuma senha em texto puro | UC-001, UC-015 | `senhaHash` | `senha_hash` + CHECK de log | CT-01, CT-10 |
| RN-015 | Inativação lógica | UC-002, UC-004, UC-005, UC-017 | `inativar()` | `ativo`, `situacao`, `ON DELETE RESTRICT` | CT-10, CT-12 |
| RN-016 | Documento visível só a autorizados | UC-017, UC-011 | `Documento` | `documento.cliente_id` + RBAC | CT-12 |
| RN-017 | Indicador mínimo de 5 registros | UC-016 | Serviço de agregação | Agregação em `atendimento` | CT-11 |
| RN-018 | Versão do termo; revogação prevalece | UC-013, UC-019 | `Consentimento.renovar()` | `versao_termo`, `revogado_em` | CT-09 |

## 11.4 Casos de uso → artefatos (verificação inversa)

| UC | RF | Especificação | Sequência/comunicação | Classes | Tabelas |
|---|---|---|---|---|---|
| UC-001 | RF-001 | §4.2 | SEQ-A | `Usuario`, `Perfil`, `Auditoria` | `usuario`, `perfil`, `auditoria` |
| UC-002 | RF-002 | §4.2 | SEQ-A (bloqueio) | `Usuario`, `Perfil` | `usuario`, `perfil` |
| UC-003 | RF-003 | §4.2 | SEQ-A (permissões) | `Perfil`, `Permissao` | `perfil_permissao` |
| UC-004 | RF-004 | §4.2 | SEQ-G (contexto) | `Psicologo`, `AreaAtuacao` | `psicologo`, `area_atuacao` |
| UC-005 | RF-005 | §4.2 | SEQ-G (vínculo) | `Cliente` | `cliente`, `pessoa` |
| UC-006 | RF-006 | §4.2 | SEQ-G | `Vinculo` | `vinculo` |
| UC-007 | RF-007 | §4.2 | SEQ-G | `Disponibilidade` | `disponibilidade` |
| UC-008 | RF-008 | §4.2 | SEQ-G | `Agendamento`, `Disponibilidade` | `agendamento`, `disponibilidade` |
| UC-009 | RF-009 | §4.2 | SEQ-C, estado | `Agendamento` | `agendamento` |
| UC-010 | RF-010 | §4.2 | SEQ-T (contexto) | `Atendimento`, `RegistroEvolucao` | `atendimento`, `registro_evolucao` |
| UC-011 | RF-011 | §4.2 | SEQ-T (localizar) | `Atendimento` | `atendimento` |
| UC-012 | RF-012 | §4.2 | SEQ-T, COM, ATV | `TriagemRisco`, `PlanoSeguranca` | `triagem_risco`, `plano_seguranca` |
| UC-013 | RF-013 | §4.2 | SEQ-T | `Consentimento`, `Cliente` | `consentimento` |
| UC-014 | RF-014 | §4.2 | SEQ-T, ATV | `Notificacao`, `INotificador` | `notificacao` |
| UC-015 | RF-015 | §4.2 | SEQ-A/G/T | `Auditoria` | `auditoria` |
| UC-016 | RF-016 | §4.2 | ESP UC-016 | Agregação (serviço) | `agendamento`, `atendimento` |
| UC-017 | RF-017 | §4.2 | ESP UC-017 | `Documento` | `documento` |
| UC-018 | RF-007, RF-008 | §4.2 | SEQ-G (`include`) | `Disponibilidade` | `disponibilidade` |
| UC-019 | RF-013 | §4.2 | SEQ-T (`include`) | `Consentimento` | `consentimento` |

## 11.5 Verificação das regras de consistência do enunciado (item 9)

| # | Regra do enunciado | Evidência | Situação |
|---|---|---|---|
| 1 | Todo ator do diagrama de casos de uso está definido no documento | 6 atores em `02-stakeholders-glossario.md` = 6 atores em `02-casos-de-uso.puml` | ✅ |
| 2 | Todo caso de uso possui requisito/objetivo rastreável | 19 UCs na tabela 11.4, cada um com RF | ✅ |
| 3 | Conceitos dos UCs aparecem no modelo de domínio | Usuário, perfil, vínculo, agenda, atendimento, triagem, consentimento, notificação e auditoria presentes em `03-classes-dominio.puml` | ✅ |
| 4 | Classes com responsabilidade clara, sem onipotentes | Tabela de responsabilidades em `05-modelo-de-dominio.md` | ✅ |
| 5 | Mensagens de sequência = operações conhecidas | `06-diagramas-comportamentais.md` §6.9 | ✅ |
| 6 | Estados e transições com eventos, condições e ações | `08-estados-agendamento.puml` e `09-estados-usuario.puml` | ✅ |
| 7 | Entidades persistentes com classe ↔ tabela explícita | Tabela de mapeamento em `08-persistencia.md` §8.3 | ✅ |
| 8 | FKs e cardinalidades respeitam multiplicidades | DER + DDL; ver §8.5 e §8.7 | ✅ |
| 9 | Componentes e pacotes respeitam dependências planejadas | `10-pacotes.puml`, `11-componentes.puml`, ADRs | ✅ |
| 10 | Mudanças geram revisão dos artefatos relacionados | PR-06 em `10-processo-e-capacidade.md` | ✅ |

## 11.6 Contagem de cobertura (análise de órfãos)

| Conjunto | Quantidade | Origens na matriz | Órfãos |
|---|---|---|---|
| RF | 17 | 17 | 0 |
| RNF | 12 | 12 | 0 |
| RN | 18 | 18 | 0 |
| UC | 19 | 19 | 0 |
| Histórias (H) | 6 | H-01…H-06 em §3.4 | 0 |
| Critérios de aceite | 18 | CA-01.1…CA-06.3 em §3.4 | 0 |
| Testes conceituais | 12 | CT-01…CT-12 em §3.5 | 0 |
| Critérios de qualidade | 9 | Q-01…Q-09 em §9.1 | 0 |
| Classes entidade persistentes | 19 | 19 no mapeamento §8.3 | 0 |
| Tabelas | 20 | 20 no DER e no DDL | 0 |
| Diagramas | 16 | 15 UML + 1 DER (ver README) | 0 |
| Processos avaliados | 8 | PR-01…PR-08 | 0 |

> A contagem de diagramas considera: contexto, casos de uso, classes, objetos, 4 sequências, comunicação, atividades, 2 estados, pacotes, componentes, implantação e DER = **16 artefatos gráficos** (15 UML + 1 DER).

## 11.7 Como usar a matriz na defesa (pitch)

Ao explicar a inovação, siga uma linha completa da matriz, por exemplo:

**Problema** (riscos não estruturados) → **RF-012** → **UC-012** → **`TriagemRisco.classificar()`** → **SEQ-T/COM/ATV** → **`triagem_risco` + `plano_seguranca`** → **Q-09 (proteção operacional)** → **CT-08**.

Essa é a evidência de que o pitch descreve o mesmo produto que o dossiê — e não apenas uma sequência de diagramas.


---

# 12. Conclusão, limitações, próximos passos e referências

## 12.1 Conclusão

O dossiê entregue modela o **PsiConecta** como um único produto, descrito por visões complementares e rastreáveis. A questão norteadora da AV3 foi respondida com evidências concretas:

- **Redução de ambiguidade:** os conceitos do problema foram nomeados, definidos no glossário e transformados em 19 classes com responsabilidades e multiplicidades explícitas.
- **Consistência:** 19 casos de uso, 16 artefatos gráficos, 20 tabelas e 12 testes conceituais foram ligados por uma matriz com **zero elementos órfãos**.
- **Segurança:** autenticação com hash, RBAC com negação por padrão, auditoria append-only e consentimento versionado aparecem em requisitos, UCs, classes, estados, tabelas e critérios de qualidade.
- **Inovação:** a triagem de risco com consentimento demonstra que é possível tratar um tema sensível sem expor dados reais e sem transformar a notificação em uma chamada irreversível.
- **Implementabilidade:** o DDL MySQL 8, o dicionário de dados, o mapeamento objeto-relacional e a arquitetura em camadas permitem que outra equipe inicie a codificação sem novas entrevistas de especificação.

A principal contribuição do trabalho não é a quantidade de diagramas, mas o fato de que **cada decisão pode ser explicada e verificada**: de qual requisito ela veio, em qual classe está, com qual mensagem colabora, em qual tabela é gravada e por qual teste é validada.

## 12.2 Limitações explícitas

| Limitação | Impacto | Como foi mitigada no dossiê |
|---|---|---|
| Não há sistema implementado | Nenhum código executável é entregue | O enunciado pede modelagem; o DDL e os contratos deixam a implementação pronta |
| Nenhum dado real de paciente | Não é possível validar com casos reais | Todos os exemplos são fictícios e categóricos (RN-010) |
| Regra de triagem determinística e simplificada | Não substitui instrumento clínico validado | Versão da regra registrada (`regra_versao`); observação conceitual complementar permitida |
| Autoavaliação de processo é educacional | Não é certificação ISO 330xx | Escala simplificada com evidências e melhorias explícitas |
| Não houve validação com psicólogos reais | Pode faltar nuances de fluxo profissional | Melhoria PR-02 prevê validação futura com profissional da área |
| Dois atores são opcionais no enunciado | Atendente e cliente foram modelados para completar o RBAC | Generalização de ator justificada em `02-stakeholders-glossario.md` |
| Vídeo não é gravado por este pacote | A avaliação do pitch depende da gravação pelos alunos | Roteiro completo, slides e divisão de falas entregues em `pitch/` |

## 12.3 Próximos passos para a implementação futura

1. Validar os 18 critérios de aceite com um psicólogo e um administrador da organização (evolui PR-02 para nível 4).
2. Implementar os 12 testes conceituais como testes automatizados, começando por CT-01, CT-05, CT-08 e CT-09.
3. Gerar o contrato OpenAPI a partir dos UCs e publicá-lo para web e mobile (RNF-006).
4. Implementar `INotificador` com o provedor real e testar falha/reagendamento (UC-014).
5. Aplicar a política de retenção de 5 anos da auditoria com exportação antes da purga (RNF-003).
6. Executar teste de carga de agenda com 100 usuários concorrentes para confirmar p95 < 500 ms (RNF-004).
7. Realizar um ensaio de restauração de backup e registrar o resultado (RNF-005).
8. Evoluir PR-05 e PR-06 para o nível 3 de capacidade com convenção de commits e formulário de impacto.

## 12.4 Referências normativas essenciais

1. ISO. **ISO/IEC 9126-1:2001** — *Software engineering — Product quality — Part 1: Quality model* (retirada; referência histórica).
2. ISO. **ISO/IEC 25010:2023** — *Systems and software engineering — Product quality model*.
3. ISO. **ISO/IEC 25019:2023** — *Systems and software engineering — Quality-in-use model*.
4. ISO. **ISO/IEC 15504-2:2003** — *Information technology — Process assessment* (retirada; referência histórica).
5. ISO. **Família ISO/IEC 330xx** — *Process assessment*.
6. ISO. **ISO/IEC/IEEE 12207:2026** — *Software life cycle processes*.
7. ISO. **ISO/IEC/IEEE 29148:2018** — *Requirements engineering*.
8. ISO. **ISO/IEC/IEEE 42010:2022** — *Architecture description*.
9. ISO. **ISO/IEC 19505-2:2012** — *OMG Unified Modeling Language, Superstructure* (UML 2).

## 12.5 Referências complementares de apoio

10. OMG. *Unified Modeling Language® (UML®) Version 2.5.1*, 2017 — notação UML 2.x.
11. PlantUML — *PlantUML Language Reference Guide* (https://plantuml.com) — ferramenta usada para as fontes editáveis.
12. Oracle — *MySQL 8.0 Reference Manual* (InnoDB, CHECK constraints, generated columns, JSON) — base do DDL.
13. W3C — *WCAG 2.2* (https://www.w3.org/TR/WCAG22/) — apoio ao RNF-007.
14. Object Management Group — *Object-Relational Mapping concepts* (apoio ao capítulo 8).

> Todas as normas retiradas aparecem apenas como contexto histórico. Nenhum critério de qualidade ou requisito vigente foi baseado em 9126-1 ou 15504.
