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
