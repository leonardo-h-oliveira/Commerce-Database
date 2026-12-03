-- Fictional customers and products for the order summary examples.
INSERT INTO clientes (nome, email)
VALUES ('Ana Costa', 'ana@example.com');

INSERT INTO produtos (nome, preco)
VALUES
    ('Caderno', 12.50),
    ('Caneta', 3.00);

-- Create an empty order for the zero-total example.
INSERT INTO pedidos (cliente_id)
SELECT id
FROM clientes
WHERE email = 'ana@example.com';

-- Create an order and add two items at their current prices.
WITH new_order AS (
    INSERT INTO pedidos (cliente_id)
    SELECT id FROM clientes WHERE email = 'ana@example.com'
    RETURNING id
)
INSERT INTO itens_pedido (pedido_id, produto_id, quantidade, preco_unitario)
SELECT new_order.id, p.id, item.quantity, p.preco
FROM new_order
CROSS JOIN (VALUES ('Caderno', 2), ('Caneta', 3)) AS item(product_name, quantity)
JOIN produtos AS p ON p.nome = item.product_name;