
-- =====================================================
-- TRIGGER: Validar endereço ativo ao criar uma venda
-- Tabela: Venda
-- Evento: BEFORE INSERT
-- =====================================================

-- Cria a trigger caso ela ainda não exista.
CREATE TRIGGER IF NOT EXISTS trg_venda_endereco_ativo_insert

-- Define que a validação acontece antes de inserir uma venda.
BEFORE INSERT ON Venda

-- Executa a trigger para cada registro que será inserido.
FOR EACH ROW

-- A validação só acontece quando a venda informa um endereço.
WHEN NEW.id_endereco_cliente IS NOT NULL

-- Verifica se NÃO existe um endereço que atenda
-- simultaneamente aos três critérios:
-- 1. Possui o mesmo ID informado na venda.
-- 2. Pertence ao mesmo cliente da venda.
-- 3. Está ativo (ativo = 1).
AND NOT EXISTS (
    SELECT 1
    FROM endereco_cliente
    WHERE id = NEW.id_endereco_cliente
      AND id_cliente = NEW.id_cliente
      AND ativo = 1
)

-- Se nenhum endereço válido for encontrado,
-- cancela a inserção da venda e apresenta uma mensagem.
BEGIN
    SELECT RAISE(
        ABORT,
        'O endereco informado esta inativo ou nao pertence ao cliente.'
    );
END;


-- =====================================================
-- TRIGGER: Validar endereço ativo ao atualizar uma venda
-- Tabela: Venda
-- Evento: BEFORE UPDATE
-- =====================================================

-- Cria a trigger caso ela ainda não exista.
CREATE TRIGGER IF NOT EXISTS trg_venda_endereco_ativo_update

-- Define que a validação acontece antes de atualizar uma venda.
BEFORE UPDATE ON Venda

-- Executa a trigger para cada registro atualizado.
FOR EACH ROW

-- A validação só acontece quando a venda informa um endereço.
WHEN NEW.id_endereco_cliente IS NOT NULL

-- Verifica se NÃO existe um endereço que atenda
-- simultaneamente aos três critérios:
-- 1. Possui o mesmo ID informado na venda.
-- 2. Pertence ao mesmo cliente da venda.
-- 3. Está ativo (ativo = 1).
AND NOT EXISTS (
    SELECT 1
    FROM endereco_cliente
    WHERE id = NEW.id_endereco_cliente
      AND id_cliente = NEW.id_cliente
      AND ativo = 1
)

-- Se nenhum endereço válido for encontrado,
-- cancela a atualização e apresenta uma mensagem.
BEGIN
    SELECT RAISE(
        ABORT,
        'O endereco informado esta inativo ou nao pertence ao cliente.'
    );
END;
