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
