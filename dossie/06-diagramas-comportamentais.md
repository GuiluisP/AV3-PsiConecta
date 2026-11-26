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
