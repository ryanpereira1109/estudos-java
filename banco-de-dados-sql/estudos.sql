CREATE DATABASE estudos_sql;


USE estudos_sql;


CREATE TABLE cartao_fidelidade (
    id INT AUTO_INCREMENT PRIMARY KEY,
    codigo VARCHAR(20) NOT NULL UNIQUE
);


CREATE TABLE cliente (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    cartao_fidelidade_id INT NULL UNIQUE,
    indicado_por_id INT NULL,

    CONSTRAINT fk_cliente_cartao
        FOREIGN KEY (cartao_fidelidade_id) REFERENCES cartao_fidelidade(id),
    CONSTRAINT fk_cliente_indicado_por
        FOREIGN KEY (indicado_por_id) REFERENCES cliente(id)
        ON DELETE SET NULL
);


CREATE TABLE pedido (
    id INT AUTO_INCREMENT PRIMARY KEY,
    data_pedido DATE NOT NULL,
    cliente_id INT NOT NULL,

    CONSTRAINT fk_pedido_cliente
        FOREIGN KEY (cliente_id) REFERENCES cliente(id)
);


CREATE TABLE produto (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10, 2) NOT NULL
);


CREATE TABLE pedido_produto (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pedido_id INT NOT NULL,
    produto_id INT NOT NULL,
    quantidade INT NOT NULL,

    CONSTRAINT uq_pedido_produto UNIQUE (pedido_id, produto_id),
    CONSTRAINT fk_pp_pedido
        FOREIGN KEY (pedido_id) REFERENCES pedido(id),
    CONSTRAINT fk_pp_produto
        FOREIGN KEY (produto_id) REFERENCES produto(id)
);

