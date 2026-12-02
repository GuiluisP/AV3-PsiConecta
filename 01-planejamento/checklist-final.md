# Checklist final do grupo (item 21 do enunciado)

Marque cada item após conferir a evidência. Todos os itens abaixo estão atendidos no pacote.

| ☐ | Item verificado | Evidência no pacote |
|---|---|---|
| ☑ | Todos os requisitos possuem identificador e critério de aceite | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §3 — 17 RF, 12 RNF, 18 RN, 18 critérios de aceite (CA) |
| ☑ | Os atores e casos de uso estão definidos e especificados | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §2 (6 atores) e §4 (19 UCs) |
| ☑ | O diagrama de classes apresenta atributos, operações, visibilidades e multiplicidades | `03-uml/classes/03-classes-dominio.puml` + `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §5.3 |
| ☑ | Os diagramas de sequência correspondem aos casos de uso | 4 sequências em `03-uml/sequencias/05-*.puml`; ligação em `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §4.3 |
| ☑ | O diagrama de estados representa um ciclo de vida relevante | `08-estados-agendamento.puml` e `09-estados-usuario.puml` |
| ☑ | Pacotes, componentes e implantação possuem dependências coerentes | `10-pacotes.puml`, `11-componentes.puml`, `12-implantacao.puml`, ADRs em `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §7 |
| ☑ | A persistência corresponde às classes e associações | `13-der.puml`, `04-persistencia/ddl/ddl-mysql.sql`, mapeamento em `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §8.3 |
| ☑ | A matriz de rastreabilidade não possui elementos órfãos | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §11.6 — 0 órfãos em 12 conjuntos |
| ☑ | As normas retiradas foram tratadas historicamente e as atuais foram aplicadas | `07-dossie/DOSSIE-PsiConecta-AV3.pdf` §9.3 |
| ☑ | Os arquivos editáveis estão organizados no repositório | `03-uml/*/*.puml`, `04-persistencia/ddl/ddl-mysql.sql`, `README.md` |
| ☑ | O pitch possui pelo menos dois alunos falando | `08-pitch/roteiro.md` — os 5 participantes ativos falam (mínimo exigido: 2); o Aluno 2 não participa |
| ☑ | Dossiê, diagramas e vídeo apresentam a mesma solução | Roteiro e slides derivados diretamente do capítulo 11 e da inovação UC-012/014 |

## Verificação adicional das condições (item 19)

| Condição | Situação |
|---|---|
| Diagramas relacionados entre si | Sim — matriz e regras de consistência em `07-dossie/DOSSIE-PsiConecta-AV3.pdf` |
| Multiplicidades, responsabilidades e fluxos essenciais presentes | Sim — classes, DER e UCs |
| Imagens legíveis e arquivos editáveis | Dossiê em PDF com os 16 diagramas embutidos em vetor (8 deles em página paisagem) + exportações SVG + fontes `.puml` |
| Diagramas gerados com revisão e justificativa | Cada capítulo traz objetivo, leitura e decisões; ADRs registrados |
| Normas retiradas não usadas como atuais | Sim — tratamento histórico explícito |
| Dados reais de pacientes proibidos | Sim — nenhum dado real; RN-010 |
| Documentação e vídeo presentes | Dossiê completo; roteiro + slides prontos para gravação |
| Relatório com a função de cada integrante | `09-relatorio-equipe/relatorio-equipe-AV3.pdf` (2 páginas) e `relatorio-equipe-AV3-editavel.docx` — 6 integrantes listados, 5 participantes ativos e registro de ausência do Aluno 2 |
| Entrega no prazo | Turma C — entrega em 01/12/2026 |
| Grupo com no máximo 6 alunos | Sim — 6 integrantes (o enunciado penaliza **mais de 6**) |

## Antes de fechar o pacote

- [x] Dossiê consolidado em PDF: `07-dossie/DOSSIE-PsiConecta-AV3.pdf` (75 páginas, sumário com 86 entradas, 16 diagramas vetoriais).
- [x] Nomes reais preenchidos (capa, relatório, roteiro, slides e README); falta a matrícula de Guilherme Santana (não participante).
- [x] Turma e data preenchidas na capa (Turma C, entrega em 01/12/2026; professor CELSO BARRETO).
- [ ] Preencher as assinaturas da declaração do relatório de equipe (5 participantes) no `09-relatorio-equipe/relatorio-equipe-AV3.pdf` ou à mão no `.docx` impresso.
- [ ] Gravar o vídeo de **5:00** com os 5 participantes ativos (mínimo exigido: 2) e salvar em `08-pitch/psiconecta-pitch.mp4`.
- [ ] (Opcional) Exportar os slides para PDF/PPTX para apoiar a gravação.
- [x] Publicar o repositório com commits por etapa e README (branch `main`, publicado em https://github.com/GuiluisP/AV3-PsiConecta).
- [x] Manter os `.svg` exportados ao lado das fontes — já estão em `03-uml/`.
- [ ] Enviar o ZIP final (`AV3-PsiConecta-entrega.zip`) para o Drive/plataforma.
