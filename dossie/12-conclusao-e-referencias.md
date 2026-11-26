# 12. Conclusão, limitações, próximos passos e referências

## 12.1 Conclusão

O dossiê entregue modela o **PsiConecta** como um único produto, descrito por visões complementares e rastreáveis. A questão norteadora da AV3 foi respondida com evidências concretas:

- **Redução de ambiguidade:** os conceitos do problema foram nomeados, definidos no glossário e transformados em 19 classes com responsabilidades e multiplicidades explícitas.
- **Consistência:** 19 casos de uso, 16 artefatos gráficos, 20 tabelas e 12 testes conceituais foram ligados por uma matriz com **zero elementos órfãos**.
- **Segurança:** autenticação com hash, RBAC com negação por padrão, auditoria append-only e consentimento versionado aparecem em requisitos, UCs, classes, estados, tabelas e critérios de qualidade.
- **Inovação:** a triagem de risco com consentimento demonstra que é possível tratar um tema sensível sem expor dados reais e sem transformar a notificação em uma chamada irreversível.
- **Implementabilidade:** o DDL MySQL 8, o dicionário de dados, o mapeamento objeto-relacional e a arquitetura em camadas permitem que outra equipe inicie a codificação sem novas entrevistas de especificação.

A principal contribuição do trabalho não é a quantidade de diagramas, mas o fato de que **cada decisão pode ser explicada e verificada**: de qual requisito ela veio, em qual classe está, com qual mensagem colabora, em qual tabela é gravada e por qual teste é validada.

## 12.2 Limitações explícitas

| Limitação | Impacto | Como foi mitigada no dossiê |
|---|---|---|
| Não há sistema implementado | Nenhum código executável é entregue | O enunciado pede modelagem; o DDL e os contratos deixam a implementação pronta |
| Nenhum dado real de paciente | Não é possível validar com casos reais | Todos os exemplos são fictícios e categóricos (RN-010) |
| Regra de triagem determinística e simplificada | Não substitui instrumento clínico validado | Versão da regra registrada (`regra_versao`); observação conceitual complementar permitida |
| Autoavaliação de processo é educacional | Não é certificação ISO 330xx | Escala simplificada com evidências e melhorias explícitas |
| Não houve validação com psicólogos reais | Pode faltar nuances de fluxo profissional | Melhoria PR-02 prevê validação futura com profissional da área |
| Dois atores são opcionais no enunciado | Atendente e cliente foram modelados para completar o RBAC | Generalização de ator justificada em `02-stakeholders-glossario.md` |
| Vídeo não é gravado por este pacote | A avaliação do pitch depende da gravação pelos alunos | Roteiro completo, slides e divisão de falas entregues em `pitch/` |

## 12.3 Próximos passos para a implementação futura

1. Validar os 18 critérios de aceite com um psicólogo e um administrador da organização (evolui PR-02 para nível 4).
2. Implementar os 12 testes conceituais como testes automatizados, começando por CT-01, CT-05, CT-08 e CT-09.
3. Gerar o contrato OpenAPI a partir dos UCs e publicá-lo para web e mobile (RNF-006).
4. Implementar `INotificador` com o provedor real e testar falha/reagendamento (UC-014).
5. Aplicar a política de retenção de 5 anos da auditoria com exportação antes da purga (RNF-003).
6. Executar teste de carga de agenda com 100 usuários concorrentes para confirmar p95 < 500 ms (RNF-004).
7. Realizar um ensaio de restauração de backup e registrar o resultado (RNF-005).
8. Evoluir PR-05 e PR-06 para o nível 3 de capacidade com convenção de commits e formulário de impacto.

## 12.4 Referências normativas essenciais

1. ISO. **ISO/IEC 9126-1:2001** — *Software engineering — Product quality — Part 1: Quality model* (retirada; referência histórica).
2. ISO. **ISO/IEC 25010:2023** — *Systems and software engineering — Product quality model*.
3. ISO. **ISO/IEC 25019:2023** — *Systems and software engineering — Quality-in-use model*.
4. ISO. **ISO/IEC 15504-2:2003** — *Information technology — Process assessment* (retirada; referência histórica).
5. ISO. **Família ISO/IEC 330xx** — *Process assessment*.
6. ISO. **ISO/IEC/IEEE 12207:2026** — *Software life cycle processes*.
7. ISO. **ISO/IEC/IEEE 29148:2018** — *Requirements engineering*.
8. ISO. **ISO/IEC/IEEE 42010:2022** — *Architecture description*.
9. ISO. **ISO/IEC 19505-2:2012** — *OMG Unified Modeling Language, Superstructure* (UML 2).

## 12.5 Referências complementares de apoio

10. OMG. *Unified Modeling Language® (UML®) Version 2.5.1*, 2017 — notação UML 2.x.
11. PlantUML — *PlantUML Language Reference Guide* (https://plantuml.com) — ferramenta usada para as fontes editáveis.
12. Oracle — *MySQL 8.0 Reference Manual* (InnoDB, CHECK constraints, generated columns, JSON) — base do DDL.
13. W3C — *WCAG 2.2* (https://www.w3.org/TR/WCAG22/) — apoio ao RNF-007.
14. Object Management Group — *Object-Relational Mapping concepts* (apoio ao capítulo 8).

> Todas as normas retiradas aparecem apenas como contexto histórico. Nenhum critério de qualidade ou requisito vigente foi baseado em 9126-1 ou 15504.
