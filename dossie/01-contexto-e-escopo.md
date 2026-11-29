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
