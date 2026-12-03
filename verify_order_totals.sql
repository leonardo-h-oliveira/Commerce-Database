-- Check the sample order totals before changing any prices.
SELECT pedido_id, total
FROM resumo_pedidos
WHERE cliente = 'Ana Costa'
ORDER BY pedido_id;

-- Check that the sample orders have the expected totals.
DO $$
DECLARE
    order_count bigint;
    empty_count bigint;
    filled_count bigint;
BEGIN
    SELECT COUNT(*),
           COUNT(*) FILTER (WHERE total = 0.00),
           COUNT(*) FILTER (WHERE total = 34.00)
    INTO order_count, empty_count, filled_count
    FROM resumo_pedidos
    WHERE cliente = 'Ana Costa';

    IF order_count <> 2 OR empty_count <> 1 OR filled_count <> 1 THEN
        RAISE EXCEPTION 'Expected exactly two sample orders: one at 0.00 and one at 34.00.';
    END IF;

    RAISE NOTICE 'Sample order totals passed.';
END;
$$;

-- Verify that a catalog price change does not alter an existing order.
BEGIN;

DO $$
BEGIN
    UPDATE produtos
    SET preco = 15.00
    WHERE nome = 'Caderno' AND preco = 12.50;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Expected to update the sample notebook price.';
    END IF;

    IF NOT EXISTS (
        SELECT 1
        FROM resumo_pedidos
        WHERE cliente = 'Ana Costa' AND total = 34.00
    ) THEN
        RAISE EXCEPTION 'Expected the existing order total to remain 34.00.';
    END IF;

    RAISE NOTICE 'Catalog price change check passed.';
END;
$$;

ROLLBACK;