CREATE DATABASE	db_cimedB2B
CHARACTER SET utf8mb4
COLLATE utf8mb4_general_ci;

USE db_cimedB2B;

CREATE TABLE cidade (
    id_cidade INTEGER AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    estado VARCHAR(50) NOT NULL,
    CONSTRAINT uq_cidade UNIQUE (nome, estado)
) AUTO_INCREMENT = 1;

CREATE TABLE produto (
    id_produto INTEGER AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    marca VARCHAR(50) NOT NULL
) AUTO_INCREMENT = 1;

CREATE TABLE farmacia (
    id_farmacia INTEGER AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    CNPJ VARCHAR(20) NOT NULL UNIQUE,
    id_cidade INTEGER NOT NULL,
    FOREIGN KEY (id_cidade) REFERENCES cidade(id_cidade)
) AUTO_INCREMENT = 1;

CREATE TABLE variacao (
    id_variacao INTEGER AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(50) NOT NULL,
    valor VARCHAR(50) NOT NULL,
    id_produto INTEGER NOT NULL,
    FOREIGN KEY (id_produto) REFERENCES produto(id_produto)
) AUTO_INCREMENT = 1;

CREATE TABLE venda (
    id_venda INTEGER AUTO_INCREMENT PRIMARY KEY,
    data DATE NOT NULL,
    id_farmacia INTEGER NOT NULL,
    FOREIGN KEY (id_farmacia) REFERENCES farmacia(id_farmacia)
) AUTO_INCREMENT = 1;

CREATE TABLE item_venda (
    id_item INTEGER AUTO_INCREMENT PRIMARY KEY,
    quantidade INTEGER NOT NULL,
    valor_unitario DECIMAL(10,2) NOT NULL,
    id_variacao INTEGER NOT NULL,
    id_venda INTEGER NOT NULL,
    FOREIGN KEY (id_variacao) REFERENCES variacao(id_variacao),
    FOREIGN KEY (id_venda) REFERENCES venda(id_venda)
) AUTO_INCREMENT = 1;

INSERT INTO cidade (id_cidade, nome, estado)
VALUES
(1, 'Taguatinga', 'DF'),
(2, 'Ceilândia', 'DF'),
(3, 'Águas Clareas', 'DF');

INSERT INTO farmacia (id_farmacia, nome, CNPJ, id_cidade) 
VALUES
(1, 'A Pharmacêutica', '12345678000101', 2),
(2, 'A Fórmula', '12345678000102', 1),
(3, 'A Essência', '12345678000103', 3),
(4, '510 Farma', '12345678000104', 1);

INSERT INTO produto (id_produto, nome, categoria, marca) VALUES
(1, 'Creme Dental Super', 'Higiene Bucal', 'Cimed'),
(2, 'Antitranspirante Super', 'Higiene Pessoal', 'Cimed');

INSERT INTO variacao (id_variacao, tipo, valor, id_produto) VALUES
-- Creme dental
(1, 'tamanho', '90g', 1),
(2, 'tamanho', '120g', 1),

-- Antitranspirante (cheiros)
(3, 'fragrancia', 'Fresh', 2),
(4, 'fragrancia', 'Sport', 2),
(5, 'fragrancia', 'Original', 2),
(6, 'fragrancia', 'Sensitive', 2);

INSERT INTO venda (id_venda, data, id_farmacia) VALUES
(1, '2025-02-01', 1),
(2, '2025-02-02', 2),
(3, '2025-02-03', 3),
(4, '2025-02-04', 4);

INSERT INTO item_venda (id_item, quantidade, valor_unitario, id_variacao, id_venda) VALUES
(1, 10, 5.90, 1, 1),
(2, 8, 6.90, 2, 1),

(3, 15, 8.50, 3, 2),
(4, 12, 8.50, 4, 2),

(5, 20, 5.90, 1, 3),
(6, 18, 8.50, 5, 3),

(7, 25, 6.90, 2, 4),
(8, 22, 8.50, 6, 4);

SELECT 
    c.nome AS cidade,
    p.nome AS produto,
    SUM(iv.quantidade) AS total_vendido
FROM item_venda iv
JOIN variacao v ON iv.id_variacao = v.id_variacao
JOIN produto p ON v.id_produto = p.id_produto
JOIN venda ve ON iv.id_venda = ve.id_venda
JOIN farmacia f ON ve.id_farmacia = f.id_farmacia
JOIN cidade c ON f.id_cidade = c.id_cidade
GROUP BY c.nome, p.nome
ORDER BY total_vendido DESC;

SELECT 
    DATE_FORMAT(ve.data, '%d/%m/%Y') AS data_venda,
    SUM(iv.quantidade) AS total_vendido
FROM item_venda iv
JOIN variacao v ON iv.id_variacao = v.id_variacao
JOIN produto p ON v.id_produto = p.id_produto
JOIN venda ve ON iv.id_venda = ve.id_venda
JOIN farmacia f ON ve.id_farmacia = f.id_farmacia
JOIN cidade c ON f.id_cidade = c.id_cidade
GROUP BY DATE_FORMAT(ve.data, '%d/%m/%Y')
ORDER BY ve.data;
    