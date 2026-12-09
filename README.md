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
