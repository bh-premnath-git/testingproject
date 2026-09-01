CREATE OR REPLACE VIEW "semantic"."fact_orders" AS
WITH "b" AS (
    SELECT "base_src"."order_id", SUM("base_src"."amount") AS "metric_public_orders_0"
    FROM "orders" AS "base_src"
    GROUP BY "base_src"."order_id"
)
SELECT b."order_id", b."metric_public_orders_0"
    FROM "b";