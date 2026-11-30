-- Criação das Tabelas do Projeto Baja (DDL)

CREATE TABLE SUBSISTEMAS (
    id_subsistemas SERIAL PRIMARY KEY,
    nome_pasta VARCHAR(50) NOT NULL,
    descricao TEXT
);

CREATE TABLE MEMBRO (
    id_membro SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    ra VARCHAR(20) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    cargo VARCHAR(30) NOT NULL,
    status_ativo BOOLEAN DEFAULT TRUE,
    certificado_liberado BOOLEAN DEFAULT FALSE,
    data_entrada DATE NOT NULL,
    data_saida DATE,
    id_subsistemas INT REFERENCES SUBSISTEMAS(id_subsistemas)
);

CREATE TABLE TAREFA_GANTT (
    id_tarefa SERIAL PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    descricao TEXT,
    data_inicio_prevista DATE,
    data_fim_prevista DATE,
    data_conclusao_real DATE,
    status VARCHAR(30) DEFAULT 'Pendente',
    id_subsistemas INT REFERENCES SUBSISTEMAS(id_subsistemas),
    id_responsavel INT REFERENCES MEMBRO(id_membro)
);

CREATE TABLE DOCUMENTO_TECNICO (
    id_documento SERIAL PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    tipo_documento VARCHAR(50) NOT NULL,
    resumo_conteudo TEXT,
    caminho_ou_link VARCHAR(255),
    versao VARCHAR(10) DEFAULT '1.0',
    data_publicacao DATE DEFAULT CURRENT_DATE,
    id_autor INT REFERENCES MEMBRO(id_membro),
    id_subsistemas INT REFERENCES SUBSISTEMAS(id_subsistemas)
);

-- Tabela Associativa para a Regra de Negócio (Vínculo obrigatório de documento para concluir tarefa)
CREATE TABLE TAREFA_DOCUMENTO (
    id_tarefa INT REFERENCES TAREFA_GANTT(id_tarefa) ON DELETE CASCADE,
    id_documento INT REFERENCES DOCUMENTO_TECNICO(id_documento) ON DELETE CASCADE,
    data_vinculo DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (id_tarefa, id_documento)
);

CREATE TABLE TRANSICAO (
    id_transicao SERIAL PRIMARY KEY,
    data_solicitacao DATE DEFAULT CURRENT_DATE,
    resumo_transicao TEXT,
    status_aprovacao VARCHAR(30) DEFAULT 'Pendente',
    data_validacao DATE,
    id_membro_saindo INT REFERENCES MEMBRO(id_membro),
    id_membro_sucessor INT REFERENCES MEMBRO(id_membro),
    id_avaliador INT REFERENCES MEMBRO(id_membro)
);
