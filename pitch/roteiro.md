# Roteiro do vídeo-pitch — PsiConecta (equipe de 6 alunos)

**Duração alvo:** 7 a 8 minutos  
**Participação:** os 6 integrantes falam. O enunciado exige **no mínimo dois**; aqui todos têm uma fala com conteúdo técnico próprio.  
**Slides:** `slides.md` (Marp — exportar para PDF ou apresentar diretamente)  
**Regra de ouro:** não ler o dossiê. Cada fala deve (1) explicar uma decisão, (2) mostrar um artefato e (3) dizer **por que** ele existe.

> Legenda: **[A1]** … **[A6]** = fala do respectivo aluno; **[TELA]** = ação de quem está operando a tela; **[SLIDE n]** = troca de slide. Os marcadores `[Aluno n]` devem ser substituídos pelos nomes reais antes de gravar.

## Quadro de participação (preencher antes de gravar)

| Aluno | Nome | Matrícula | O que fala no vídeo | Blocos | Tempo |
|---|---|---|---|---|---|
| 1 | ________________ | ____________ | Abertura, arquitetura, decisões, encerramento | 1, 2, 4, 6, 9 | ~1:45 |
| 2 | ________________ | ____________ | Requisitos, casos de uso, rastreabilidade | 1, 2, 4, 7, 9 | ~1:35 |
| 3 | ________________ | ____________ | Classes, sequência, estados | 4, 6 | ~1:05 |
| 4 | ________________ | ____________ | Persistência, DDL, desempenho | 4, 6 | ~0:55 |
| 5 | ________________ | ____________ | Normas, processo, slides | 5, 8 | ~0:55 |
| 6 | ________________ | ____________ | Inovação, consentimento, ética | 2, 3, 5, 9 | ~1:20 |

> Envie este quadro preenchido no grupo antes da gravação. Cada um confirma sua fala com “ok” ou pede troca de bloco.

---

## Bloco 1 — 0:00 a 0:40 | Abertura: equipe e problema

**[SLIDE 1 — capa]**

**[A1]:** “Olá! Somos [Aluno 1], [Aluno 2], [Aluno 3], [Aluno 4], [Aluno 5] e [Aluno 6]. Modelamos o **PsiConecta**, uma plataforma unificada para psicólogos de diferentes áreas de atuação. Hoje, cadastros, permissões, agenda, atendimentos e documentos dessa organização vivem em planilhas e ferramentas sem integração, sem uma visão clara de quem acessa cada informação.”

**[A2]:** “Nossa questão norteadora é: como modelar uma plataforma flexível e segura garantindo que requisitos, diagramas, dados e qualidade descrevam **o mesmo produto**? Entregamos um **projeto de modelagem**, não um sistema programado — e nenhum dado real de paciente.”

---

## Bloco 2 — 0:40 a 1:30 | Contexto: atores e fronteira

**[SLIDE 2 — contexto e fronteira]**

**[A2]:** “Identificamos seis atores: administrador, psicólogo, atendente, cliente/paciente, comitê de ética como destinatário autorizado e serviço externo de notificação. Os quatro atores internos compartilham autenticação, por isso os generalizamos em vez de desenhar quatro vezes o mesmo usuário.”

**[TELA]** Abrir `diagramas/exportados/01-contexto.svg` e apontar a fronteira.

**[A1]:** “A fronteira foi deliberada: prontuário clínico de terceiros e instrumentos psicológicos validados ficaram **fora**. Dentro ficaram identidade, administração, agenda, atendimento conceitual e a triagem. Delimitar evita que o modelo cresça sem propósito.”

**[A6]:** “Essa delimitação também é uma decisão ética: o sistema registra **sinais categóricos**, nunca relatos identificáveis de pacientes.”

---

## Bloco 3 — 1:30 a 2:20 | Solução e inovação

**[SLIDE 3 — visão da solução]**

