# Auditoria de cobertura — enunciado AV3 × pacote entregue

**Pergunta respondida:** “tudo o que o trabalho pede está aqui?”

**Resumo:** todo o conteúdo **documentável e modelável** está presente no dossiê em PDF (`07-dossie/DOSSIE-PsiConecta-AV3.pdf`, 75 páginas, 16 diagramas vetoriais e sumário navegável). A capa está completa (Turma C, professor CELSO BARRETO, entrega em 01/12/2026) e o repositório já está publicado. Restam **3 pendências de execução**: gravação do vídeo, confirmação da ferramenta exigida pelo professor e envio final do ZIP/Drive. A matrícula do Aluno 2 não bloqueia nada, pois ele não participou.

Legenda: ✅ atendido · ⚠️ parcial/depende de você

## 1. Seções 1 a 4 — contexto, problema, proposta e objetivos

| Item do enunciado | Onde está | Status |
|---|---|---|
| 1. Contexto da atividade | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §1.1 | ✅ |
| 2. Situação-problema e questão do problema | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §1.2 | ✅ |
| 3. Proposta (dossiê, não sistema programado) | Capa + §1.3 + `README.md` | ✅ |
| 4. Objetivos de aprendizagem | Quadro abaixo | ✅ |

### Cobertura dos objetivos de aprendizagem (item 4)

| Objetivo do enunciado | Evidência no pacote |
|---|---|
| Abstração, encapsulamento, herança, polimorfismo, composição e associações | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §5.5 e diagrama de classes |
| Identificar classes, atributos, métodos e responsabilidades | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §5.2 |
| Construir diagramas UML estruturais e comportamentais | 15 diagramas UML em `03-uml/` |
| Relacionar casos de uso a classes, interações, estados e persistência | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §11.1 e §11.4 |
| Aplicar SOLID e padrões de projeto justificados | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §5.5 e §5.6 |
| Especificar requisitos funcionais, não funcionais e critérios de aceite | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` |
| Utilizar normas de qualidade, processos e ciclo de vida | `07-dossie/DOSSIE-PsiConecta-AV3.pdf`, `07-dossie/DOSSIE-PsiConecta-AV3.pdf` |
| Comunicar decisões de modelagem de modo técnico, visual e argumentativo | Capítulos com justificativas + `08-pitch/` |

## 2. Seções 5 e 6 — escopo mínimo e atores

| Item do enunciado | Onde está | Status |
|---|---|---|
| Módulos: identidade, administração, psicólogos, clientes, agenda, atendimento, inovação | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §1.4 | ✅ |
| Atores: administrador, psicólogo, atendente, cliente, serviço externo | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §2.2 | ✅ |
| Responsabilidades de cada ator (inclui “não visualiza senha”) | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §2.2 | ✅ |

## 3. Seção 7 — artefatos obrigatórios de requisitos

| Item do enunciado | Onde está | Status |
|---|---|---|
| Documento de visão, contexto, problema, objetivos, fronteiras e premissas | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` | ✅ |
| Glossário do domínio | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §2.3 | ✅ |
| Mapa de stakeholders e atores | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §2.1–2.2 | ✅ |
| RF-001…RF-017 | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §3.1 | ✅ |
| RNF-001…RNF-012 | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §3.2 | ✅ |
| RN-001…RN-018 | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §3.3 | ✅ |
| Histórias de usuário | H-01…H-06 em §3.4 | ✅ |
| Critérios de aceite verificáveis | CA-01.1…CA-06.3 em §3.4 | ✅ |
| Matriz de rastreabilidade | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` | ✅ |

## 4. Seção 8 — diagramas e modelos obrigatórios

| Artefato exigido | Arquivo | Status |
|---|---|---|
| Diagrama de contexto | `01-contexto.puml` | ✅ |
| Diagrama de casos de uso (include/extend/generalização) | `02-casos-de-uso.puml` | ✅ |
| Especificações textuais dos casos de uso | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` (19 UCs) | ✅ |
| Classes de domínio com visibilidade, tipos, multiplicidades, composição, agregação, herança | `03-classes-dominio.puml` | ✅ |
| Diagrama de objetos | `04-objetos.puml` | ✅ |
| Sequência em pelo menos 3 casos críticos | 4 diagramas `05-sequencia-*.puml` | ✅ |
| Diagrama de comunicação | `06-comunicacao.puml` | ✅ |
| Diagrama de atividades com decisões, paralelismo e responsabilidades | `07-atividades.puml` | ✅ |
| Máquina de estados (entidade relevante) | `08-estados-agendamento.puml` + `09-estados-usuario.puml` | ✅ |
| Diagrama de pacotes | `10-pacotes.puml` | ✅ |
| Diagrama de componentes | `11-componentes.puml` | ✅ |
| Diagrama de implantação | `12-implantacao.puml` | ✅ |
| Modelo de persistência / DER | `13-der.puml` | ✅ |
| Dicionário de dados | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §8.2 | ✅ |
| Matriz de rastreabilidade | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` | ✅ |

**Validação:** os 16 arquivos `.puml` foram renderizados no servidor PlantUML — 16 OK, 0 erros de sintaxe.

## 5. Seção 9 — regras de consistência

| Regra do enunciado | Onde está | Status |
|---|---|---|
| Ator definido no documento | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §11.5, regra 1 | ✅ |
| Caso de uso com requisito rastreável | §11.5, regra 2 e §11.4 | ✅ |
| Conceitos dos UCs no domínio | §11.5, regra 3 | ✅ |
| Classes com responsabilidade clara | §11.5, regra 4 | ✅ |
| Mensagens = operações conhecidas | §6.9 + §11.5, regra 5 | ✅ |
| Estados com eventos, condições e ações | §11.5, regra 6 | ✅ |
| Classe ↔ tabela explícita | §8.3 + §11.5, regra 7 | ✅ |
| FKs/cardinalidades respeitam multiplicidades | §8.5, §8.7 + §11.5, regra 8 | ✅ |
| Componentes/pacotes com dependências planadas | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` + §11.5, regra 9 | ✅ |
| Mudanças geram revisão | PR-06 em `07-dossie/DOSSIE-PsiConecta-AV3.pdf` | ✅ |

