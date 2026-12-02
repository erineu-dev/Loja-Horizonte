CREATE TABLE IF NOT EXISTS Cliente (
    id INTEGER PRIMARY KEY,
    Nome TEXT NOT NULL,
    CPF TEXT UNIQUE NOT NULL,
    Email TEXT NOT NULL,
    Data_Nascimento DATE NOT NULL,
    criado_em DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS Loja (
    id INTEGER PRIMARY KEY,
    tipo TEXT NOT NULL,
    Nome TEXT NOT NULL,
    Logradouro TEXT,
    Bairro TEXT,
    Cidade TEXT,
    Estado TEXT,
    Numero TEXT,
    CEP TEXT,
    Email TEXT,
    criado_em DATETIME DEFAULT CURRENT_TIMESTAMP,

    CHECK ( tipo IN ('digital', 'fisica') AND (
        tipo = 'digital'
        OR (
                tipo = 'fisica'
                AND Logradouro IS NOT NULL
                AND Bairro IS NOT NULL
                AND Cidade IS NOT NULL
                AND Estado IS NOT NULL
                AND Numero IS NOT NULL
                AND CEP IS NOT NULL
    )
    )),
    CHECK (
        (
            Logradouro IS NULL
            AND Bairro IS NULL
            AND Cidade IS NULL
            AND Estado IS NULL
            AND Numero IS NULL
            AND CEP IS NULL
        )
        OR
        (
            Logradouro IS NOT NULL
            AND Bairro IS NOT NULL
            AND Cidade IS NOT NULL
            AND Estado IS NOT NULL
            AND Numero IS NOT NULL
            AND CEP IS NOT NULL
        )
    )
    
);

CREATE TABLE IF NOT EXISTS Produto (
    id INTEGER PRIMARY KEY,
    Nome TEXT NOT NULL,
    Categoria TEXT NOT NULL,
    valor_atual NUMERIC NOT NULL CHECK (valor_atual >= 0),
    criado_em DATETIME DEFAULT CURRENT_TIMESTAMP
);

    CREATE TABLE IF NOT EXISTS endereco_cliente (
    id INTEGER PRIMARY KEY,
    id_cliente INTEGER NOT NULL,
    identificacao TEXT NOT NULL,
    Logradouro TEXT NOT NULL,
    Complemento TEXT,
    Bairro TEXT NOT NULL,
    Cidade TEXT NOT NULL,
    Estado TEXT NOT NULL,
    Numero TEXT NOT NULL,
    CEP TEXT NOT NULL,
    endereco_padrao INTEGER NOT NULL DEFAULT 0
        CHECK (endereco_padrao IN (0, 1)),
    ativo INTEGER NOT NULL DEFAULT 1
        CHECK (ativo IN (0, 1)),
    criado_em DATETIME DEFAULT CURRENT_TIMESTAMP,

    UNIQUE (id, id_cliente),

    FOREIGN KEY (id_cliente) REFERENCES Cliente(id)
);

CREATE TABLE IF NOT EXISTS Venda (
    id INTEGER PRIMARY KEY,
    id_cliente INTEGER NOT NULL,
    id_loja INTEGER NOT NULL,
    status TEXT NOT NULL default 'pendente'
    CHECK (status IN ('pendente', 'concluida', 'cancelada')),
    data_venda DATE NOT NULL,
    valor_total NUMERIC NOT NULL CHECK (valor_total >= 0),
    criado_em DATETIME DEFAULT CURRENT_TIMESTAMP,
    id_endereco_cliente INTEGER,
    endereco_entrega_logradouro TEXT,
    endereco_entrega_complemento TEXT,
    endereco_entrega_bairro TEXT,
    endereco_entrega_cidade TEXT,
    endereco_entrega_estado TEXT,
    endereco_entrega_numero TEXT,
    endereco_entrega_cep TEXT,

    CHECK (
    id_endereco_cliente IS NULL
    OR endereco_entrega_logradouro IS NOT NULL
    ),
    CHECK(
        (
            Endereco_entrega_logradouro IS NULL
            AND Endereco_entrega_complemento IS NULL
            AND Endereco_entrega_bairro IS NULL
            AND Endereco_entrega_cidade IS NULL
            AND Endereco_entrega_estado IS NULL
            AND Endereco_entrega_numero IS NULL
            AND Endereco_entrega_cep IS NULL
        ) 
        OR
        (
            Endereco_entrega_logradouro IS NOT NULL
            AND Endereco_entrega_bairro IS NOT NULL
            AND Endereco_entrega_cidade IS NOT NULL
            AND Endereco_entrega_estado IS NOT NULL
            AND Endereco_entrega_numero IS NOT NULL
            AND Endereco_entrega_cep IS NOT NULL
        )
    ),

    FOREIGN KEY (id_cliente) REFERENCES Cliente(id),
    FOREIGN KEY (id_loja) REFERENCES Loja(id),
    FOREIGN KEY (id_endereco_cliente, id_cliente)
    REFERENCES endereco_cliente(id, id_cliente)
);

    CREATE TABLE IF NOT EXISTS produto_venda (
    id_produto INTEGER NOT NULL,
    id_venda INTEGER NOT NULL,
    quantidade INTEGER NOT NULL CHECK (quantidade > 0),
    valor_unitario NUMERIC NOT NULL CHECK (valor_unitario >= 0),
    criado_em DATETIME DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (id_produto, id_venda),

    FOREIGN KEY (id_produto) REFERENCES Produto(id),
    FOREIGN KEY (id_venda) REFERENCES Venda(id)
);

        CREATE TABLE IF NOT EXISTS produto_loja (
    id_produto INTEGER NOT NULL,
    id_loja INTEGER NOT NULL,
    quantidade INTEGER NOT NULL CHECK (quantidade >= 0),
    criado_em DATETIME DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (id_produto, id_loja),

    FOREIGN KEY (id_produto) REFERENCES Produto(id),
    FOREIGN KEY (id_loja) REFERENCES Loja(id)
);