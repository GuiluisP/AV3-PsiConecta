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
