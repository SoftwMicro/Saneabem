---Criação da tabela destino

CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY,
    nome VARCHAR(200) NOT NULL,
    cpf_cnpj VARCHAR(20) NOT NULL,
    tipo_cliente VARCHAR(50),
    endereco VARCHAR(255),
    cidade VARCHAR(100),
    consumo_m3 DECIMAL(10,2),
    tarifa_aplicada DECIMAL(10,2),
    status_contrato VARCHAR(50),
    data_ultima_leitura DATE
);

---Extração de dados do legado

-- Exportar dados do PostgreSQL
COPY (SELECT * FROM clientes) 
TO '/tmp/clientes.csv' DELIMITER ',' CSV HEADER;

-- Importar dados no Azure SQL
BULK INSERT clientes
FROM '/tmp/clientes.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2
);

