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
