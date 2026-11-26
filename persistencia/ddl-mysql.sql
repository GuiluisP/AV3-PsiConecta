-- =====================================================================
-- PsiConecta — DDL MySQL 8 (InnoDB)
-- AV3 — Modelagem Orientada a Objetos
-- Dados reais de pacientes são PROIBIDOS. Todos os exemplos são fictícios.
-- Normas: RN-001..RN-018 / RNF-001..RNF-012
-- =====================================================================

CREATE DATABASE IF NOT EXISTS psiconecta
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;
USE psiconecta;

-- ---------------------------------------------------------------------
-- 1. Identidade e acesso
-- ---------------------------------------------------------------------
CREATE TABLE perfil (
  id          BIGINT       NOT NULL AUTO_INCREMENT,
  nome        VARCHAR(80)  NOT NULL,
  descricao   VARCHAR(255) NULL,
  criado_em   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_perfil_nome (nome)
) ENGINE=InnoDB COMMENT='Conjunto de permissões atribuído a usuários (RBAC)';

CREATE TABLE permissao (
  id          BIGINT       NOT NULL AUTO_INCREMENT,
  codigo      VARCHAR(80)  NOT NULL COMMENT 'Ex.: AGENDA.CRIAR, TRIAGEM.REGISTRAR',
  descricao   VARCHAR(255) NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_permissao_codigo (codigo)
) ENGINE=InnoDB COMMENT='Direito elementar por operação/módulo';

