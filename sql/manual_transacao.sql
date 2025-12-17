USE ecommerce;

SET autocommit = 0;

START TRANSACTION;

SELECT * FROM produto WHERE id_produto = 1;

INSERT INTO pedido () VALUES ();

SET @pedido_id = LAST_INSERT_ID();

INSERT INTO item_pedido (id_pedido, id_produto, qtd, preco_unit)
SELECT @pedido_id, id_produto, 2, preco
FROM produto
WHERE id_produto = 1;

UPDATE produto
SET estoque = estoque - 2
WHERE id_produto = 1;

SELECT * FROM produto WHERE id_produto = 1;

COMMIT;

SELECT * FROM produto WHERE id_produto = 1;

SELECT * FROM pedido ORDER BY id_pedido DESC LIMIT 5;

SELECT * FROM item_pedido ORDER BY id_item DESC LIMIT 5;

