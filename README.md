# Commerce Database

A PostgreSQL database for a small commerce system. It models customers,
products, orders, and order items, and provides a view for querying order
totals.

## Database design

| Database object | Purpose |
| --- | --- |
| `clientes` | Stores customers and enforces unique email addresses. |
| `produtos` | Stores products and their current prices. |
| `pedidos` | Records orders and links each order to a customer. |
| `itens_pedido` | Records the products, quantities, and unit prices for each order. |
| `resumo_pedidos` | Shows each order's customer, creation time, and total. |

An order item stores the unit price charged at purchase time, so catalog price
changes do not affect previous orders. The order summary includes orders
without items and displays their total as zero.

## Getting started

### Requirements

- PostgreSQL 18
- `psql` or pgAdmin 4

### Set up the database

Using pgAdmin, create a database named `commerce`, open its Query Tool, and
run `schema.sql`.

Alternatively, from the repository root, run these commands against your
local PostgreSQL server:

```sh
psql -h localhost -U postgres -d postgres -c "CREATE DATABASE commerce;"
psql -h localhost -U postgres -d commerce -v ON_ERROR_STOP=1 -f schema.sql
```

The schema is intended for a fresh database.

## Example query

```sql
SELECT pedido_id, cliente, criado_em, total
FROM resumo_pedidos
ORDER BY pedido_id;
```

The query returns one row per order. A fresh database returns zero rows until
orders are added.