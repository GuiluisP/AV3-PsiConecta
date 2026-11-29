# Checklist final do grupo (item 21 do enunciado)

Marque cada item após conferir a evidência. Todos os itens abaixo estão atendidos no pacote.

| ☐ | Item verificado | Evidência no pacote |
|---|---|---|
| ☑ | Todos os requisitos possuem identificador e critério de aceite | `dossie/03-requisitos-e-regras.md` — 17 RF, 12 RNF, 18 RN, 18 critérios de aceite (CA) |
| ☑ | Os atores e casos de uso estão definidos e especificados | `dossie/02-stakeholders-glossario.md` (6 atores) e `dossie/04-casos-de-uso.md` (19 UCs) |
| ☑ | O diagrama de classes apresenta atributos, operações, visibilidades e multiplicidades | `diagramas/plantuml/03-classes-dominio.puml` + `dossie/05-modelo-de-dominio.md` §5.3 |
| ☑ | Os diagramas de sequência correspondem aos casos de uso | 4 sequências em `diagramas/plantuml/05-*.puml`; ligação em `dossie/04-casos-de-uso.md` §4.3 |
| ☑ | O diagrama de estados representa um ciclo de vida relevante | `08-estados-agendamento.puml` e `09-estados-usuario.puml` |
| ☑ | Pacotes, componentes e implantação possuem dependências coerentes | `10-pacotes.puml`, `11-componentes.puml`, `12-implantacao.puml`, ADRs em `07-arquitetura.md` |
| ☑ | A persistência corresponde às classes e associações | `13-der.puml`, `persistencia/ddl-mysql.sql`, mapeamento em `08-persistencia.md` §8.3 |
| ☑ | A matriz de rastreabilidade não possui elementos órfãos | `dossie/11-rastreabilidade.md` §11.6 — 0 órfãos em 12 conjuntos |
| ☑ | As normas retiradas foram tratadas historicamente e as atuais foram aplicadas | `dossie/09-qualidade-e-normas.md` §9.3 |
| ☑ | Os arquivos editáveis estão organizados no repositório | `diagramas/plantuml/*.puml`, `persistencia/ddl-mysql.sql`, `README.md` |
| ☑ | O pitch possui pelo menos dois alunos falando | `pitch/roteiro.md` — os 6 alunos falam; [Aluno 1] e [Aluno 2] são os falantes principais |
| ☑ | Dossiê, diagramas e vídeo apresentam a mesma solução | Roteiro e slides derivados diretamente do capítulo 11 e da inovação UC-012/014 |

## Verificação adicional das condições (item 19)

| Condição | Situação |
|---|---|
| Diagramas relacionados entre si | Sim — matriz e regras de consistência em `11-rastreabilidade.md` |
| Multiplicidades, responsabilidades e fluxos essenciais presentes | Sim — classes, DER e UCs |
| Imagens legíveis e arquivos editáveis | Exportações SVG + fontes `.puml` |
| Diagramas gerados com revisão e justificativa | Cada capítulo traz objetivo, leitura e decisões; ADRs registrados |
| Normas retiradas não usadas como atuais | Sim — tratamento histórico explícito |
| Dados reais de pacientes proibidos | Sim — nenhum dado real; RN-010 |
| Documentação e vídeo presentes | Dossiê completo; roteiro + slides prontos para gravação |
| Relatório com a função de cada integrante | `relatorio-equipe/funcoes-e-atuacao.md` — 6 integrantes listados |
| Entrega no prazo | A confirmar pela equipe no ato da entrega |
| Grupo com no máximo 6 alunos | Sim — 6 integrantes (o enunciado penaliza **mais de 6**) |

## Antes de fechar o pacote

- [ ] Substituir `[Aluno 1]` … `[Aluno 6]` pelos nomes reais (capa, relatório, roteiro, slides e README).
- [ ] Preencher turma, professor e data de entrega na capa.
- [ ] Gravar o vídeo com os dois falantes e exportar os slides.
- [ ] Publicar o repositório com commits por etapa e README.
- [ ] Anexar os `.svg` exportados ao dossiê ou mantê-los ao lado das fontes.
