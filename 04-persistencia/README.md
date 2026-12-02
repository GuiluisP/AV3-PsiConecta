# Persistência

Modelo relacional, dicionário de dados e mapeamento objeto-relacional do PsiConecta.

| Arquivo | Conteúdo |
|---|---|
| [`ddl/ddl-mysql.sql`](ddl/ddl-mysql.sql) | Script DDL para **MySQL 8 / InnoDB**: 20 tabelas, 20 chaves estrangeiras, 6 restrições `CHECK`, índices e `UNIQUE` |
| [`der/13-der.puml`](der/13-der.puml) | **Fonte editável** do DER lógico (PlantUML) |
| [`der/13-der.svg`](der/13-der.svg) | Exportação vetorial do DER (Figura 16 do dossiê) |

## O que está no dossiê

| Assunto | Seção | Página |
|---|---|---:|
| Modelo relacional resumido | §8.1 | 53 |
| Dicionário de dados (tabela por tabela) | §8.2 | 54 |
| Mapeamento classe ↔ tabela e atributo ↔ coluna | §8.3 | 59 |
| Estratégia para herança (TPT) | §8.4 | 60 |
| Associações muitos-para-muitos | §8.5 | 60 |
| Integridade, exclusão/inativação e normalização | §8.6 | 60 |
| Verificação ORM ↔ UML ↔ DER | §8.7 | 61 |

Documento: [`../07-dossie/DOSSIE-PsiConecta-AV3.pdf`](../07-dossie/DOSSIE-PsiConecta-AV3.pdf).

## Como executar o DDL

```bash
mysql -u root -p < 04-persistencia/ddl/ddl-mysql.sql
```

O script cria o banco, as 20 tabelas e as restrições. **Nenhum dado real de paciente** é inserido — apenas estrutura.

## Regras de modelagem aplicadas

- **Herança:** estratégia *table-per-type* — `pessoa` → `profissional` → `psicologo` e `pessoa` → `cliente`, cada nível na sua tabela com a PK compartilhada.
- **Identidade separada:** `usuario` guarda credencial e perfil de acesso (RBAC com `perfil`, `permissao` e `perfil_permissao`), sem se confundir com `pessoa`.
- **N:N:** resolvidas por tabela associativa explícita (`perfil_permissao`).
- **Exclusão:** inativação lógica (`ativo`, `situacao`), nunca `DELETE` físico de prontuário.
- **Auditoria:** toda escrita relevante grava em `auditoria`.
- **Consentimento:** `notificacao` só é criada quando há consentimento vigente — regra do fluxo de triagem (RN-010 a RN-018), com trilha em `consentimento` e `auditoria`.

Para mudar o modelo, edite o `.puml`, regenere o `.svg`, ajuste o DDL e confira se a matriz de rastreabilidade (dossiê §11) continua sem órfãos.
