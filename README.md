# The last item in the shop

To kunder vil købe den sidste spillekonsol. Projektet bruger PostgreSQL 17 i Docker Compose ligesom i W45-labben *The last seat*. Tabellen `products` holder styr på lageret, og hver række i `purchases` svarer til ét køb af én vare.

## Start databasen

Kør fra projektets rod:

```bash
docker compose up -d --wait
docker compose exec postgres psql -U shop -d shop
```

Tjek starttilstanden i psql:

```sql
SELECT name, stock FROM products;
SELECT count(*) AS antal_koeb FROM purchases;
```

Ved første start er der én spillekonsol på lager og ingen køb. Skriv `\q` for at forlade psql.

```bash
docker compose down
```

Data bliver i Docker-volumenet. PostgreSQL kører kun [startscriptet](database/01-init.sql), når volumenet er tomt.

## Forsøg 1: To kunder køber den sidste konsol

Kør opstartskommandoerne ovenfor, og åbn endnu en psql-session i en anden terminal. Brug samme database i begge terminaler, og behold begge sessioner åbne under forsøget.

**1. Terminal A:** Nulstil kun konsollens demodata, vælg kunde A, og læs lageret.

```sql
BEGIN;
DELETE FROM purchases WHERE product_id = 1;
UPDATE products SET stock = 1 WHERE product_id = 1;
COMMIT;
\set customer 'A'
\i /lab/sql/unsafe/read.sql
```

**2. Terminal B:** Læs lageret, inden A køber. Begge terminaler skal nu vise 1.

```sql
\set customer 'B'
\i /lab/sql/unsafe/read.sql
```

**3. Gennemfør købene.** Kør først i A og derefter i B:

```sql
\i /lab/sql/unsafe/buy.sql
```

**4. Tjek resultatet** i en af terminalerne:

```sql
SELECT stock FROM products WHERE product_id = 1;
SELECT customer_name FROM purchases WHERE product_id = 1 ORDER BY purchase_id;
```

Lageret er 0, men både A og B har et køb. B regnede med det gamle lagertal og skrev 0 oven i A's 0. Derfor reagerede reglen `CHECK (stock >= 0)` ikke.
