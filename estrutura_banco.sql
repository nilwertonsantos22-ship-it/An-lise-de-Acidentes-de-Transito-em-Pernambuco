-- =====================================================
-- PROJETO: ANALISE DE ACIDENTES DE TRANSITO EM PERNAMBUCO
-- BANCO DE DADOS: SQLITE3
-- =====================================================

PRAGMA foreign_keys = ON;

-- 1. FONTE_DE_DADOS
CREATE TABLE FONTE_DE_DADOS (
    id_fonte INTEGER PRIMARY KEY AUTOINCREMENT,
    nome_fonte VARCHAR(100) NOT NULL,
    sigla_fonte VARCHAR(10) NOT NULL,
    abrangencia VARCHAR(100)
);

-- 2. LOCALIDADE
CREATE TABLE LOCALIDADE (
    id_localidade INTEGER PRIMARY KEY AUTOINCREMENT,
    estado CHAR(2),
    municipio VARCHAR(100),
    bairro VARCHAR(100),
    via_ou_rodovia VARCHAR(100),
    quilometro NUMERIC(10,2),
    local_detalhado VARCHAR(255)
);

-- 3. CONDICAO_CLIMATICA
CREATE TABLE CONDICAO_CLIMATICA (
    id_clima INTEGER PRIMARY KEY AUTOINCREMENT,
    descricao_clima VARCHAR(100) NOT NULL UNIQUE
);

-- 4. CLASSIFICACAO_DO_ACIDENTE
CREATE TABLE CLASSIFICACAO_DO_ACIDENTE (
    id_classificacao INTEGER PRIMARY KEY AUTOINCREMENT,
    descricao_classificacao VARCHAR(100) NOT NULL,
    id_fonte INTEGER NOT NULL,
    FOREIGN KEY (id_fonte)
        REFERENCES FONTE_DE_DADOS(id_fonte),
    UNIQUE (id_fonte, descricao_classificacao)
);

-- 5. CATEGORIA_DE_PARTICIPANTE
CREATE TABLE CATEGORIA_DE_PARTICIPANTE (
    id_categoria INTEGER PRIMARY KEY AUTOINCREMENT,
    descricao_categoria VARCHAR(100) NOT NULL UNIQUE
);

-- 6. ACIDENTE
CREATE TABLE ACIDENTE (
    id_acidente INTEGER PRIMARY KEY AUTOINCREMENT,
    id_origem VARCHAR(50) NOT NULL,
    id_fonte INTEGER NOT NULL,
    id_localidade INTEGER NOT NULL,
    id_classificacao INTEGER NOT NULL,
    id_clima INTEGER,
    data_acidente TEXT,
    hora_acidente TEXT,
    tipo_acidente VARCHAR(100),
    causa_ou_natureza VARCHAR(255),
    total_veiculos INTEGER,
    total_vitimas INTEGER,
    quantidade_feridos INTEGER,
    quantidade_mortos INTEGER,
    FOREIGN KEY (id_fonte)
        REFERENCES FONTE_DE_DADOS(id_fonte),
    FOREIGN KEY (id_localidade)
        REFERENCES LOCALIDADE(id_localidade),
    FOREIGN KEY (id_classificacao)
        REFERENCES CLASSIFICACAO_DO_ACIDENTE(id_classificacao),
    FOREIGN KEY (id_clima)
        REFERENCES CONDICAO_CLIMATICA(id_clima),
    UNIQUE (id_fonte, id_origem)
);

-- 7. ENVOLVIMENTO
CREATE TABLE ENVOLVIMENTO (
    id_envolvimento INTEGER PRIMARY KEY AUTOINCREMENT,
    id_acidente INTEGER NOT NULL,
    id_categoria INTEGER NOT NULL,
    quantidade INTEGER NOT NULL CHECK (quantidade > 0),
    FOREIGN KEY (id_acidente)
        REFERENCES ACIDENTE(id_acidente),
    FOREIGN KEY (id_categoria)
        REFERENCES CATEGORIA_DE_PARTICIPANTE(id_categoria),
    UNIQUE (id_acidente, id_categoria)
);

-- INDICES
CREATE INDEX idx_acidente_fonte ON ACIDENTE(id_fonte);
CREATE INDEX idx_acidente_localidade ON ACIDENTE(id_localidade);
CREATE INDEX idx_acidente_classificacao ON ACIDENTE(id_classificacao);
CREATE INDEX idx_acidente_clima ON ACIDENTE(id_clima);
CREATE INDEX idx_envolvimento_acidente ON ENVOLVIMENTO(id_acidente);
CREATE INDEX idx_envolvimento_categoria ON ENVOLVIMENTO(id_categoria);
