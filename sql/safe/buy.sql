\set ON_ERROR_STOP on
BEGIN ISOLATION LEVEL READ COMMITTED;

UPDATE products
SET stock = stock - 1
WHERE product_id = 1 AND stock > 0;

-- Primærnøglen betyder, at UPDATE enten rammer én række eller ingen.
\if :ROW_COUNT
    INSERT INTO purchases (product_id, customer_name) VALUES (1, :'customer');
    \echo Købet er klar. Skriv COMMIT; for at gennemføre eller ROLLBACK; for at fortryde.
\else
    ROLLBACK;
    \echo Udsolgt. Intet køb registreret.
\endif
