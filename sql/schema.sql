show databases;

create database if not exists ecommerce;
use ecommerce;

select database();

USE ecommerce;

DROP TABLE IF EXISTS item_pedido;
DROP TABLE IF EXISTS pedido;
DROP TABLE IF EXISTS produto;

-- 1) Produto
CREATE TABLE produto (
  id_produto INT AUTO_INCREMENT PRIMARY KEY,
  nome       VARCHAR(100) NOT NULL,
  estoque    INT NOT NULL,
  preco      DECIMAL(10,2) NOT NULL
) ENGINE=InnoDB;

-- 2) Pedido
CREATE TABLE pedido (
  id_pedido   INT AUTO_INCREMENT PRIMARY KEY,
  criado_em   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 3) Item do pedido 
CREATE TABLE item_pedido (
  id_item     INT AUTO_INCREMENT PRIMARY KEY,
  id_pedido   INT NOT NULL,
  id_produto  INT NOT NULL,
  qtd         INT NOT NULL,
  preco_unit  DECIMAL(10,2) NOT NULL,
  CONSTRAINT fk_item_pedido_pedido  FOREIGN KEY (id_pedido)  REFERENCES pedido(id_pedido),
  CONSTRAINT fk_item_pedido_produto FOREIGN KEY (id_produto) REFERENCES produto(id_produto)
) ENGINE=InnoDB;

SHOW TABLES;

