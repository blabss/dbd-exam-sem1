\set ON_ERROR_STOP on
\if :available
    -- Bruger lageret fra read.sql, også hvis et andet køb er gennemført siden.
    UPDATE products SET stock = :observed_stock - 1 WHERE product_id = 1;
    INSERT INTO purchases (product_id, customer_name) VALUES (1, :'customer');
    COMMIT;
\else
    ROLLBACK;
    \echo Udsolgt.
\endif
