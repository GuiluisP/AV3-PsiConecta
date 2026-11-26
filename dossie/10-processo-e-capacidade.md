# 10. Processo e capacidade — autoavaliação simplificada

Esta autoavaliação usa a **família ISO/IEC 330xx** (sucessora da ISO/IEC 15504, retirada) para descrever a capacidade do **processo de modelagem**, com base em evidências produzidas pelo próprio grupo, e a **ISO/IEC/IEEE 12207:2026** para estruturar o ciclo de vida.

**Escala simplificada de capacidade (330xx):** 1 = realizado; 2 = gerenciado; 3 = estabelecido; 4 = quantitativamente gerenciado; 5 = otimizando. A avaliação é simplificada e educacional: não substitui uma avaliação formal de processos.

## 10.1 Quadro Processo → Objetivo → Atividades → Produto → Evidência → Situação → Melhoria

| ID | Processo | Objetivo | Atividades realizadas | Produto de trabalho | Evidência | Situação (330xx) | Melhoria proposta |
|---|---|---|---|---|---|---|---|
| **PR-01** | Planejamento e distribuição de responsabilidades | Definir escopo, papéis e cronograma da modelagem | Reunião inicial; leitura do enunciado; divisão em 5 funções; marcos por etapa | Plano de trabalho e `relatorio-equipe/funcoes-e-atuacao.md` | Matriz de funções com atuação por etapa | **3 — estabelecido** | Registrar decisões em ADR com data e responsável |
| **PR-02** | Levantamento e análise de requisitos | Converter o problema em requisitos verificáveis | Análise da situação-problema; identificação de atores; escrita de RF/RNF/RN; histórias e aceite | `01-contexto-e-escopo.md`, `02-stakeholders-glossario.md`, `03-requisitos-e-regras.md` | 17 RF, 12 RNF, 18 RN, 18 critérios de aceite, 12 testes | **3 — estabelecido** | Validar requisitos com um psicólogo real na próxima iteração |
| **PR-03** | Produção dos modelos | Representar estrutura, comportamento e arquitetura | Construção de 16 diagramas em PlantUML; escrita das especificações | `diagramas/plantuml/*.puml`, capítulos 4–8 | Fontes editáveis + exportações SVG + especificações textuais | **3 — estabelecido** | Padronizar estilos (skinparam) em arquivo compartilhado |
| **PR-04** | Verificação de consistência | Garantir que os artefatos descrevam o mesmo sistema | Revisão cruzada ator→UC→classe→mensagem→tabela; checklist do item 21 | `11-rastreabilidade.md`, `checklist-final.md` | Matriz com 0 órfãos; regras de consistência 9.1–9.9 do enunciado | **3 — estabelecido** | Automatizar checagem de IDs com script no repositório |
| **PR-05** | Controle de versão | Rastrear evolução dos artefatos | Organização em pastas; README; versionamento explícito do dossiê (v1.0) | Repositório com pastas e README | `README.md`, histórico de commits (a anexar na entrega) | **2 — gerenciado** | Definir convenção de mensagens de commit e tag de entrega |
| **PR-06** | Gestão de mudanças | Avaliar impacto de alterações antes de aplicá-las | Regra de revisão dos artefatos relacionados; ADRs registrados | Decisões em `05-modelo-de-dominio.md` e `07-arquitetura.md` | 7 ADRs com alternativa e consequência | **2 — gerenciado** | Criar formulário de impacto (artefatos afetados + aprovador) |
| **PR-07** | Validação com critérios de aceite | Confirmar que o modelo atende ao problema | Execução conceitual dos 12 testes e dos 18 critérios de aceite | `03-requisitos-e-regras.md` (testes e critérios) | CT-01…CT-12 com resultado esperado | **3 — estabelecido** | Registrar datas de execução e evidências de cada teste |
| **PR-08** | Lições aprendidas e melhorias | Capitalizar aprendizados para próximos projetos | Retrospectiva final; melhorias listadas nesta tabela | Este capítulo | 8 melhorias propostas, uma por processo | **2 — gerenciado** | Transformar melhorias em ações com responsável e prazo |

## 10.2 Cobertura do ciclo de vida (ISO/IEC/IEEE 12207:2026)

| Fase do ciclo de vida | Atividades executadas nesta AV3 | Produtos | O que fica para a implementação futura |
|---|---|---|---|
| **Concepção** | Entender problema, delimitar fronteiras, identificar stakeholders, formular questão norteadora | Visão, contexto, premissas, restrições | Contratação e aprovação do dossiê |
| **Desenvolvimento** | Requisitos, UML, persistência, arquitetura, qualidade, verificação | Dossiê completo, DDL, diagramas, matriz | Codificação, testes automatizados, integração contínua |
| **Operação** | Modelar autenticação, RBAC, notificação e implantação (conceitualmente) | UC-001, UC-014, diagrama de implantação | Deploy real, monitoramento, plantão |
| **Manutenção** | Prever inativação lógica, rastreabilidade e gestão de mudanças | RN-015, ADRs, PR-06 | Correções e evolução controlada por versão |
| **Retirada** | Prever retenção de auditoria e preservação de histórico | RNF-003, RN-015 | Arquivamento e descarte seguro após 5 anos |

## 10.3 Síntese da capacidade

| Nível 330xx | Processos neste nível | Interpretação |
|---|---|---|
| 3 — estabelecido | PR-01, PR-02, PR-03, PR-04, PR-07 | Processo padronizado, com produtos de trabalho definidos e evidências |
| 2 — gerenciado | PR-05, PR-06, PR-08 | Processo executado e acompanhado, mas sem padronização organizacional completa |
| 4 e 5 | Nenhum | Não há dados quantitivos nem otimização contínua formal nesta avaliação educacional |

**Situação geral:** capacidade média aproximada **2,6** — suficiente para um projeto acadêmico de modelagem, com espaço claro para evoluir para o nível 3 em controle de versão e gestão de mudanças.

## 10.4 Lições aprendidas

1. **Rastreabilidade desde o início economiza trabalho.** Definir `RF/UC/classe/tabela/CT` cedo evitou retrabalho quando a triagem foi acrescentada.
2. **Regras de negócio devem ser numeradas e testáveis.** RN-012 (consentimento) mudou a modelagem de notificação de “envio simples” para “entidade com estado e falha”.
3. **Diagramas sozinhos não demonstram domínio.** Cada um recebeu objetivo, leitura e relação com o sistema.
4. **Herança exige cuidado.** A cadeia `Pessoa → Profissional → Psicologo` foi mantida porque há “é um” real; agregações foram usadas quando o ciclo de vida é independente.
5. **Segurança é requisito de modelagem, não de implementação.** Hash, RBAC, auditoria e consentimento aparecem em classes, UCs, estados, tabelas e testes.
6. **Normas retiradas devem ser tratadas com clareza.** 9126-1 e 15504 aparecem apenas como contexto histórico.
7. **Fontes editáveis são parte da entrega.** `.puml` e `.sql` permitem que outra equipe revise e evolua o modelo.
8. **Consistência é verificável.** A matriz final com zero órfãos foi a evidência mais forte de qualidade.
