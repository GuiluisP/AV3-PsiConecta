# UML

15 diagramas UML, agrupados por tipo. Cada pasta tem o **fonte** (`.puml`, editável) e a **exportação** (`.svg`, vetorial e legível).
O 16º diagrama do dossiê é o DER, que fica em [`../04-persistencia/der/`](../04-persistencia/der/).

## Convenção de entrega

| Formato | Arquivo | Papel | Quem abre |
|---|---|---|---|
| PlantUML | `<tipo>/<nome>.puml` | **Fonte editável** (texto puro) | qualquer editor de texto, VS Code, PlantUML |
| SVG | `<tipo>/<nome>.svg` | **Exportação legível** (vetorial) | navegador, Inkscape, Figma |
| PDF | [`../07-dossie/`](../07-dossie/) | Diagramas embutidos no dossiê | leitor de PDF |

## Inventário

| Fig. | Diagrama | Pasta | Fonte | Exportação | Especificação |
|---:|---|---|---|---|---|
| 1 | Contexto e fronteira | [`contexto/`](contexto/) | `01-contexto.puml` | `01-contexto.svg` | dossiê §1.5 |
| 2 | Casos de uso | [`casos-de-uso/`](casos-de-uso/) | `02-casos-de-uso.puml` | `02-casos-de-uso.svg` | dossiê §2.4 e §4 |
| 3 | Classes de domínio | [`classes/`](classes/) | `03-classes-dominio.puml` | `03-classes-dominio.svg` | dossiê §5.1–§5.3 |
| 4 | Objetos — triagem de risco | [`objetos/`](objetos/) | `04-objetos.puml` | `04-objetos.svg` | dossiê §5.4 |
| 5 | Sequência — autenticação (UC-001) | [`sequencias/`](sequencias/) | `05-sequencia-autenticacao.puml` | `05-sequencia-autenticacao.svg` | dossiê §6.2 |
| 6 | Sequência — agendamento (UC-008 + UC-018) | [`sequencias/`](sequencias/) | `05-sequencia-agendamento.puml` | `05-sequencia-agendamento.svg` | dossiê §6.3 |
| 7 | Sequência — triagem de risco (UC-012) | [`sequencias/`](sequencias/) | `05-sequencia-triagem.puml` | `05-sequencia-triagem.svg` | dossiê §6.4 |
| 8 | Sequência — cancelamento (UC-009) | [`sequencias/`](sequencias/) | `05-sequencia-cancelamento.puml` | `05-sequencia-cancelamento.svg` | dossiê §6.5 |
| 9 | Comunicação — triagem de risco | [`comunicacao/`](comunicacao/) | `06-comunicacao.puml` | `06-comunicacao.svg` | dossiê §6.6 |
| 10 | Atividades — triagem e encaminhamento | [`atividades/`](atividades/) | `07-atividades.puml` | `07-atividades.svg` | dossiê §6.7 |
| 11 | Estados — Agendamento | [`estados/`](estados/) | `08-estados-agendamento.puml` | `08-estados-agendamento.svg` | dossiê §6.8 |
| 12 | Estados — Usuário | [`estados/`](estados/) | `09-estados-usuario.puml` | `09-estados-usuario.svg` | dossiê §6.8 |
| 13 | Pacotes | [`pacotes/`](pacotes/) | `10-pacotes.puml` | `10-pacotes.svg` | dossiê §7.2 |
| 14 | Componentes | [`componentes/`](componentes/) | `11-componentes.puml` | `11-componentes.svg` | dossiê §7.3 |
| 15 | Implantação | [`implantacao/`](implantacao/) | `12-implantacao.puml` | `12-implantacao.svg` | dossiê §7.4 |
| 16 | DER — modelo relacional | [`../04-persistencia/der/`](../04-persistencia/der/) | `13-der.puml` | `13-der.svg` | dossiê §8.1–§8.2 |

O número no início do nome do arquivo é a ordem da figura no dossiê e não deve ser alterado sem atualizar o PDF.

## Como renderizar

```bash
# todos de uma vez (precisa do plantuml.jar)
java -jar plantuml.jar -tsvg "03-uml/**/*.puml"

# um só, via VS Code
# instale PlantUML Language Support + PlantUML: Preview e use Alt+D
```

Sem instalar nada, cole o conteúdo do `.puml` em <https://www.plantuml.com/plantuml/>.

## Regras de consistência entre os diagramas

- Todo ator do diagrama de casos de uso existe no mapa de stakeholders (dossiê §2) e no glossário.
- Toda mensagem de sequência chama uma operação que existe no diagrama de classes.
- Toda entidade do DER corresponde a uma classe ou associação do modelo de domínio.
- Todo nome de classe é idêntico nos quatro artefatos: classes, objetos, sequências e DER.

A verificação inversa (artefato → requisito) está na matriz de rastreabilidade, dossiê §11.
