BEGIN;

CREATE TABLE products (
    product_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name text NOT NULL,
    stock integer NOT NULL CHECK (stock >= 0)
);

CREATE TABLE purchases (
    purchase_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_id integer NOT NULL REFERENCES products (product_id),
    customer_name text NOT NULL
);

INSERT INTO products (name, stock) VALUES ('Spillekonsol', 1);

COMMIT;