**[A1]:** “A arquitetura é em camadas: interface web e móvel, serviços de aplicação, núcleo de domínio, infraestrutura e segurança transversal. O domínio não conhece banco nem interface — é o nosso baixo acoplamento.”

**[A6]:** “A inovação é a **triagem de risco com consentimento**. Durante o atendimento registramos sinais, classificamos em baixo, moderado ou alto e criamos um plano de segurança. O ponto sensível vem depois: só encaminhamos a notificação se o consentimento estiver **ativo e vigente**. Se o consentimento for revogado, o encaminhamento é bloqueado, mas a triagem continua registrada e auditada.”

**[TELA]** Abrir `diagramas/exportados/04-objetos.svg` e apontar `tri1`, `cons1` e `not1`.

---

## Bloco 4 — 2:20 a 3:55 | Modelagem: UC, classes, sequência e estados

**[SLIDE 4 — casos de uso]**

**[A2]:** “São 19 casos de uso. Agendar **inclui** verificar disponibilidade — sem isso violaríamos a RN-006. Registrar triagem **inclui** verificar consentimento. O encaminhamento **estende** a triagem apenas quando o risco é alto e o consentimento é válido.”

**[TELA]** Abrir `02-casos-de-uso.svg`; mostrar `<<include>>` e `<<extend>>`.

**[SLIDE 5 — classes de domínio]**

**[A3]:** “No domínio, 19 classes têm responsabilidade focada. Usamos herança real — Pessoa → Profissional → Psicólogo —, composição quando o ciclo de vida é dependente, como Atendimento e Registro de Evolução, e agregação quando a permissão sobrevive ao perfil. Quando o comportamento varia, entra um contrato: `INotificador` tem três implementações, e trocar e-mail por SMS não altera o domínio.”

**[TELA]** Abrir `03-classes-dominio.svg`; apontar a herança e `INotificador`.

**[SLIDE 6 — sequência e estados]**

**[A3]:** “A sequência da triagem mostra a colaboração: classificar, definir plano, validar consentimento, notificar e auditar. Cada mensagem corresponde a uma operação declarada no diagrama de classes — não inventamos mensagem. O agendamento tem seis estados com evento, guarda e ação: confirmar, cancelar até duas horas, cancelamento tardio, falta e realização.”

**[TELA]** Abrir `05-sequencia-triagem.svg` e depois `08-estados-agendamento.svg`.

---

## Bloco 5 — 3:55 a 4:50 | Persistência e qualidade

**[SLIDE 7 — persistência]**

**[A4]:** “O DER virou 20 tabelas em MySQL 8, com chaves estrangeiras, UNIQUE e CHECK. Perfil e Permissão, que são N:N, viraram tabela de junção. Psicólogo e Cliente viraram a classe de associação `Vínculo`, com início, fim e situação. Para garantir um vínculo ativo por cliente, usamos coluna gerada e índice único: a regra está no banco, não só na tela.”

**[TELA]** Abrir `13-der.svg`; se houver tempo, mostrar `uq_cliente_ativo` no `ddl-mysql.sql`.

**[SLIDE 8 — qualidade e normas]**

**[A5]:** “Aplicamos as nove características da ISO/IEC 25010:2023 com critérios mensuráveis. A 25019:2023 nos deu a qualidade em uso. As normas retiradas — 9126-1 e 15504 — aparecem só como contexto histórico. Para o processo usamos a família 330xx, para o ciclo de vida a 12207:2026, para requisitos a 29148 e para arquitetura a 42010:2022.”

**[A6]:** “Em proteção operacional, isso virou classificação de risco e agregação mínima de cinco registros, para evitar reidentificação.”

---

## Bloco 6 — 4:50 a 5:40 | Decisões e alternativas defendidas

**[SLIDE 9 — decisões]**

