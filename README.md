# AV3 — Dossiê de Modelagem Orientada a Objetos

**Projeto:** PsiConecta — plataforma unificada para psicólogos de diferentes áreas de atuação  
**Unidade curricular:** Modelagem Orientada a Objetos  
**Valor:** AV3 — 10,0 pontos  
**Status:** dossiê completo e rastreável (versão 1.0)  
**Repositório:** https://github.com/GuiluisP/AV3-PsiConecta  
**Turma:** C · **Professor:** CELSO BARRETO · **Entrega:** 01/12/2026

> Este pacote contém a especificação modelada do sistema. **Não há implementação nem dados reais de pacientes.** Os 6 integrantes estão listados no dossiê, mas **5 participaram** da elaboração. O Aluno 2 (Guilherme Santana) não participou e não informou matrícula.

---

## 1. O que está aqui

| Pasta / arquivo | Conteúdo |
|---|---|
| `DOSSIE-COMPLETO.md` | **Versão única consolidada** de todos os 13 capítulos, pronta para leitura/entrega como documento único |
| `dossie/00-capa-e-resumo.md` | Capa, resumo executivo e identificação da equipe |
| `dossie/01-contexto-e-escopo.md` | Contexto, situação-problema, objetivo, fronteiras, premissas e restrições |
| `dossie/02-stakeholders-glossario.md` | Mapa de stakeholders, atores e glossário do domínio |
| `dossie/03-requisitos-e-regras.md` | RF, RNF, RN, histórias de usuário, critérios de aceite e testes conceituais |
| `dossie/04-casos-de-uso.md` | Catálogo e especificações textuais dos casos de uso |
| `dossie/05-modelo-de-dominio.md` | Classes, responsabilidades, princípios OO e decisões de modelagem |
| `dossie/06-diagramas-comportamentais.md` | Sequência, comunicação, atividades e máquinas de estados |
| `dossie/07-arquitetura.md` | Pacotes, componentes, implantação e decisões arquiteturais (ISO/IEC/IEEE 42010:2022) |
| `dossie/08-persistencia.md` | DER, modelo relacional, dicionário de dados, mapeamento objeto-relacional |
| `dossie/09-qualidade-e-normas.md` | Plano ISO/IEC 25010:2023, qualidade em uso e aplicação das normas |
| `dossie/10-processo-e-capacidade.md` | Autoavaliação ISO/IEC 330xx + ciclo de vida ISO/IEC/IEEE 12207:2026 |
| `dossie/11-rastreabilidade.md` | Matriz de rastreabilidade e verificação de consistência |
| `dossie/12-conclusao-e-referencias.md` | Conclusão, limitações, próximos passos e referências |
| `diagramas/plantuml/*.puml` | **Fontes editáveis** de todos os diagramas UML e do DER |
| `diagramas/exportados/*.svg` | Exportações locais (vetoriais), mantidas como prova offline |
| `persistencia/ddl-mysql.sql` | Script DDL MySQL 8 com PK, FK, UNIQUE, CHECK e índices |
| `pitch/roteiro.md` | Roteiro do pitch em 5:00 (mínimo e limite), com falas, tempos e responsáveis |
| `pitch/roteiro-pitch.pdf` | PDF do roteiro com links clicáveis para as **imagens PlantUML** e índice de arquivos |
| `pitch/links-plantuml.txt` | URLs PNG/SVG dos 16 diagramas, geradas diretamente do PlantUML |
| `pitch/fotos-por-slide.md` | Qual foto usar em cada slide, com o arquivo e a URL PlantUML |
| `pitch/imagens-slide/*.png` | PNGs prontos para arrastar para os slides, baixados do PlantUML |
| `pitch/slides.md` | 10 slides Marp com as imagens vindas do PlantUML |
| `pitch/slides-exportados-locais.md` | Versão offline dos slides, com SVGs exportados (sem internet) |
| `pitch/quadro-participacao-whatsapp.txt` | Quadro enxuto para preencher e enviar no grupo |
| `pitch/roteiro-7min35-arquivo.md` | Versão anterior arquivada (7:35) para referência |
| `relatorio-equipe/funcoes-e-atuacao.md` | Função de cada integrante e atuação em todas as etapas |
| `checklist-final.md` | Checklist do item 21 do enunciado com evidências |

