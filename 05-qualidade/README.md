# Qualidade e normas

Plano de qualidade e aplicação das normas. O conteúdo vive no dossiê; aqui está o mapa.

## O que está no dossiê

| Assunto | Seção | Página |
|---|---|---:|
| Plano ISO/IEC 25010:2023 com critérios mensuráveis | §9.1 | 62 |
| ISO/IEC 25019:2023 — qualidade em uso | §9.2 | 63 |
| Aplicação das referências normativas | §9.3 | 63 |
| Matriz de verificação de qualidade | §9.4 | 64 |
| Processo → objetivo → atividades → produto → evidência | §10.1 | 65 |
| Cobertura do ciclo de vida (ISO/IEC/IEEE 12207:2026) | §10.2 | 66 |
| Síntese da capacidade (ISO/IEC 330xx) | §10.3 | 66 |
| Lições aprendidas | §10.4 | 66 |

Documento: [`../07-dossie/DOSSIE-PsiConecta-AV3.pdf`](../07-dossie/DOSSIE-PsiConecta-AV3.pdf).

## Critérios de qualidade (Q-)

As nove características da ISO/IEC 25010:2023 convertidas em critério, meta e evidência:

| ID | Característica | Critério / meta | Verificação |
|---|---|---|---|
| `Q-01` | Adequação funcional | 100% dos 17 RF rastreados a UC, classe, tabela e teste; 0 órfãos | revisão cruzada, `CT-01`…`CT-12` |
| `Q-02` | Eficiência de desempenho | p95 < 500 ms com 100 usuários; índices `idx_ag_psi_inicio` e `idx_disp_psi_dia` no DDL | `CT-05` + carga conceitual |
| `Q-03` | Compatibilidade | `/api/v1` documentado em OpenAPI; web e mobile no mesmo contrato | revisão de contrato |
| `Q-04` | Capacidade de interação | 100% dos fluxos alternativos especificados; WCAG 2.2 AA | `CT-01`, `CT-05`, `CT-09` |
| `Q-05` | Confiabilidade | 100% dos estados com evento/guarda/ação; restauração de backup | `CT-06`, `CT-09`, `CT-12` |
| `Q-06` | Segurança | 0 senhas em claro; operações sensíveis auditadas; RBAC com negação por padrão | `CT-01`, `CT-09`, `CT-10` |
| `Q-07` | Manutenibilidade | 0 dependências circulares; mensagens de sequência ↔ operações conhecidas | revisão de arquitetura + §11 |
| `Q-08` | Flexibilidade | nova área = novo registro em `area_atuacao`; novo canal = nova classe `INotificador` | `CT-03` |
| `Q-09` | Proteção operacional (Safety) | triagem classificada, encaminhamento com consentimento, agregação mínima de 5 | `CT-08`, `CT-09`, `CT-11` |

## Normas usadas

- **ISO/IEC 25010:2023** — modelo de qualidade de produto.
- **ISO/IEC 25019:2023** — qualidade em uso.
- **ISO/IEC/IEEE 42010:2022** — descrição arquitetural (viewpoints e views).
- **ISO/IEC/IEEE 12207:2026** — processos de ciclo de vida.
- **ISO/IEC 330xx** — avaliação de capacidade de processo.
- **UML 2.x (ISO/IEC 19505-2:2012)** — notação dos diagramas.

## Como isso se liga ao resto

- Cada `Q-` tem pelo menos um `RNF-` correspondente (dossiê §3.2) e uma linha na matriz de rastreabilidade (§11).
- O processo `PR-01`…`PR-08` (§10.1) cita produto e evidência; a evidência é um arquivo deste repositório.
