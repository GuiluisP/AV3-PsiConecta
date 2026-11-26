# Roteiro do vídeo-pitch — PsiConecta

**Duração alvo:** 7 a 8 minutos  
**Falantes obrigatórios:** [Aluno 1] (visão, arquitetura e decisões) e [Aluno 2] (requisitos, modelagem, qualidade)  
**Apoio visual:** [Aluno 3] opera a tela; [Aluno 4] mostra o DDL/dicionário; [Aluno 5] controla o tempo e os slides  
**Slides:** `slides.md` (Marp; exportar para PDF ou apresentar diretamente)  
**Regra:** não ler o dossiê. Explicar decisões, mostrar um artefato e dizer por que ele existe.

> Legenda de marcações: **[A1]** fala do [Aluno 1]; **[A2]** fala do [Aluno 2]; **[TELA]** ação na tela; **[SLIDE n]** troca de slide.

---

## 0:00 – 0:45 | Abertura — problema e equipe

**[SLIDE 1 — capa]**

**[A1]:** “Olá. Somos [Aluno 1], [Aluno 2], [Aluno 3], [Aluno 4] e [Aluno 5]. Modelamos o **PsiConecta**, uma plataforma unificada para psicólogos de diferentes áreas de atuação. Hoje, cadastros, permissões, agenda e atendimentos dessa organização vivem em planilhas sem integração. O problema que respondemos é: como modelar uma plataforma flexível e segura para profissionais de Psicologia, garantindo que requisitos, diagramas, dados e qualidade descrevam **o mesmo produto**?”

**[A2]:** “Importante deixar claro: entregamos um **projeto de modelagem**, não um sistema programado e nem dados reais de pacientes. Qualquer equipe deve conseguir implementar o sistema lendo apenas o nosso dossiê.”

---

## 0:45 – 1:45 | Contexto — usuários e necessidade de modelagem

**[SLIDE 2 — contexto e fronteira]**

**[A2]:** “Mapeamos seis atores: administrador, psicólogo, atendente, cliente/paciente, o comitê de ética como destinatário autorizado e um serviço externo de notificação. Os quatro atores internos compartilham identidade e autenticação, por isso usamos uma generalização justificada, e não quatro desenhos repetidos.”

**[TELA]** Abrir `diagramas/exportados/01-contexto.svg` por 5 segundos.

**[A1]:** “A fronteira é deliberada: prontuário clínico de terceiros e instrumentos psicológicos validados ficaram **fora**. Dentro estão identidade, administração, agenda, atendimento conceitual e a nossa inovação, que veremos adiante. Delimitar isso evita que o modelo cresça sem propósito.”

---

## 1:45 – 2:45 | Solução — visão geral e inovação

**[SLIDE 3 — visão da solução]**

**[A1]:** “A solução é um sistema em camadas: interface web e móvel, serviços de aplicação, núcleo de domínio, infraestrutura e segurança transversal. O domínio não conhece banco nem interface — isso é o que chamamos de baixo acoplamento.”

**[A2]:** “A inovação é a **triagem de risco com consentimento**. Registramos sinais categóricos durante o atendimento, classificamos em baixo, moderado ou alto, criamos um plano de segurança e — aqui está o ponto sensível — só encaminhamos a notificação se houver consentimento ativo e vigente. O registro da triagem nunca é apagado, mesmo quando o envio é bloqueado.”

**[TELA]** Abrir `diagramas/exportados/04-objetos.svg` e apontar `tri1`, `cons1` e `not1`.

---

## 2:45 – 4:45 | Modelagem — casos de uso, classes, sequência, estados e persistência

**[SLIDE 4 — casos de uso]**

**[A2]:** “Temos 19 casos de uso. Dois relacionamentos merecem atenção: agendar **inclui** verificar disponibilidade, porque sem isso violaríamos a regra RN-006; e registrar triagem **inclui** verificar consentimento. Já o encaminhamento **estende** a triagem somente quando o nível é alto e o consentimento é válido. Generalizamos os atores internos porque todos autenticam, mas diferem nas permissões.”

**[TELA]** Abrir `02-casos-de-uso.svg`; mostrar as setas `<<include>>` e `<<extend>>`.

**[SLIDE 5 — classes de domínio]**

**[A2]:** “No modelo de domínio, 19 classes têm responsabilidade focada. Usamos herança de verdade — Pessoa, Profissional e Psicólogo —, composição quando o ciclo de vida é dependente, como Atendimento e Registro de Evolução, e agregação quando a permissão sobrevive ao perfil. Onde o comportamento varia, usamos contrato: a interface INotificador tem três implementações, trocando e-mail por SMS sem alterar o domínio.”

**[TELA]** Abrir `03-classes-dominio.svg`; apontar `Pessoa → Profissional → Psicologo` e `INotificador`.

