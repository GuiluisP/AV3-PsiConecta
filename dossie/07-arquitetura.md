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
