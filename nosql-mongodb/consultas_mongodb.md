# Consultas MongoDB - Sistema de Cinema

Coleção: `vendas`

## 1. Buscar vendas de um cliente específico
```javascript
db.vendas.find({ "cliente.nome": "Isaque" })
```
Retorna a venda 1002.

## 2. Buscar vendas com pagamento via PIX
```javascript
db.vendas.find({ "pagamento.tipo": "PIX" })
```
Retorna a venda 1001.

## 3. Buscar vendas que incluem um filme específico
```javascript
db.vendas.find({ "ingressos.filme": "Princesa Mononoke" })
```
Retorna a venda 1002.

## 4. Buscar vendas acima de um valor (com projeção)
```javascript
db.vendas.find({ valorTotal: { $gt: 40 } })
```
Retorna as vendas 1001 e 1002 (ambas acima de 40 reais).