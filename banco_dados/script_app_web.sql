-- =====================================================================
-- PDS 3º Ano A e B - 2026  |  Banco: pds_app_web
-- Parte 1: processos (script original do professor)
-- Parte 2: veiculos  (atividade do CRUD de veículos)
-- =====================================================================

CREATE DATABASE IF NOT EXISTS pds_app_web
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE pds_app_web;

-- =====================================================================
-- PARTE 1 - PROCESSOS (do professor)
-- =====================================================================
CREATE TABLE IF NOT EXISTS processos (
    id_pro          INT           NOT NULL AUTO_INCREMENT,
    numero_pro      VARCHAR(200)  NOT NULL,
    data_pro        DATE          NOT NULL,
    interessado_pro VARCHAR(200)  NOT NULL,
    assunto_pro     VARCHAR(300)  NOT NULL,
    descricao_pro   TEXT          NULL,
    situacao_pro    VARCHAR(50)   NOT NULL DEFAULT 'Aberto',
    created_at      TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id_pro)
);

INSERT INTO processos
    (numero_pro, data_pro, interessado_pro, assunto_pro, descricao_pro, situacao_pro)
VALUES
    ('PROC-2026-001', '2026-01-10', 'Joao da Silva', 'Solicitacao de licenca', 'Pedido de licenca para funcionamento comercial.', 'Aberto'),
    ('PROC-2026-002', '2026-01-18', 'Maria Oliveira', 'Regularizacao cadastral', 'Atualizacao dos dados cadastrais da interessada.', 'Em analise'),
    ('PROC-2026-003', '2026-02-03', 'Empresa Alfa Ltda.', 'Renovacao de alvara', 'Solicitacao de renovacao do alvara de funcionamento.', 'Concluido'),
    ('PROC-2026-004', '2026-02-15', 'Carlos Pereira', 'Recurso administrativo', 'Recurso referente a decisao administrativa anterior.', 'Pendente'),
    ('PROC-2026-005', '2026-03-01', 'Associacao Comunitaria Esperanca', 'Solicitacao de apoio', 'Pedido de apoio para realizacao de evento comunitario.', 'Aberto'),
    ('PROC-2026-006', '2026-03-12', 'Ana Souza', 'Emissao de certidao', 'Solicitacao de emissao de certidao negativa.', 'Concluido'),
    ('PROC-2026-007', '2026-04-05', 'Construtora Horizonte S.A.', 'Aprovacao de projeto', 'Analise e aprovacao de projeto de construcao civil.', 'Em analise'),
    ('PROC-2026-008', '2026-04-20', 'Pedro Almeida', 'Denuncia administrativa', 'Registro de denuncia sobre irregularidade em estabelecimento.', 'Aberto'),
    ('PROC-2026-009', '2026-05-08', 'Instituto Novo Futuro', 'Convenio institucional', NULL, 'Pendente'),
    ('PROC-2026-010', '2026-05-25', 'Comercio Central Ltda.', 'Baixa de inscricao', 'Solicitacao de encerramento e baixa da inscricao municipal.', 'Arquivado');


-- =====================================================================
-- PARTE 2 - VEICULOS  (rode só esta parte se você já tem o banco criado)
-- ATENÇÃO: execute no cliente do MySQL (Workbench, DBeaver, HeidiSQL...),
-- NUNCA no editor SQL do Visual Studio (que conecta no SQL Server).
-- Colunas no padrão do projeto: campo_vei
-- =====================================================================
DROP TABLE IF EXISTS veiculos;

CREATE TABLE veiculos (
    id_vei            INT            NOT NULL AUTO_INCREMENT,
    placa_vei         VARCHAR(10)    NOT NULL,
    marca_vei         VARCHAR(100)   NOT NULL,
    modelo_vei        VARCHAR(100)   NOT NULL,
    ano_vei           INT            NOT NULL,
    cor_vei           VARCHAR(50)    NOT NULL,
    combustivel_vei   VARCHAR(30)    NOT NULL,
    quilometragem_vei INT            NOT NULL DEFAULT 0,
    valor_vei         DECIMAL(12,2)  NOT NULL,
    PRIMARY KEY (id_vei),
    UNIQUE KEY uq_veiculos_placa (placa_vei)
);

INSERT INTO veiculos
    (placa_vei, marca_vei, modelo_vei, ano_vei, cor_vei, combustivel_vei, quilometragem_vei, valor_vei)
VALUES
    ('ABC1D23', 'Fiat',       'Argo',    2022, 'Branco',   'Flex',     35000,  65000.00),
    ('DEF4G56', 'Chevrolet',  'Onix',    2021, 'Prata',    'Flex',     42000,  62000.00),
    ('GHI7J89', 'Toyota',     'Corolla', 2023, 'Preto',    'Flex',     18000, 135000.00),
    ('JKL1M23', 'Volkswagen', 'Polo',    2020, 'Vermelho', 'Flex',     57000,  59000.00),
    ('MNO4P56', 'Honda',      'Civic',   2019, 'Cinza',    'Gasolina', 68000,  98000.00),
    ('QRS7T89', 'Toyota',     'Hilux',   2022, 'Prata',    'Diesel',   46000, 239900.00),
    ('UVW1X23', 'BYD',        'Dolphin', 2024, 'Branco',   'Elétrico',  8000, 149800.00);
