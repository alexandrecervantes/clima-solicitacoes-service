CREATE SCHEMA IF NOT EXISTS solicitacoes;
CREATE TABLE solicitacoes.perfil_solicitante (
 id UUID PRIMARY KEY, email VARCHAR(255) NOT NULL UNIQUE, nome VARCHAR(180) NOT NULL,
 documento VARCHAR(40) NOT NULL, dmc_id UUID NOT NULL, criado_em TIMESTAMPTZ NOT NULL DEFAULT now(), atualizado_em TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE solicitacoes.pedido (
 id UUID PRIMARY KEY, tipo VARCHAR(20) NOT NULL CHECK(tipo IN ('uso','instalacao')),
 solicitante_id UUID NOT NULL REFERENCES solicitacoes.perfil_solicitante(id),
 estacao_id UUID NOT NULL, data_uso DATE, hora_inicial TIME, hora_final TIME,
 item_tipo VARCHAR(20), sensor VARCHAR(50), nome_software VARCHAR(160), url_download VARCHAR(1000),
 tipo_software VARCHAR(30), objetivo_uso TEXT, variaveis_monitoradas JSONB,
 status VARCHAR(20) NOT NULL DEFAULT 'PENDENTE', justificativa_reprovacao TEXT,
 justificativa_inativacao TEXT, reserva_id UUID, data_solicitacao TIMESTAMPTZ NOT NULL DEFAULT now(),
 atualizado_em TIMESTAMPTZ NOT NULL DEFAULT now(), decidido_por VARCHAR(255), decidido_em TIMESTAMPTZ
);
CREATE TABLE solicitacoes.historico_pedido (
 id UUID PRIMARY KEY, pedido_id UUID NOT NULL REFERENCES solicitacoes.pedido(id),
 evento VARCHAR(40) NOT NULL, responsavel VARCHAR(255), descricao TEXT, ocorrido_em TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_pedido_tipo_status ON solicitacoes.pedido(tipo,status);
CREATE INDEX idx_pedido_solicitante ON solicitacoes.pedido(solicitante_id);
