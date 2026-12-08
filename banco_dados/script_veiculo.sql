CREATE DATABASE pds_app_web;
USE pds_app_web;

CREATE TABLE veiculos (
    id_vei INT NOT NULL AUTO_INCREMENT,
    placa_vei VARCHAR(10) NOT NULL,
    marca_vei VARCHAR(100) NOT NULL,
    modelo_vei VARCHAR(100) NOT NULL,
    ano_vei INT NOT NULL,
    cor_vei VARCHAR(50) NOT NULL,
    combustivel_vei VARCHAR(50) NOT NULL,
    quilometragem_vei INT NOT NULL,
    valor_vei DECIMAL(12,2) NOT NULL,

    PRIMARY KEY (id_vei),
    UNIQUE (placa_vei)
);

INSERT INTO veiculos
(placa_vei, marca_vei, modelo_vei, ano_vei,
cor_vei, combustivel_vei, quilometragem_vei, valor_vei)
VALUES
('ABC1D23', 'Fiat', 'Argo', 2022, 'Branco', 'Flex', 35000, 65000.00),
('DEF4G56', 'Chevrolet', 'Onix', 2021, 'Prata', 'Flex', 42000, 62000.00),
('GHI7J89', 'Toyota', 'Corolla', 2023, 'Preto', 'Flex', 18000, 135000.00),
('JKL1M23', 'Volkswagen', 'Polo', 2020, 'Vermelho', 'Flex', 57000, 59000.00),
('MNO4P56', 'Honda', 'Civic', 2019, 'Cinza', 'Gasolina', 68000, 98000.00);