CREATE TABLE perfil_permissao (
  perfil_id     BIGINT NOT NULL,
  permissao_id  BIGINT NOT NULL,
  PRIMARY KEY (perfil_id, permissao_id),
  KEY idx_pp_permissao (permissao_id),
  CONSTRAINT fk_pp_perfil FOREIGN KEY (perfil_id)
    REFERENCES perfil (id) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_pp_permissao FOREIGN KEY (permissao_id)
    REFERENCES permissao (id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Associação N:N Perfil <-> Permissao (RN-003)';

CREATE TABLE usuario (
  id               BIGINT       NOT NULL AUTO_INCREMENT,
  perfil_id        BIGINT       NOT NULL,
  email            VARCHAR(255) NOT NULL,
  senha_hash       VARCHAR(255) NOT NULL COMMENT 'Argon2id/bcrypt com salt - NUNCA texto puro (RNF-001)',
  tentativas_login INT          NOT NULL DEFAULT 0,
  ativo            BOOLEAN      NOT NULL DEFAULT TRUE,
  bloqueado        BOOLEAN      NOT NULL DEFAULT FALSE,
  criado_em        DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  atualizado_em    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_usuario_email (email),
  KEY idx_usuario_perfil (perfil_id),
  CONSTRAINT chk_usuario_tentativas CHECK (tentativas_login BETWEEN 0 AND 3),
  CONSTRAINT fk_usuario_perfil FOREIGN KEY (perfil_id)
    REFERENCES perfil (id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Identidade, credencial e estado da conta (RN-001, RN-002)';

-- ---------------------------------------------------------------------
-- 2. Pessoas, profissionais e clientes (estratégia TPT - ver capítulo 8)
-- ---------------------------------------------------------------------
CREATE TABLE area_atuacao (
  id     BIGINT      NOT NULL AUTO_INCREMENT,
  nome   VARCHAR(100) NOT NULL,
  codigo VARCHAR(20)  NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_area_nome (nome),
  UNIQUE KEY uq_area_codigo (codigo)
) ENGINE=InnoDB COMMENT='Clínica, organizacional, escolar, hospitalar, social, jurídica, esportiva, outra';

CREATE TABLE pessoa (
  id             BIGINT       NOT NULL AUTO_INCREMENT,
  nome           VARCHAR(150) NOT NULL,
  codigo_externo VARCHAR(60)  NULL COMMENT 'Código administrativo fictício',
  tipo           ENUM('PROFISSIONAL','CLIENTE') NOT NULL,
  criado_em      DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_pessoa_tipo (tipo)
) ENGINE=InnoDB COMMENT='Supertipo de Profissional e Cliente';

CREATE TABLE profissional (
  id                   BIGINT      NOT NULL,
  area_atuacao_id      BIGINT      NOT NULL,
  registro_profissional VARCHAR(30) NOT NULL COMMENT 'CRP fictício nas amostras',
  ativo                BOOLEAN     NOT NULL DEFAULT TRUE,
  PRIMARY KEY (id),
  UNIQUE KEY uq_prof_registro (registro_profissional),
  KEY idx_prof_area (area_atuacao_id),
  CONSTRAINT fk_prof_pessoa FOREIGN KEY (id)
    REFERENCES pessoa (id) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_prof_area FOREIGN KEY (area_atuacao_id)
    REFERENCES area_atuacao (id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Especialização de Pessoa (RN-004)';

CREATE TABLE psicologo (
  id            BIGINT      NOT NULL,
  especialidades VARCHAR(255) NULL,
  carga_horaria INT          NULL,
  modalidade    VARCHAR(40) NULL,
  PRIMARY KEY (id),
  CONSTRAINT fk_psi_prof FOREIGN KEY (id)
    REFERENCES profissional (id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Especialização de Profissional';

CREATE TABLE cliente (
  id       BIGINT NOT NULL,
  situacao ENUM('ATIVO','INATIVO','SUSPENSO') NOT NULL DEFAULT 'ATIVO',
  PRIMARY KEY (id),
  KEY idx_cliente_situacao (situacao),
  CONSTRAINT fk_cli_pessoa FOREIGN KEY (id)
    REFERENCES pessoa (id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Cadastro administrativo do cliente/paciente (RN-010)';

-- ---------------------------------------------------------------------
-- 3. Vínculos e agenda
-- ---------------------------------------------------------------------
CREATE TABLE vinculo (
  id            BIGINT NOT NULL AUTO_INCREMENT,
  psicologo_id  BIGINT NOT NULL,
  cliente_id    BIGINT NOT NULL,
  inicio        DATE   NOT NULL,
  fim           DATE   NULL,
  situacao      ENUM('ATIVO','ENCERRADO') NOT NULL DEFAULT 'ATIVO',
  ativo_virtual TINYINT GENERATED ALWAYS AS
    (CASE WHEN situacao = 'ATIVO' THEN 1 ELSE NULL END) STORED,
  PRIMARY KEY (id),
  UNIQUE KEY uq_vinculo_ids (id, psicologo_id, cliente_id),
  UNIQUE KEY uq_cliente_ativo (cliente_id, ativo_virtual) COMMENT 'RN-005: no máximo 1 vínculo ativo por cliente',
  KEY idx_vinculo_psi (psicologo_id),
  CONSTRAINT chk_vinculo_periodo CHECK (fim IS NULL OR fim >= inicio),
  CONSTRAINT fk_vinculo_psi FOREIGN KEY (psicologo_id)
    REFERENCES psicologo (id) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_vinculo_cli FOREIGN KEY (cliente_id)
    REFERENCES cliente (id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Classe de associação Psicologo <-> Cliente';

CREATE TABLE disponibilidade (
  id           BIGINT  NOT NULL AUTO_INCREMENT,
  psicologo_id BIGINT  NOT NULL,
  dia_semana   TINYINT NULL COMMENT '1=seg ... 7=dom; NULL quando pontual',
  hora_inicio  TIME    NOT NULL,
  hora_fim     TIME    NOT NULL,
  recorrente   BOOLEAN NOT NULL DEFAULT TRUE,
  vigente_ate  DATE    NULL,
  PRIMARY KEY (id),
  KEY idx_disp_psi_dia (psicologo_id, dia_semana),
  CONSTRAINT chk_disp_horario CHECK (hora_fim > hora_inicio),
  CONSTRAINT fk_disp_psi FOREIGN KEY (psicologo_id)
    REFERENCES psicologo (id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Janelas oferecidas pelo psicólogo (RF-007)';

CREATE TABLE agendamento (
  id                 BIGINT   NOT NULL AUTO_INCREMENT,
  vinculo_id         BIGINT   NOT NULL,
  psicologo_id       BIGINT   NOT NULL COMMENT 'Desnormalização controlada para índice (RNF-004)',
  cliente_id         BIGINT   NOT NULL COMMENT 'Desnormalização controlada para índice',
  disponibilidade_id BIGINT   NULL,
  inicio             DATETIME NOT NULL,
  fim                DATETIME NOT NULL,
  situacao           ENUM('AGENDADO','CONFIRMADO','REALIZADO','CANCELADO','CANCELAMENTO_TARDIO','FALTA')
                     NOT NULL DEFAULT 'AGENDADO',
  motivo_cancelamento VARCHAR(255) NULL,
  origem             VARCHAR(40) NULL COMMENT 'WEB, MOBILE, ATENDENTE',
  criado_em          DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_ag_disponibilidade_inicio (disponibilidade_id, inicio),
  KEY idx_ag_psi_inicio (psicologo_id, inicio) COMMENT 'p95 < 500 ms (RNF-004)',
  KEY idx_ag_vinculo (vinculo_id),
  KEY idx_ag_cliente (cliente_id),
  CONSTRAINT chk_ag_periodo CHECK (fim > inicio),
  CONSTRAINT fk_ag_vinculo_ids FOREIGN KEY (vinculo_id, psicologo_id, cliente_id)
    REFERENCES vinculo (id, psicologo_id, cliente_id) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_ag_disp FOREIGN KEY (disponibilidade_id)
    REFERENCES disponibilidade (id) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Reserva de horário com ciclo de vida (RN-006..RN-008)';

-- ---------------------------------------------------------------------
-- 4. Atendimento conceitual (sem dados clínicos reais)
-- ---------------------------------------------------------------------
CREATE TABLE atendimento (
  id                BIGINT NOT NULL AUTO_INCREMENT,
  agendamento_id    BIGINT NOT NULL,
  resumo_conceitual TEXT   NULL COMMENT 'Somente descrição conceitual (RN-010)',
  situacao          ENUM('RASCUNHO','FINALIZADO','ARQUIVADO') NOT NULL DEFAULT 'RASCUNHO',
  iniciado_em       DATETIME NULL,
  finalizado_em     DATETIME NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_atend_agendamento (agendamento_id),
  CONSTRAINT fk_atend_ag FOREIGN KEY (agendamento_id)
    REFERENCES agendamento (id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Registro conceitual da sessão (RN-009)';

CREATE TABLE registro_evolucao (
  id                  BIGINT NOT NULL AUTO_INCREMENT,
  atendimento_id      BIGINT NOT NULL,
  descricao_conceitual TEXT  NOT NULL COMMENT 'Nenhum dado identificável de paciente',
  criado_em           DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_evol_atend (atendimento_id),
  CONSTRAINT fk_evol_atend FOREIGN KEY (atendimento_id)
    REFERENCES atendimento (id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Composição: evolução não existe sem atendimento';

-- ---------------------------------------------------------------------
-- 5. Inovação — triagem de risco com consentimento
-- ---------------------------------------------------------------------
CREATE TABLE triagem_risco (
  id                  BIGINT NOT NULL AUTO_INCREMENT,
  atendimento_id      BIGINT NOT NULL,
  sinais              JSON   NOT NULL COMMENT 'Categorias, nunca texto clínico livre identificável',
  descricao_conceitual TEXT  NULL,
  nivel               ENUM('BAIXO','MODERADO','ALTO') NOT NULL,
  situacao            ENUM('ABERTA','PLANO_DEFINIDO','ENCAMINHADA','ENCERRADA') NOT NULL DEFAULT 'ABERTA',
  regra_versao        VARCHAR(20) NOT NULL DEFAULT 'RN-011-v1.0',
  criado_em           DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_triagem_atend (atendimento_id),
  KEY idx_triagem_nivel (nivel, criado_em),
  CONSTRAINT fk_triagem_atend FOREIGN KEY (atendimento_id)
    REFERENCES atendimento (id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Triagem de risco estruturada (RN-011)';

CREATE TABLE plano_seguranca (
  id                  BIGINT NOT NULL AUTO_INCREMENT,
  triagem_id          BIGINT NOT NULL,
  medidas             JSON   NOT NULL,
  contatos_autorizados JSON  NULL,
  ativo               BOOLEAN NOT NULL DEFAULT TRUE,
  revisado_em         DATETIME NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_plano_triagem (triagem_id),
  CONSTRAINT fk_plano_triagem FOREIGN KEY (triagem_id)
    REFERENCES triagem_risco (id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Composição: plano pertence à triagem (RF-012)';

CREATE TABLE consentimento (
  id           BIGINT NOT NULL AUTO_INCREMENT,
  cliente_id   BIGINT NOT NULL,
  tipo         ENUM('COMPARTILHAMENTO_RISCO','NOTIFICACAO','TELEATENDIMENTO') NOT NULL,
  ativo        BOOLEAN NOT NULL DEFAULT FALSE,
  concedido_em DATETIME NULL,
  revogado_em  DATETIME NULL,
  versao_termo VARCHAR(20) NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_consentimento_cliente_tipo (cliente_id, tipo),
  CONSTRAINT chk_consentimento_data CHECK (
    (ativo = TRUE AND concedido_em IS NOT NULL) OR (ativo = FALSE)
  ),
  CONSTRAINT fk_consentimento_cliente FOREIGN KEY (cliente_id)
    REFERENCES cliente (id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Consentimento versionado e revogável (RN-012, RN-018)';

CREATE TABLE notificacao (
  id          BIGINT NOT NULL AUTO_INCREMENT,
  triagem_id  BIGINT NULL,
  destinatario VARCHAR(255) NOT NULL COMMENT 'Destinatário autorizado',
  canal       ENUM('EMAIL','SMS','PUSH') NOT NULL,
  conteudo    TEXT NOT NULL COMMENT 'Texto sem dado clínico identificável',
  situacao    ENUM('PENDENTE','ENVIADA','FALHA') NOT NULL DEFAULT 'PENDENTE',
  tentativas  INT NOT NULL DEFAULT 0,
  criado_em   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_not_triagem (triagem_id),
  KEY idx_not_situacao (situacao),
  CONSTRAINT chk_not_tentativas CHECK (tentativas >= 0 AND tentativas <= 5),
  CONSTRAINT fk_not_triagem FOREIGN KEY (triagem_id)
    REFERENCES triagem_risco (id) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Entrega controlada com falha e reagendamento (RF-014)';

CREATE TABLE documento (
  id         BIGINT NOT NULL AUTO_INCREMENT,
  cliente_id BIGINT NOT NULL,
  titulo     VARCHAR(150) NOT NULL,
  tipo       VARCHAR(60) NULL,
  uri        VARCHAR(512) NOT NULL COMMENT 'Referência para objeto cifrado (RNF-008)',
  criado_em  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_doc_cliente (cliente_id),
  CONSTRAINT fk_doc_cliente FOREIGN KEY (cliente_id)
    REFERENCES cliente (id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Documento administrativo sem conteúdo clínico real (RN-016)';

-- ---------------------------------------------------------------------
-- 6. Auditoria (append-only)
-- ---------------------------------------------------------------------
CREATE TABLE auditoria (
  id            BIGINT NOT NULL AUTO_INCREMENT,
  ator_id       BIGINT NULL,
  acao          VARCHAR(80) NOT NULL,
  entidade      VARCHAR(80) NOT NULL,
  entidade_id   BIGINT NULL,
  detalhes      JSON NULL COMMENT 'Dados mascarados: sem senha, sem código de cliente completo (RNF-009)',
  ip_mascarado  VARCHAR(64) NULL,
  criado_em     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_audit_ator_acao (ator_id, acao, criado_em),
  KEY idx_audit_entidade (entidade, entidade_id),
  CONSTRAINT fk_audit_ator FOREIGN KEY (ator_id)
    REFERENCES usuario (id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Trilha imutável por 5 anos (RNF-003, RN-013)';

-- =====================================================================
-- Observações operacionais (não executáveis como DDL):
-- 1) A conta da aplicação deve ter apenas SELECT/INSERT em auditoria.
--    UPDATE/DELETE devem ser revogados:
--      REVOKE UPDATE, DELETE ON psiconecta.auditoria FROM 'app_user'@'%';
-- 2) Política de retenção: 5 anos (RNF-003), com exportação antes da purga.
-- 3) Nenhum dado real de paciente deve ser inserido em qualquer tabela.
-- 4) A criptografia em repouso de documento é feita no armazenamento de
--    objetos; a coluna uri guarda apenas a referência cifrada.
-- =====================================================================