## 6. Seção 10 — persistência e mapeamento

| Item do enunciado | Onde está | Status |
|---|---|---|
| DER lógico com entidades, relacionamentos e cardinalidades | `13-der.puml` | ✅ |
| Modelo relacional com tabelas, PK, FK, UNIQUE, NOT NULL e domínio | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §8.1 + `ddl-mysql.sql` | ✅ |
| Dicionário de dados | §8.2 (20 tabelas) | ✅ |
| Mapeamento classe ↔ tabela e atributo ↔ coluna | §8.3 | ✅ |
| Estratégia para herança | §8.4 (TPT) | ✅ |
| Tratamento de N:N | §8.5 | ✅ |
| Integridade referencial e exclusão/inativação | §8.6 | ✅ |
| Normalização justificada | §8.6 (3FN + desnormalização controlada) | ✅ |
| Script DDL MySQL (bônus) | `04-persistencia/ddl/ddl-mysql.sql` | ✅ |

## 7. Seções 11 e 12 — princípios OO e normas

| Item | Onde está | Status |
|---|---|---|
| Abstração, encapsulamento, coesão, baixo acoplamento, herança, polimorfismo, composição, SOLID | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §5.5 | ✅ |
| ISO/IEC 9126-1:2001 como referência retirada | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §9.3 | ✅ |
| ISO/IEC 25010:2023 aplicada | §9.1 (Q-01…Q-09) | ✅ |
| ISO/IEC 25019:2023 aplicada | §9.2 | ✅ |
| ISO/IEC 15504 como referência retirada | §9.3 + capítulo 10 | ✅ |
| Família ISO/IEC 330xx aplicada | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` | ✅ |
| ISO/IEC/IEEE 12207:2026 aplicada | §10.2 | ✅ |
| ISO/IEC/IEEE 29148:2018 aplicada | capítulos 3 e 11 | ✅ |
| ISO/IEC/IEEE 42010:2022 aplicada | capítulo 7 | ✅ |
| ISO/IEC 19505-2:2012 / UML 2 aplicada | diagramas | ✅ |

## 8. Seção 13 — plano de qualidade

| Item | Onde está | Status |
|---|---|---|
| Pelo menos 5 características convertidas em critérios | 9 características, Q-01…Q-09, com meta e evidência | ✅ |

## 9. Seção 14 — processo e capacidade

| Item do enunciado | Onde está | Status |
|---|---|---|
| Planejamento e distribuição de responsabilidades | PR-01 | ✅ |
| Levantamento e análise de requisitos | PR-02 | ✅ |
| Produção e revisão dos modelos | PR-03, PR-04 | ✅ |
| Controle de versão dos artefatos | PR-05 + commit Git local | ✅ |
| Verificação de consistência | PR-04 + §11.5 | ✅ |
| Gestão de mudanças | PR-06 + ADRs | ✅ |
| Validação com critérios de aceite | PR-07 + CT-01…CT-12 | ✅ |
| Lições aprendidas e melhorias | PR-08 + §10.4 | ✅ |
| Quadro Processo → Objetivo → Atividades → Produto → Evidência → Situação → Melhoria | §10.1 | ✅ |

## 10. Seção 15 — entregáveis obrigatórios

| Entrega exigida | Onde está | Status |
|---|---|---|
| Dossiê de modelagem (documento único) | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` — 75 páginas, 16 diagramas | ✅ |
| Arquivos editáveis e exportações legíveis | `.puml` (fonte nativa na ferramenta utilizada, PlantUML), `.sql` e `.svg` (exportações legíveis); instruções no README §2 | ✅ |
| Persistência (DER, relacional, dicionário, mapeamento) | capítulo 8 + DDL | ✅ |
| Qualidade e normas | capítulos 9 e 10 | ✅ |
| Repositório com histórico, pastas e README | Publicado em https://github.com/GuiluisP/AV3-PsiConecta (branch `main`, 20 commits) | ✅ |
| Vídeo-pitch | `08-pitch/roteiro.md` e `08-pitch/slides.md` | ⚠️ |

