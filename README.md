# Sistema de Cinema - SQL vs NoSQL

Estudo de caso prático que implementa a mesma regra de negócio em dois paradigmas de banco de dados distintos: **relacional (PostgreSQL)** e **não relacional (MongoDB)**. O objetivo é comparar modelagem, integridade, flexibilidade e forma de consulta entre as duas abordagens.

## Sobre o projeto

O sistema simula o gerenciamento de um cinema, controlando:

- Filmes em cartaz
- Sessões por sala, data e horário
- Venda de ingressos
- Clientes e vendedores
- Pagamentos

O mesmo cenário foi modelado e implementado tanto em SQL quanto em NoSQL, permitindo comparar na prática as diferenças entre normalização (SQL) e agregação de documentos (NoSQL).

## Tecnologias utilizadas

| Camada | Ferramenta |
|---|---|
| Banco relacional | PostgreSQL 17 |
| Banco não relacional | MongoDB Atlas |
| Cliente SQL | DBeaver |

## Estrutura do repositório

```
sistema-cinema/
├── sql/
│   ├── 01_create_database.sql   # criação do banco
│   ├── 02_create_tables.sql     # criação das 9 tabelas (PK, FK, constraints)
│   ├── 03_insert_data.sql       # dados de teste
│   └── 04_queries.sql           # 5 consultas com filtros e JOINs
├── nosql/
│   ├── vendas_collection.json   # documentos de exemplo da coleção "vendas"
│   └── consultas_mongodb.md     # consultas no modelo documental
└── README.md
```

## Modelagem relacional (SQL)

9 tabelas normalizadas, com chaves primárias, chaves estrangeiras e constraints de validação (`CHECK`):

```
Cinema 1 ─── N Sala
Sala 1 ─── N Sessao
Filme 1 ─── N Sessao
Sessao 1 ─── N Ingresso
Venda 1 ─── N Ingresso
Cliente 1 ─── N Venda
Vendedor 1 ─── N Venda
Pagamento 1 ─── 1 Venda
```

**Entidades:** Cinema, Sala, Filme, Sessão, Cliente, Vendedor, Pagamento, Venda, Ingresso.

## Modelagem documental (NoSQL)

Uma única coleção (`vendas`) agrega tudo que é consultado em conjunto - cliente, vendedor, pagamento, sessão, cinema e ingressos - dentro de um único documento, eliminando a necessidade de JOINs:

```json
{
  "_id": 1001,
  "cliente": { "nome": "Mateus", "cpf": "12345678900" },
  "vendedor": { "nome": "Juliana" },
  "pagamento": { "tipo": "PIX", "status": "Pago" },
  "valorTotal": 43.00,
  "ingressos": [
    {
      "filme": "Meu Amigo Totoro",
      "sessao": {
        "data": "2026-07-05",
        "horario": "14:00",
        "sala": "Sala 1",
        "cinema": { "nome": "Cinema de Rua", "cidade": "Fortaleza" }
      },
      "poltrona": "D10",
      "tipo": "Inteira",
      "valor": 43.00
    }
  ]
}
```

## Principais diferenças observadas

| | SQL | NoSQL |
|---|---|---|
| Estrutura | Normalizada, várias tabelas | Agregada, um documento por venda |
| Integridade | Forte (FK + CHECK constraints) | Fraca (sem validação nativa) |
| Consulta de dados relacionados | Requer JOINs | Já vem embutido no documento |
| Duplicação de dados | Evitada | Presente (nome de cinema/filme repetido) |
| Flexibilidade de schema | Rígida | Alta |

## Exemplos de consultas em execução

**SQL - ingressos vendidos (JOIN entre 5 tabelas)**

![Consulta SQL de ingressos vendidos](./docs/SQL-ingressos-vendidos.PNG)

**SQL - sessões filtradas por data**

![Consulta SQL filtrando por data](./docs/SQL-filtragem-data.PNG)

**NoSQL - busca por cliente específico**

![Consulta NoSQL por cliente](./docs/NoSQL-cliente-isaque.PNG)

**NoSQL - vendas acima de R$ 40 (com projeção)**

![Consulta NoSQL de pagamentos acima de 40 reais](./docs/NoSQL-pagamentos-acima-40-reais.PNG)

## Como executar

**SQL:**
1. Rode os scripts na pasta `sql/` em ordem numérica (01 → 04) em um cliente PostgreSQL (ex: DBeaver).

**NoSQL:**
1. Crie um cluster no MongoDB Atlas.
2. Crie o banco `cinema_db` e a coleção `vendas`.
3. Importe os documentos de `nosql/vendas_collection.json`.
4. Rode as consultas listadas em `nosql/consultas_mongodb.md`.

## Desenvolvimento

Mateus de Aquino

## Licença

Projeto acadêmico desenvolvido para fins de estudo comparativo entre modelos de banco de dados.