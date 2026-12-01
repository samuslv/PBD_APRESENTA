 CREATE DATABASE IF NOT EXISTS agencia_viagens;
USE agencia_viagens;

CREATE TABLE USUARIO (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    login VARCHAR(50) NOT NULL UNIQUE,
    senha VARCHAR(50) NOT NULL
);

CREATE TABLE CLIENTE (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    telefone VARCHAR(20) NOT NULL,
    email VARCHAR(100)
);

CREATE TABLE DESTINO (
    id_destino INT AUTO_INCREMENT PRIMARY KEY,
    cidade VARCHAR(80) NOT NULL,
    pais VARCHAR(60) NOT NULL,
    descricao VARCHAR(150)
);

CREATE TABLE PACOTE (
    id_pacote INT AUTO_INCREMENT PRIMARY KEY,
    nome_pacote VARCHAR(80) NOT NULL,
    tipo_transporte VARCHAR(40) NOT NULL,
    dias_duracao INT NOT NULL
);

CREATE TABLE VENDA_VIAGEM (
    id_venda INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_destino INT NOT NULL,
    id_pacote INT NOT NULL,
    data_viagem DATE NOT NULL,
    valor_total DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES CLIENTE(id_cliente) ON DELETE RESTRICT,
    FOREIGN KEY (id_destino) REFERENCES DESTINO(id_destino) ON DELETE RESTRICT,
    FOREIGN KEY (id_pacote) REFERENCES PACOTE(id_pacote) ON DELETE RESTRICT
);

INSERT INTO USUARIO (login, senha) VALUES ('admin', '1234');

INSERT INTO CLIENTE (nome, cpf, telefone, email) VALUES 
('Ana Souza', '111.111.111-11', '(62) 99999-1111', 'ana@gmail.com'),
('Carlos Lima', '222.222.222-22', '(62) 99999-2222', 'carlos@gmail.com'),
('Ana Costa', '333.333.333-33', '(62) 99999-3333', 'Ana@gmail.com'),
('João Pedro Almeida', '444.444.444-44', '(62) 99999-4444', 'joao.almeida@email.com'),
('Fernanda Oliveira', '555.555.555-55', '(62) 99999-5555', 'fernanda.oli@email.com'),
('Lucas Martins', '666.666.666-66', '(62) 99999-6666', 'lucas.martins@email.com'),
('Beatriz Santos', '777.777.777-77', '(62) 99999-7777', 'bia.santos@email.com'),
('Rafael Ferreira', '888.888.888-88', '(62) 99999-8888', NULL);

INSERT INTO DESTINO (cidade, pais, descricao) VALUES 
('Caldas Novas', 'Brasil', 'Estância hidrotermal e parques aquáticos'),
('Gramado', 'Brasil', 'Serra Gaúcha e clima frio'),
('Lisboa', 'Portugal', 'Turismo histórico e cultural na Europa'),
('Porto Seguro', 'Brasil', 'Praias históricas e axé na Bahia'),
('Buenos Aires', 'Argentina', 'Capital cultural, tango e gastronomia'),
('Orlando', 'Estados Unidos', 'Parques temáticos e compras'),
('Rio de Janeiro', 'Brasil', 'Cristo Redentor, Pão de Açúcar e Copacabana');

INSERT INTO PACOTE (nome_pacote, tipo_transporte, dias_duracao) VALUES 
('Básico Fim de Semana', 'Ônibus Executivo', 3),
('Básico Fim de Semana + Hotel', 'Avião', 3),
('Pacote Internacional Completo', 'Avião', 10),
('Férias em Família All-Inclusive', 'Avião', 7),
('Roteiro Cultural América do Sul', 'Avião', 4),
('Excursão Feriado Prolongado', 'Ônibus Leito', 4);

INSERT INTO VENDA_VIAGEM (id_cliente, id_destino, id_pacote, data_viagem, valor_total) VALUES 
(1, 1, 1, '2026-12-10', 850.00),
(2, 2, 2, '2026-12-15', 850.00),
(3, 3, 3, '2027-12-10', 9500.00),
(4, 4, 4, '2027-01-10', 4800.00),
(5, 5, 5, '2027-02-14', 3950.00),
(6, 6, 3, '2027-07-05', 14200.00),
(7, 7, 6, '2026-12-28', 1350.00),
(8, 1, 1, '2027-03-18', 920.00); 