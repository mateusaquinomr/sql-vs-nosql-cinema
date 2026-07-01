-- 1. CINEMA
CREATE TABLE cinema (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cidade VARCHAR(100) NOT NULL,
    endereco VARCHAR(200)
);

-- 2. FILME
CREATE TABLE filme (
    id SERIAL PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    genero VARCHAR(50),
    duracao INTEGER, 
    classificacao VARCHAR(10),
    sinopse TEXT,
    diretor VARCHAR(100),
    distribuidora VARCHAR(100)
);

-- 3. CLIENTE
CREATE TABLE cliente (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    email VARCHAR(150)
);

-- 4. VENDEDOR
CREATE TABLE vendedor (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    matricula VARCHAR(20) UNIQUE NOT NULL
);

-- 5. PAGAMENTO
CREATE TABLE pagamento (
    id SERIAL PRIMARY KEY,
    tipo VARCHAR(20) NOT NULL CHECK (tipo IN ('PIX', 'Cartao', 'Dinheiro')),
    status VARCHAR(20) NOT NULL CHECK (status IN ('Pago', 'Pendente', 'Cancelado')),
    valor_total NUMERIC(10,2) NOT NULL
);

-- 6. SALA (depende de Cinema)
CREATE TABLE sala (
    id SERIAL PRIMARY KEY,
    cinema_id INTEGER NOT NULL REFERENCES cinema(id),
    nome VARCHAR(50) NOT NULL,
    capacidade INTEGER NOT NULL,
    tipo VARCHAR(10) CHECK (tipo IN ('2D', '3D', 'IMAX'))
);

-- 7. SESSAO (depende de Filme e Sala)
CREATE TABLE sessao (
    id SERIAL PRIMARY KEY,
    filme_id INTEGER NOT NULL REFERENCES filme(id),
    sala_id INTEGER NOT NULL REFERENCES sala(id),
    data DATE NOT NULL,
    horario TIME NOT NULL,
    idioma VARCHAR(30),
    status VARCHAR(20) NOT NULL CHECK (status IN ('Disponivel', 'Lotada', 'Cancelada'))
);

-- 8. VENDA (depende de Cliente, Vendedor e Pagamento)
CREATE TABLE venda (
    id SERIAL PRIMARY KEY,
    cliente_id INTEGER NOT NULL REFERENCES cliente(id),
    vendedor_id INTEGER NOT NULL REFERENCES vendedor(id),
    pagamento_id INTEGER NOT NULL UNIQUE REFERENCES pagamento(id),
    data DATE NOT NULL DEFAULT CURRENT_DATE,
    valor_total NUMERIC(10,2) NOT NULL
);

-- 9. INGRESSO (depende de Venda e Sessao)
CREATE TABLE ingresso (
    id SERIAL PRIMARY KEY,
    venda_id INTEGER NOT NULL REFERENCES venda(id),
    sessao_id INTEGER NOT NULL REFERENCES sessao(id),
    poltrona VARCHAR(10) NOT NULL,
    tipo VARCHAR(10) NOT NULL CHECK (tipo IN ('Meia', 'Inteira')),
    valor NUMERIC(10,2) NOT NULL,
    cpf VARCHAR(14)
);