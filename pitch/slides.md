---
marp: true
theme: default
paginate: true
size: 16:9
title: PsiConecta — AV3 Modelagem Orientada a Objetos
---

# PsiConecta

## Modelagem Orientada a Objetos de uma plataforma para psicólogos

**AV3 — Dossiê completo e rastreável**

[Aluno 1] · [Aluno 2] · [Aluno 3] · [Aluno 4] · [Aluno 5]

---

# O problema

Cadastros, permissões, agenda, atendimentos e documentos distribuídos em planilhas e ferramentas sem integração.

> **Questão:** como modelar uma plataforma flexível e segura para profissionais de Psicologia, garantindo que todos os artefatos descrevam o mesmo produto?

- Não entregamos código: entregamos um **projeto de modelagem**
- Nenhum dado real de paciente

---

# Contexto e fronteira

- **Atores internos:** administrador, psicólogo, atendente, cliente/paciente
- **Externos:** comitê de ética/responsável de segurança e serviço de notificação
- **Dentro:** identidade, administração, agenda, atendimento conceitual, triagem segura
- **Fora:** prontuário clínico de terceiros e instrumentos validados

![Contexto](../diagramas/exportados/01-contexto.svg)

---

# A solução em camadas

Interface → Aplicação → Domínio  
Infraestrutura realiza contratos do domínio · Segurança é transversal

**Inovação:** triagem de risco com consentimento

- sinais categóricos → classificação → plano de segurança
- encaminhamento **somente** com consentimento ativo e vigente
- registro mantido mesmo quando o envio é bloqueado

![Objetos](../diagramas/exportados/04-objetos.svg)

---

# Casos de uso: o que o sistema faz

19 casos de uso, com relações justificadas:

- `UC-008` **include** `UC-018` (verificar disponibilidade)
- `UC-012` **include** `UC-019` (verificar consentimento)
- `UC-012` **extend** `UC-010` (sinais observados)
- `UC-014` **extend** `UC-012` (risco alto + consentimento válido)

![Casos de uso](../diagramas/exportados/02-casos-de-uso.svg)

---

# Classes de domínio

19 classes com responsabilidade focada:

- **Herança real:** Pessoa → Profissional → Psicólogo
- **Composição:** Atendimento → Registro de Evolução; Triagem → Plano de Segurança
- **Polimorfismo:** `INotificador` com e-mail, SMS e push
- **Contratos:** `IRepositorio<T>`, `IAuditavel`

![Classes](../diagramas/exportados/03-classes-dominio.svg)

---

# Interação e ciclo de vida

Sequência da triagem: classificar → plano → consentimento → notificar → auditar.

Estado do agendamento: Agendado → Confirmado → Realizado  
Saídas: Cancelado, CancelamentoTardio e Falta — todas com evento, guarda e ação.

![Sequência de triagem](../diagramas/exportados/05-sequencia-triagem.svg)

---

# Persistência

20 tabelas MySQL 8 com PK, FK, UNIQUE e CHECK.

- N:N Perfil ↔ Permissão → tabela de junção
- Psicólogo ↔ Cliente → classe de associação `Vinculo`
- Um vínculo ativo por cliente: coluna gerada + índice único
- Evoluções e plano em cascata; auditoria append-only por 5 anos

![DER](../diagramas/exportados/13-der.svg)

---

# Qualidade e normas

ISO/IEC **25010:2023** — 9 características com critérios mensuráveis.

- Segurança: hash de senha, RBAC, auditoria, consentimento
- Proteção operacional: risco classificado e agregação mínima de 5
- ISO/IEC **25019:2023** para qualidade em uso
- Retiradas (9126-1 e 15504) tratadas apenas como histórico
- 330xx, 12207:2026, 29148 e 42010:2022 aplicadas

---

# Rastreabilidade

17 RF · 12 RNF · 18 RN · 19 UC · 12 testes · 20 tabelas

**Zero elementos órfãos.**

Exemplo de linha completa:

`Problema → RF-012 → UC-012 → TriagemRisco.classificar() → SEQ-T/COM/ATV → triagem_risco + plano_seguranca → Q-09 → CT-08`

---

# Decisões defendidas

| Decisão | Alternativa | Por quê |
|---|---|---|
| `Vinculo` como classe de associação | N:N sem semântica | Preserva vigência e histórico |
| Notificação como entidade com estado | Chamada direta ao e-mail | Auditoria, falha e reagendamento |
| Inativação lógica | Exclusão física | Histórico e auditoria preservados |
| TPT para herança | TPH/TPC | Sem colunas nulas e sem duplicação |

---

# Encerramento

**Valor:** outra equipe implementa o sistema lendo apenas o dossiê.

**Limitações:** sem código, sem dados reais, regra de triagem conceitual.

**Próximos passos:** validar critérios de aceite com profissionais, automatizar 12 testes, gerar OpenAPI, testar 100 usuários concorrentes.

> Dossiê, diagramas, DDL e este pitch descrevem o **mesmo** PsiConecta.

Obrigados.
