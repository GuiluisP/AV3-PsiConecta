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
