USE ecommerce;

SELECT * FROM produto WHERE id_produto = 3;
CALL sp_criar_pedido(3, 999);

SELECT * FROM produto WHERE id_produto = 3;

SELECT * FROM pedido ORDER BY id_pedido DESC LIMIT 10;
SELECT * FROM item_pedido ORDER BY id_item DESC LIMIT 10;
