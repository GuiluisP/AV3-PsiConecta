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
