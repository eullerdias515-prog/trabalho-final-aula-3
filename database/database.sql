CREATE DATABASE clinica_pet;
USE clinica_pet;

CREATE TABLE cliente (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    telefone VARCHAR(20)
);

CREATE TABLE pet (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    especie VARCHAR(50) NOT NULL,
    idade INT,
    cliente_id INT NOT NULL,
    FOREIGN KEY (cliente_id) REFERENCES cliente(id)
);

CREATE TABLE servico (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(255),
    preco DECIMAL(10,2) NOT NULL
);

CREATE TABLE agendamento (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pet_id INT NOT NULL,
    servico_id INT NOT NULL,
    data_agendamento DATE NOT NULL,
    FOREIGN KEY (pet_id) REFERENCES pet(id),
    FOREIGN KEY (servico_id) REFERENCES servico(id)
);

INSERT INTO cliente (nome,email,telefone)
VALUES ('Joao Silva','joao@email.com','51999999999');

INSERT INTO pet (nome,especie,idade,cliente_id)
VALUES ('Rex','Cachorro',3,1);

INSERT INTO servico (nome,descricao,preco)
VALUES ('Banho','Banho completo',50.00);

INSERT INTO agendamento (pet_id,servico_id,data_agendamento)
VALUES (1,1,'2026-06-20');