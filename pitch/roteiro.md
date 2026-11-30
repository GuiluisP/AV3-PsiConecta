# Roteiro do vídeo-pitch — PsiConecta (versão 5 minutos)

**Duração alvo:** 5:00 exatos — o enunciado define 5 minutos como mínimo **e** limite.  
**Participação:** os 6 integrantes falam; o exigido é no mínimo 2.  
**Slides:** `slides.md` (10 slides, cerca de 30 segundos por slide)  
**Regra de ouro:** não ler o dossiê. Em cada fala: uma decisão, um artefato e o porquê.

> Legenda: **[A1]** … **[A6]** = fala do aluno; **[TELA]** = abrir o SVG; **[SLIDE n]** = trocar de slide. Substitua os marcadores pelos nomes reais antes de gravar.

## Quadro de participação (preencher antes de gravar)

| Aluno | Nome | Matrícula | O que fala no vídeo | Blocos | Tempo |
|---|---|---|---|---|---|
| 1 | ________________ | ____________ | Abertura, fronteira, arquitetura, decisões, encerramento | 1, 2, 3, 5, 7, 8 | ~1:12 |
| 2 | ________________ | ____________ | Questão, atores, casos de uso, matriz, limitações | 1, 2, 4, 6, 8 | ~1:23 |
| 3 | ________________ | ____________ | Classes, sequência/estados, TPT | 4, 5, 7 | ~0:40 |
| 4 | ________________ | ____________ | DER, DDL, desempenho | 5, 7 | ~0:30 |
| 5 | ________________ | ____________ | Normas, processo | 6, 7 | ~0:25 |
| 6 | ________________ | ____________ | Ética, inovação, consentimento | 2, 3, 6, 8 | ~0:50 |

> Envie este quadro preenchido no grupo. Cada um confirma sua fala com “ok” ou pede troca de bloco.

---

## Bloco 1 — 0:00 a 0:25 | Abertura

**[SLIDE 1 — capa]**

**[A1]:** “Olá, somos os seis do grupo. Modelamos o **PsiConecta**, uma plataforma unificada para psicólogos de diferentes áreas. Hoje cadastros, permissões, agenda e atendimentos vivem em planilhas sem integração.”

**[A2]:** “Nossa questão: como garantir que requisitos, diagramas, dados e qualidade descrevam **o mesmo produto**? Entregamos modelagem, não código, e nenhum dado real de paciente.”

---

## Bloco 2 — 0:25 a 0:55 | Contexto e fronteira

**[SLIDE 2 — contexto]**

**[A2]:** “Seis atores: administrador, psicólogo, atendente, cliente, comitê de ética e serviço de notificação. Generalizamos os quatro internos porque compartilham autenticação.”

**[A1]:** “Fronteira: prontuário de terceiros e instrumentos validados ficam fora. Dentro ficaram identidade, agenda, atendimento conceitual e triagem.”

**[A6]:** “E apenas sinais categóricos — nunca relatos identificáveis de pacientes.”

**[TELA]** Abrir `diagramas/exportados/01-contexto.svg`.

---

## Bloco 3 — 0:55 a 1:30 | Solução e inovação

**[SLIDE 3 — solução]**

**[A1]:** “Arquitetura em camadas: interface, aplicação, domínio, infraestrutura e segurança. O domínio não conhece banco nem tela — é o nosso baixo acoplamento.”

**[A6]:** “A inovação é a **triagem de risco com consentimento**: registramos sinais, classificamos e criamos um plano de segurança. Só encaminhamos se o consentimento estiver ativo e vigente. Revogado? O envio é bloqueado, mas a triagem permanece registrada e auditada.”

**[TELA]** Abrir `diagramas/exportados/04-objetos.svg`; apontar `tri1`, `cons1`, `not1`.

---

## Bloco 4 — 1:30 a 2:10 | Casos de uso e classes

**[SLIDE 4 — casos de uso]**

**[A2]:** “São 19 casos de uso. Agendar **inclui** verificar disponibilidade; triagem **inclui** verificar consentimento; encaminhamento **estende** a triagem só com risco alto e consentimento válido.”

**[TELA]** Abrir `diagramas/exportados/02-casos-de-uso.svg`.