**[SLIDE 6 — sequência e estados]**

**[A2]:** “A sequência da triagem mostra a colaboração: classificar, definir plano, validar consentimento, enviar e auditar. Cada mensagem corresponde a uma operação que está no diagrama de classes — não inventamos mensagem fora do modelo. O agendamento tem seis estados com evento, guarda e ação: confirmar, cancelar antes de duas horas, cancelamento tardio, falta e realização.”

**[TELA]** Abrir `05-sequencia-triagem.svg` e depois `08-estados-agendamento.svg`.

**[SLIDE 7 — persistência]**

**[A1]:** “Na persistência, o DER virou 20 tabelas em MySQL 8, com chaves estrangeiras, UNIQUE e CHECK. A relação muitos-para-muitos entre perfil e permissão virou tabela de junção; a relação entre psicólogo e cliente virou a classe de associação Vínculo, que guarda início, fim e situação. Para garantir um vínculo ativo por cliente, usamos uma coluna gerada e um índice único — a regra está no banco, não só na tela.”

**[TELA]** Abrir `13-der.svg` e, se houver tempo, `persistencia/ddl-mysql.sql` na constraint `uq_cliente_ativo`.

---

## 4:45 – 5:45 | Qualidade — normas, rastreabilidade e critérios

**[SLIDE 8 — qualidade e normas]**

**[A2]:** “Aplicamos as nove características da ISO/IEC 25010:2023. Segurança, por exemplo, virou: senha apenas como hash, RBAC com negação por padrão, auditoria imutável por cinco anos e consentimento versionado. Proteção operacional virou classificação de risco e agregação mínima de cinco registros para evitar reidentificação.”

**[A1]:** “Tratamos as normas retiradas com honestidade: a ISO/IEC 9126-1:2001 e a ISO/IEC 15504 aparecem só como contexto histórico. Usamos a 25010:2023, a 25019:2023 para qualidade em uso, a família 330xx para autoavaliar nosso processo, a 12207:2026 para o ciclo de vida, a 29148 para requisitos e a 42010 para arquitetura.”

**[SLIDE 9 — rastreabilidade]**

**[A2]:** “A matriz de rastreabilidade é a nossa principal evidência: 17 requisitos funcionais, 19 casos de uso, 12 testes conceituais e 20 tabelas, com **zero elementos órfãos**. Se um requisito muda, sabemos quais artefatos revisar.”

---

## 5:45 – 6:45 | Decisões — alternativas e justificativas

**[SLIDE 10 — decisões]**

**[A1]:** “Três decisões que gostaríamos de defender. Primeira: Vínculo como classe de associação, em vez de uma relação many-to-many sem semântica — assim preservamos histórico. Segunda: notificação como entidade com estado e falha, em vez de uma chamada direta ao e-mail — assim conseguimos auditar e reagendar. Terceira: inativação lógica em vez de exclusão física — auditoria e histórico conceitual sobrevivem.”

**[A2]:** “Escolhemos também TPT para herança, índice com desnormalização controlada em Agendamento para desempenho, e contrato OpenAPI único para web e mobile. Cada alternativa e consequência está registrada como ADR no capítulo de arquitetura.”

---

## 6:45 – 7:40 | Encerramento — valor, limitações e próximos passos

**[SLIDE 11 — encerramento]**

**[A1]:** “O valor do modelo é permitir que outra equipe comece a implementar sem nos perguntar: o que o sistema faz, quem usa, como os objetos colaboram, como mudam de estado, como os dados são gravados e como tudo isso é avaliado.”

**[A2]:** “Limitações: não implementamos o código, não usamos dados reais e a regra de triagem é conceitual — não substitui instrumento clínico validado. Próximos passos: validar os critérios de aceite com profissionais, automatizar os 12 testes conceituais, gerar o contrato OpenAPI e executar o teste de carga de 100 usuários.”

**[A1]:** “Obrigados. O dossiê, as fontes editáveis dos diagramas, o DDL, o roteiro e este pitch descrevem exatamente a mesma solução: o PsiConecta.”

**[SLIDE 12 — referências/contato]**

---

## Notas de gravação

- **Tempo:** ensaiar com cronômetro; cada bloco tem margem de 10 a 15 segundos.
- **Voz:** alternar [Aluno 1] e [Aluno 2] a cada bloco; os demais podem aparecer na demonstração de tela.
- **Áudio:** gravar em ambiente silencioso; usar microfone externo se disponível.
- **Imagem:** tela cheia no SVG, com zoom de 2 a 3 segundos antes de apontar um elemento.
- **Arquivo final:** `pitch/psiconecta-pitch.mp4` (ou formato aceito pelo professor), anexo ao repositório.
- **Coerência:** se alterar qualquer afirmação do vídeo, revisar a matriz em `dossie/11-rastreabilidade.md`.
