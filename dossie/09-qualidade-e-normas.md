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
