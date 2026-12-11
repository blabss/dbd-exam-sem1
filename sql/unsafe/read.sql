\set ON_ERROR_STOP on
BEGIN ISOLATION LEVEL READ COMMITTED;

SELECT stock AS observed_stock, stock > 0 AS available
FROM products
WHERE product_id = 1
\gset

\echo Kunden læste lager: :observed_stock
