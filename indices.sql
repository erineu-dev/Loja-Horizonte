
-- =========================================
-- INDICES: endereco_cliente
-- =========================================

CREATE INDEX IF NOT EXISTS idx_endereco_cliente_id_cliente
ON endereco_cliente (id_cliente);


-- =========================================
-- INDICES: Venda
-- =========================================

CREATE INDEX IF NOT EXISTS idx_venda_id_cliente
ON Venda (id_cliente);

CREATE INDEX IF NOT EXISTS idx_venda_id_loja
ON Venda (id_loja);

CREATE INDEX IF NOT EXISTS idx_venda_endereco_cliente
ON Venda (id_endereco_cliente, id_cliente);


-- =========================================
-- INDICES: produto_venda
-- =========================================

CREATE INDEX IF NOT EXISTS idx_produto_venda_id_venda
ON produto_venda (id_venda);


-- =========================================
-- INDICES: produto_loja
-- =========================================

CREATE INDEX IF NOT EXISTS idx_produto_loja_id_loja
ON produto_loja (id_loja);
