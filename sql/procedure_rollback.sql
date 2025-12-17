USE ecommerce;

DELIMITER $$

CREATE PROCEDURE sp_criar_pedido(
    IN p_id_produto INT,
    IN p_qtd INT
)
BEGIN
    DECLARE v_erro TINYINT DEFAULT 0;

    -- Captura qualquer erro SQL
    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
        SET v_erro = 1;

    START TRANSACTION;

    -- Cria o pedido
    INSERT INTO pedido () VALUES ();
    SET @pedido_id = LAST_INSERT_ID();

    -- Insere item do pedido
    INSERT INTO item_pedido (id_pedido, id_produto, qtd, preco_unit)
    SELECT @pedido_id, id_produto, p_qtd, preco
    FROM produto
    WHERE id_produto = p_id_produto;

    -- Atualiza estoque com validação
    UPDATE produto
    SET estoque = estoque - p_qtd
    WHERE id_produto = p_id_produto
      AND estoque >= p_qtd;

    -- Se o estoque não foi atualizado, algo deu errado
    IF ROW_COUNT() = 0 THEN
        SET v_erro = 1;
    END IF;

    IF v_erro = 1 THEN
        ROLLBACK;
    ELSE
        COMMIT;
    END IF;
END$$

DELIMITER ;

USE ecommerce;

SELECT * FROM produto WHERE id_produto = 2;

CALL sp_criar_pedido(2, 1);

SELECT * FROM produto WHERE id_produto = 2;

SELECT * FROM pedido ORDER BY id_pedido DESC LIMIT 5;

SELECT * FROM item_pedido ORDER BY id_item DESC LIMIT 5;
