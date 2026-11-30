# AV3 — Dossiê de Modelagem Orientada a Objetos

**Projeto:** PsiConecta — plataforma unificada para psicólogos de diferentes áreas de atuação  
**Unidade curricular:** Modelagem Orientada a Objetos  
**Valor:** AV3 — 10,0 pontos  
**Status:** dossiê completo e rastreável (versão 1.0)

> Este pacote contém a especificação modelada do sistema. **Não há implementação nem dados reais de pacientes.** Todos os nomes de integrantes são marcadores `[Aluno 1]` … `[Aluno 6]` e devem ser substituídos antes da entrega.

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

- **Fonte editável nativa:** `diagramas/plantuml/*.puml` — texto puro, editable em qualquer editor (Bloco de Notas, VS Code, Notepad++);
- **Exportação legível:** `diagramas/exportados/*.svg` — vetorial, abre em qualquer navegador e mantém nitidez ao ampliar.

Para editar e renderizar novamente (sem instalar nada):

1. Abra o `.puml` em um editor de texto e altere o que for necessário;
2. Cole o conteúdo em <https://www.plantuml.com/plantuml/> e clique em *Submit*;
3. Baixe o SVG atualizado para `diagramas/exportados/`.

Alternativas:

- **VS Code:** extensões *PlantUML Language Support* + *PlantUML: Preview* (preview ao vivo);
- **CLI (opcional):** `java -jar plantuml.jar -tsvg diagramas/plantuml/*.puml`.

> No pitch, as **fotos dos diagramas vêm do PlantUML**, não dos SVGs exportados: as URLs em `pitch/links-plantuml.txt` e as imagens de `pitch/slides.md` são geradas pelo servidor a partir dos `.puml`. Os SVGs locais ficam apenas como cópia offline. A edição do diagrama continua sendo feita no `.puml`.

## 3. Antes de entregar

1. Substitua `[Aluno 1]` … `[Aluno 6]` pelos nomes reais em `dossie/00-capa-e-resumo.md`, `relatorio-equipe/funcoes-e-atuacao.md`, `pitch/roteiro.md`, `pitch/slides.md` e neste README.
2. Confirme a turma, o professor e a data no resumo.
3. Grave o vídeo com **pelo menos dois alunos falando**, usando `pitch/roteiro.md` e `pitch/slides.md`.
4. Publique esta pasta em um repositório (pastas organizadas + README + histórico de versões), conforme o item 15 do enunciado.
5. Anexe as exportações legíveis dos diagramas ao dossiê ou referencie os `.svg`.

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