**Ajustes necessários nestes itens:**

- **Arquivos editáveis — conferido:** o enunciado pede “fontes na ferramenta utilizada e exportações legíveis”, não um software específico. As fontes `.puml` são nativas do PlantUML e podem ser abertas em qualquer editor de texto e renderizadas no site gratuito do PlantUML; os `.svg` são as exportações. **Só seria necessário converter** se o professor exigir expressamente outra ferramenta (draw.io/StarUML/Enterprise Architect/Visio).
- **Repositório:** publicado em https://github.com/GuiluisP/AV3-PsiConecta (branch `main`), com histórico, pastas e README.
- **Vídeo:** o roteiro e os slides estão prontos com falas dos cinco participantes ativos, mas o arquivo de vídeo precisa ser gravado.

## 11. Seção 16 — estrutura mínima do dossiê

| Item | Onde está | Status |
|---|---|---|
| Capa, resumo e integrantes | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` (páginas 1 a 5) | ✅ |
| Contexto, problema, escopo, premissas, restrições | capítulo 1 | ✅ |
| Stakeholders, atores, glossário, requisitos, regras | capítulos 2 e 3 | ✅ |
| Casos de uso e especificações | capítulo 4 | ✅ |
| Modelo de domínio e estruturais | capítulo 5 | ✅ |
| Diagramas comportamentais e justificativas | capítulo 6 | ✅ |
| Arquitetura, pacotes, componentes, implantação | capítulo 7 | ✅ |
| Persistência, DER, dicionário, mapeamento | capítulo 8 | ✅ |
| Plano de qualidade e normas | capítulo 9 | ✅ |
| Matriz e verificação de consistência | capítulo 11 | ✅ |
| Autoavaliação do processo e melhorias | capítulo 10 | ✅ |
| Conclusão, limitações, referências e anexos | capítulo 12 + pastas de anexos | ✅ |

## 12. Seção 17 — vídeo em formato de pitch

| Parte esperada | Onde está no roteiro/slides | Status do texto |
|---|---|---|
| Abertura (nome, integrantes, problema) | 0:00–0:25 / slide 1 | ✅ |
| Contexto (usuários e necessidade) | 0:25–0:55 / slide 2 | ✅ |
| Solução e inovação | 0:55–1:30 / slide 3 | ✅ |
| Modelagem (UC, classes, sequência, estados, arquitetura, persistência) | 1:30–2:50 / slides 4–7 | ✅ |
| Qualidade (normas, rastreabilidade, critérios) | 2:50–3:30 / slide 8 | ✅ |
| Decisões e justificativas | 3:30–4:05 / slide 9 | ✅ |
| Encerramento (valor, limitações, próximos passos) | 4:05–5:00 / slide 10 | ✅ |
| Pelo menos dois alunos falando | Roteiro com falas dos 5 participantes ativos (mínimo exigido: 2); o Aluno 2 não participa | ✅ no roteiro; ⚠️ falta gravar |

## 13. Seções 18 a 24 — avaliação, condições, organização, checklist e referências

| Item | Onde está | Status |
|---|---|---|
| 18. Evidências para todos os critérios de avaliação (5 + 5 pontos) | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §11 e §9.4, `01-planejamento/checklist-final.md` | ✅ |
| 19. Relatório com função de cada integrante e atuação | `09-relatorio-equipe/relatorio-equipe-AV3.pdf` (2 páginas, campos de assinatura preenchíveis) e fonte em `09-relatorio-equipe/funcoes-e-atuacao.md` | ✅ |
| 19. Alunos não listados → nota zero | Tabela de declaração no relatório — 6 listados, 5 participantes e ausência do Aluno 2 registrada | ✅ |
| 19. Entrega no prazo | Turma C — entrega em 01/12/2026 | ✅ |
| 19. Grupo com mais de 6 alunos | 6 integrantes listados — exatamente no limite permitido | ✅ |
| 20. Organização sugerida (6 etapas) | Relatório §2 | ✅ |
| 21. Checklist final (12 itens) | `01-planejamento/checklist-final.md` | ✅ |
| 22. Questão norteadora | Capa e `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §1.2 | ✅ |
| 23. Resultado esperado | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §12.1 | ✅ |
| 24. Referências normativas essenciais | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §12.4 e §9.3 | ✅ |

## 14. Lista final de pendências (dependem de você)

| # | Pendência | Arquivos afetados | Como resolver |
|---|---|---|---|
| 1 | Gravar o vídeo de 5:00 com os 5 participantes ativos (mínimo exigido: 2) | `08-pitch/roteiro.md`, `08-pitch/slides.md` | Gravar seguindo o roteiro e salvar o MP4 em `08-pitch/psiconecta-pitch.mp4` |
| 2 | Informar a matrícula de Guilherme Santana (não participante) | capa, relatório, roteiro | Preencher o campo restante (não bloqueia a entrega) |
| 3 | Confirmar se o professor exige outra ferramenta além do PlantUML | `03-uml/` | Se ele pedir draw.io/StarUML/Visio, converter os `.puml` para o formato pedido; caso contrário, nada a fazer |
| 4 | Enviar o ZIP/PDF final para o Drive ou plataforma | `AV3-PsiConecta-entrega.zip`, `08-pitch/roteiro-pitch.pdf` | Upload manual (o Drive não está sincronizado nesta máquina) |

**Conclusão da auditoria:** nada do que é competência da modelagem e da documentação ficou de fora. As pendências são exclusivamente de execução humana/publicação.