## 2. Como abrir e editar os diagramas

A ferramenta utilizada para os diagramas foi **PlantUML**. Portanto, atendemos literalmente o item 15 do enunciado — *“Fontes dos diagramas na ferramenta utilizada e exportações legíveis”* — com:

- **Fonte editável nativa:** `diagramas/plantuml/*.puml` — texto puro, editável em qualquer editor (Bloco de Notas, VS Code, Notepad++);
- **Exportação legível:** `diagramas/exportados/*.svg` — vetorial, abre em qualquer navegador e mantém nitidez ao ampliar;
- **Imagens do pitch:** PNGs gerados pelo PlantUML em `pitch/imagens-slide/`, com as URLs em `pitch/links-plantuml.txt`.

### Passo a passo para editar um diagrama

1. Abra `diagramas/plantuml/` e escolha o `.puml` (ex.: `05-sequencia-triagem.puml`).
2. Abra o arquivo no Bloco de Notas, Notepad++ ou VS Code. Ele é só texto:
   - classes: `class Psicologo { + criarTriagem() }`
   - setas de sequência: `Psicologo -> Servico : registrar sinal`
   - estados: `A --> B : evento`
3. Salve e renderize:
   - **Sem instalar nada:** copie todo o conteúdo, cole em <https://www.plantuml.com/plantuml/> e clique em *Submit*;
   - **VS Code:** instale *PlantUML Language Support* + *PlantUML: Preview* e use *Open Preview* (Alt+D);
   - **CLI (opcional):** `java -jar plantuml.jar -tsvg diagramas/plantuml/*.puml`.
4. Atualize o que depende da imagem:
   - copie a nova URL `.../plantuml/png/...` e troque a antiga em `pitch/slides.md` e `pitch/fotos-por-slide.md`;
   - baixe o PNG para `pitch/imagens-slide/` mantendo o nome do arquivo;
   - regenere `pitch/links-plantuml.txt` e `pitch/roteiro-pitch.pdf` (o OpenCode faz isso automaticamente se você pedir).

> Se a mudança alterar requisitos, classes ou tabelas, revise também `dossie/11-rastreabilidade.md` para manter zero órfãos. Nunca edite o PNG/SVG diretamente: a fonte é sempre o `.puml`.

## 3. Antes de entregar

1. Confira nomes e matrículas em `dossie/00-capa-e-resumo.md`, `relatorio-equipe/funcoes-e-atuacao.md`, `pitch/roteiro.md` e `pitch/slides.md`; falta apenas a matrícula de Guilherme Santana (não participante).
2. Confirme na capa: **Turma C**, professor **CELSO BARRETO** e entrega em **01/12/2026**.
3. Preencha as **assinaturas** na declaração de participação do relatório de equipe.
4. Grave o vídeo de **5:00** com os 5 participantes ativos (mínimo exigido: 2) e salve em `pitch/psiconecta-pitch.mp4`.
5. Publique esta pasta em um repositório (pastas organizadas + README + histórico de versões), conforme o item 15 do enunciado. O branch local é `main`.
6. Confira as exportações legíveis em `diagramas/exportados/`; elas já estão ao lado das fontes `.puml`.
7. Envie o ZIP final (`AV3-PsiConecta-entrega.zip`) para o Drive ou para a plataforma de entrega.

## 4. Convenção de identificadores

| Prefixo | Significado | Exemplo |
|---|---|---|
| `RF-` | Requisito funcional | `RF-012` |
| `RNF-` | Requisito não funcional | `RNF-003` |
| `RN-` | Regra de negócio | `RN-012` |
| `H-` | História de usuário | `H-04` |
| `UC-` | Caso de uso | `UC-012` |
| `CT-` | Teste conceitual | `CT-07` |
| `Q-` | Critério de qualidade | `Q-06` |
| `PR-` | Processo avaliado | `PR-03` |

A matriz em `dossie/11-rastreabilidade.md` liga todos esses identificadores a classes, mensagens, tabelas e evidências.
