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


-- alterando tabela cartao fidelidade para receber planos fixos (ouro, prata, etc)
ALTER TABLE cartao_fidelidade
    DROP COLUMN codigo,
    ADD COLUMN nome VARCHAR(50) NOT NULL UNIQUE,
    ADD COLUMN percentual_desconto DECIMAL(5, 2) NOT NULL DEFAULT 0.00;


-- tirando chave estrangeira de cliente cartao
ALTER TABLE cliente DROP FOREIGN KEY fk_cliente_cartao;
-- tirando unique de cartao fidelidade
ALTER TABLE cliente DROP INDEX cartao_fidelidade_id;
-- adicionando novamente chave estrangeira em cliente fidelidade
ALTER TABLE cliente
    ADD CONSTRAINT fk_cliente_cartao
        FOREIGN KEY (cartao_fidelidade_id) REFERENCES cartao_fidelidade(id);



SHOW CREATE TABLE cartao_fidelidade;
SHOW CREATE TABLE cliente;


-- adicionando todos os planos
INSERT INTO cartao_fidelidade (nome, percentual_desconto) VALUES
    ('Plano Ouro', 10.00),
    ('VIP', 15.00),
    ('Fidelidade Padrão', 5.00);

-- adicionando clientes

INSERT INTO cliente (nome, email, cartao_fidelidade_id, indicado_por_id) VALUES
    ('Carlos Silva', 'carlos.silva@email.com', 1, NULL),
    ('Mariana Costa', 'mariana.costa@email.com', 1, 1),
    ('Pedro Lima', 'pedro.lima@email.com', 2, 1),
    ('Ana Souza', 'ana.souza@email.com', 3, NULL);

-- criando um produto

INSERT INTO produto (nome, preco) VALUES
    ('Teclado Mecânico', 250.00);

-- criando um pedido com data

INSERT INTO pedido (data_pedido, cliente_id) VALUES
    ('2026-12-21', 1),
    ('2026-12-21', 2);

-- criando um pedido, adicionando o produto + quantidade

INSERT INTO pedido_produto (pedido_id, produto_id, quantidade) VALUES
    (1, 1, 2), -- Pedido 1 (do Carlos): 2 Teclados Mecânicos
    (2, 1, 1); -- Pedido 2 (da Mariana): 1 Teclado Mecânico

-- verificando se foram adicionados

SELECT * FROM cartao_fidelidade;

SELECT * FROM cliente;

SELECT * FROM produto;

SELECT * FROM pedido;

SELECT * FROM pedido_produto;