**[A1]:** “Três decisões que defendemos. Primeira: `Vínculo` como classe de associação, em vez de um N:N sem semântica — preservamos vigência e histórico. Segunda: notificação como entidade com estado e falha, em vez de chamada direta ao e-mail — conseguimos auditar e reagendar. Terceira: inativação lógica em vez de exclusão física — histórico e auditoria sobrevivem.”

**[A3]:** “Escolhemos TPT para a herança, evitando colunas nulas e duplicação.”

**[A4]:** “E desnormalizamos `psicologo_id` e `cliente_id` em Agendamento só para o índice de desempenho, com FK composta que impede divergência.”

**[TELA]** Abrir `07-arquitetura.md` na tabela de ADRs.

---

## Bloco 7 — 5:40 a 6:20 | Rastreabilidade e verificação

**[SLIDE 10 — rastreabilidade]**

**[A2]:** “A matriz é nossa principal evidência: 17 requisitos funcionais, 12 não funcionais, 18 regras, 19 casos de uso, 12 testes e 20 tabelas, com **zero elementos órfãos**. Se um requisito muda, sabemos exatamente quais artefatos revisar.”

**[A2]:** “Exemplo completo da inovação: problema de risco não estruturado → RF-012 → UC-012 → `TriagemRisco.classificar()` → sequência, comunicação e atividades → `triagem_risco` e `plano_seguranca` → Q-09 → CT-08. É isso que prova que o vídeo e o dossiê descrevem o mesmo sistema.”

**[TELA]** Abrir `dossie/11-rastreabilidade.md` §11.7.

---

## Bloco 8 — 6:20 a 6:50 | Processo e equipe

**[SLIDE 11 — processo e equipe]**

**[A5]:** “Registramos oito processos, de planejamento a lições aprendidas, com objetivo, atividades, produto, evidência e melhoria. Cinco deles estão no nível 3 da escala 330xx e três no nível 2. Cada um dos seis integrantes tem função e atuação por etapa no relatório — ninguém ficou de fora.”

**[TELA]** Mostrar `relatorio-equipe/funcoes-e-atuacao.md` rapidamente.

---

## Bloco 9 — 6:50 a 7:35 | Encerramento

**[SLIDE 12 — encerramento]**

**[A1]:** “O valor do modelo é permitir que outra equipe comece a implementar sem precisar nos perguntar o que o sistema faz, quem usa, como os objetos colaboram, como mudam de estado, como os dados são gravados e como tudo é avaliado.”

**[A2]:** “Limitações: não implementamos código, não usamos dados reais e a regra de triagem é conceitual — não substitui instrumento clínico validado. Próximos passos: validar critérios com profissionais, automatizar os 12 testes, gerar o contrato OpenAPI e testar 100 usuários concorrentes.”

**[A6]:** “E o mais importante: a inovação só é segura porque o consentimento é respeitado e cada ação sensível é auditada.”

**[A1]:** “Obrigados. Dossiê, fontes editáveis, DDL, slides e este pitch descrevem exatamente o mesmo **PsiConecta**.”

---

## Notas de gravação

- **Tempo:** ensaiar com cronômetro; cada bloco tem margem de 10 a 15 segundos.
- **Ordem de fala:** A1 → A2 → A1 → A6 → A1 → A2 → A6 → A2 → A3 → A3 → A4 → A5 → A6 → A1 → A3 → A4 → A2 → A2 → A5 → A1 → A2 → A6 → A1.
- **Voz:** falas curtas e alternadas; quem não fala opera a tela ou aponta o artefato no momento certo.
- **Áudio:** ambiente silencioso; microfone externo se disponível; evitar ler diretamente o dossiê.
- **Imagem:** SVG em tela cheia, com 2 a 3 segundos de zoom antes de apontar um elemento.
- **Arquivo final:** `pitch/psiconecta-pitch.mp4` (ou formato aceito pelo professor), anexo ao repositório.
- **Coerência:** se alterar qualquer afirmação do vídeo, revisar a matriz em `dossie/11-rastreabilidade.md`.
