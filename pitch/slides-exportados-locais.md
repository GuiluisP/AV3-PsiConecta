---
marp: true
theme: default
paginate: true
size: 16:9
title: PsiConecta — pitch de 5 minutos
---

<!-- Fala: Guilherme -->

# PsiConecta

## Modelagem Orientada a Objetos — AV3

Guilherme Luis Paixão Costa · Cláudio Correa · Glebson S. Dos S Júnior · Tarcísio O. Santana · Theo Tavares Argolo

**5 minutos | dossiê rastreável | nenhum dado real de paciente**

---

<!-- Fala: Cláudio, Guilherme, Theo -->

# Contexto e fronteira

- 6 atores; 4 internos generalizados
- Planilhas sem integração e sem controle de acesso claro
- Fora: prontuário de terceiros e instrumentos validados
- Dentro: identidade, agenda, atendimento conceitual, triagem
- Ética: apenas sinais categóricos

![Contexto](../diagramas/exportados/01-contexto.svg)

---

<!-- Fala: Guilherme, Theo -->

# Solução e inovação

Interface → Aplicação → Domínio → Infraestrutura · Segurança transversal

**Triagem de risco com consentimento**

- sinais → classificação → plano de segurança
- envio só com consentimento ativo e vigente
- revogação bloqueia o envio, mas preserva a triagem e a auditoria

![Objetos](../diagramas/exportados/04-objetos.svg)

---

<!-- Fala: Cláudio -->

# Casos de uso

19 casos de uso:

- `UC-008` **include** `UC-018` (disponibilidade)
- `UC-012` **include** `UC-019` (consentimento)
- `UC-014` **extend** `UC-012` (risco alto + consentimento)

![Casos de uso](../diagramas/exportados/02-casos-de-uso.svg)

---

<!-- Fala: Cláudio -->

# Classes de domínio

19 classes, responsabilidade focada:

- Herança: Pessoa → Profissional → Psicólogo
- Composição: Atendimento → Registro; Triagem → Plano
- Agregação: Perfil o– Permissão
- `INotificador`: e-mail, SMS, push

![Classes](../diagramas/exportados/03-classes-dominio.svg)

---

<!-- Fala: Cláudio, Guilherme -->

# Interação e estados

- Triagem: classificar → plano → consentimento → notificar → auditar
- Mensagens = operações declaradas no diagrama de classes
- Agendamento: 6 estados com evento, guarda e ação
- Pacotes sem ciclos; API `/api/v1`

![Sequência](../diagramas/exportados/05-sequencia-triagem.svg)

---

<!-- Fala: Glebson -->

# Persistência

20 tabelas MySQL 8: PK, FK, UNIQUE, CHECK.

- Perfil ↔ Permissão → junção
- Psicólogo ↔ Cliente → `Vínculo`
- Um vínculo ativo por cliente: coluna gerada + índice único
- Auditoria append-only por 5 anos

![DER](../diagramas/exportados/13-der.svg)

---

<!-- Fala: Tarcísio, Theo -->

# Qualidade e rastreabilidade

- ISO/IEC **25010:2023**: 9 características com metas
- ISO/IEC **25019:2023**: qualidade em uso
- 9126-1 e 15504: apenas histórico
- 330xx, 12207:2026, 29148, 42010:2022 aplicadas
- 17 RF · 19 UC · 12 testes · 20 tabelas · **zero órfãos**

---

<!-- Fala: Guilherme, Cláudio, Glebson, Tarcísio -->

# Decisões e processo

| Decisão | Alternativa | Por quê |
|---|---|---|
| `Vínculo` como associação | N:N sem semântica | Vigência e histórico |
| Notificação com estado | Chamada direta | Auditoria e reagendamento |
| Inativação lógica | Exclusão física | Histórico preservado |
| TPT | TPH/TPC | Sem nulas e sem duplicação |

8 processos avaliados · funções e atuação registradas no relatório.

---

<!-- Fala: Guilherme, Glebson, Theo -->

# Encerramento

**Valor:** outra equipe implementa lendo só o dossiê.

**Limitações:** sem código, sem dados reais, triagem conceitual.

**Próximos:** validar critérios, automatizar 12 testes, gerar OpenAPI, testar 100 usuários.

> Consentimento respeitado e auditado é o que torna a inovação segura.

**Obrigados.**