**[SLIDE 5 — classes]**

**[A3]:** “19 classes com responsabilidade focada. Herança real: Pessoa → Profissional → Psicólogo. Composição em Atendimento e Registro; agregação em Perfil e Permissão. `INotificador` troca e-mail, SMS e push sem alterar o domínio.”

**[TELA]** Abrir `diagramas/exportados/03-classes-dominio.svg`.

---

## Bloco 5 — 2:10 a 2:50 | Interação, estados e persistência

**[SLIDE 6 — sequência e estados]**

**[A3]:** “Sequência da triagem: classificar, plano, consentimento, notificar, auditar. Cada mensagem é uma operação do diagrama de classes. O agendamento tem seis estados com evento, guarda e ação.”

**[A1]:** “Arquitetura sem ciclos e API versionada.”

**[SLIDE 7 — persistência]**

**[A4]:** “Persistência: 20 tabelas com FK, UNIQUE e CHECK. Perfil e Permissão viram junção; Psicólogo e Cliente viram `Vínculo`, com coluna gerada que garante um vínculo ativo por cliente.”

**[TELA]** Abrir `diagramas/exportados/05-sequencia-triagem.svg`, `diagramas/exportados/08-estados-agendamento.svg` e `diagramas/exportados/13-der.svg`.

---

## Bloco 6 — 2:50 a 3:30 | Qualidade, normas e rastreabilidade

**[SLIDE 8 — qualidade]**

**[A5]:** “ISO 25010:2023: nove características com metas. Segurança virou hash, RBAC, auditoria e consentimento. ISO 25019 para uso real. 9126 e 15504 só como histórico; 330xx, 12207, 29148 e 42010 aplicadas.”

**[A6]:** “Proteção operacional: risco classificado e agregação mínima de cinco registros.”

**[A2]:** “Matriz: 17 RF, 19 UC, 12 testes, 20 tabelas — **zero órfãos**.”

**[TELA]** Abrir `dossie/11-rastreabilidade.md`.

---

## Bloco 7 — 3:30 a 4:05 | Decisões e processo

**[SLIDE 9 — decisões]**

**[A1]:** “Três decisões: `Vínculo` como classe de associação; notificação com estado e falha, não chamada direta; inativação lógica, não exclusão física.”

**[A3]:** “TPT na herança.”

**[A4]:** “Desnormalização controlada em Agendamento com FK composta, para desempenho.”

**[A5]:** “Oito processos avaliados e seis integrantes com função no relatório.”

**[TELA]** Abrir `dossie/07-arquitetura.md` e `relatorio-equipe/funcoes-e-atuacao.md`.

---

## Bloco 8 — 4:05 a 5:00 | Encerramento

**[SLIDE 10 — encerramento]**

**[A1]:** “Valor: outra equipe implementa lendo apenas o dossiê.”

**[A2]:** “Limitações: sem código, sem dados reais, regra de triagem conceitual. Próximos passos: validar critérios com profissionais, automatizar 12 testes, gerar OpenAPI e testar 100 usuários concorrentes.”

**[A6]:** “E o consentimento é o que torna a inovação segura: respeitado na decisão e auditado na prática.”

**[A1]:** “Obrigados. Dossiê, fontes editáveis, DDL e este pitch descrevem o mesmo **PsiConecta**.”

---

## Notas de gravação

- **Tempo rígido:** 5:00. Não ultrapasse; ensaie cada bloco com cronômetro e deixe 2 a 3 segundos de folga por troca de slide.
- **Ordem de fala:** A1 → A2 → A2 → A1 → A6 → A1 → A6 → A2 → A3 → A2 → A3 → A1 → A4 → A5 → A6 → A2 → A1 → A3 → A4 → A5 → A1 → A2 → A6 → A1.
- **Voz:** falas curtas; quem não fala açiona o SVG no momento da marcação `[TELA]`.
- **Áudio:** ambiente silencioso; microfone externo se houver; nunca ler o dossiê.
- **Imagem:** SVG em tela cheia; sem zoom longo — o tempo não permite.
- **Arquivo final:** `pitch/psiconecta-pitch.mp4`.
- **Coerência:** qualquer mudança no vídeo exige revisar `dossie/11-rastreabilidade.md`.
