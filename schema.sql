-- ============================================================
-- Marketplace Database Scheme
-- PostgreSQL
-- ============================================================

-- 1. НЕЗАВИСИМЫЕ ТАБЛИЦЫ

CREATE TABLE "users" (
  "user_id"           SERIAL PRIMARY KEY,
  "name"              varchar,
  "gender"            varchar,
  "date_of_birth"     date,
  "email"             varchar UNIQUE,
  "registration_date" timestamp DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "sellers" (
  "seller_id" SERIAL PRIMARY KEY,
  "name"      varchar,
  "rating"    decimal(3,2),
  "joined_at" timestamp DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "categories" (
  "category_id" SERIAL PRIMARY KEY,
  "parent_id"   integer REFERENCES "categories"("category_id"),
  "name"        varchar
);

CREATE TABLE "pick_up_points" (
  "point_id"        SERIAL PRIMARY KEY,
  "address"         text,
  "city"            varchar,
  "rating"          decimal(2,1)
);

-- 2. ЗАВИСИМЫЕ ТАБЛИЦЫ

CREATE TABLE "products" (
  "product_id"     SERIAL PRIMARY KEY,
  "seller_id"      integer REFERENCES "sellers"("seller_id"),
  "category_id"    integer REFERENCES "categories"("category_id"),
  "name"           varchar,
  "description"    text,
  "price"          decimal(10,2),
  "stock_quantity" integer
);

CREATE TABLE "orders" (
  "order_id"       SERIAL PRIMARY KEY,
  "user_id"        integer REFERENCES "users"("user_id"),
  "point_id"       integer REFERENCES "pick_up_points"("point_id"),
  "status"         varchar,
  "total_price"    decimal(10,2),
  "payment_method" varchar,
  "created_at"     timestamp DEFAULT CURRENT_TIMESTAMP
);

-- 3. ТАБЛИЦА СВЯЗИ

CREATE TABLE "order_details" (
  "order_details_id"  SERIAL PRIMARY KEY,
  "order_id"          integer REFERENCES "orders"("order_id"),
  "product_id"        integer REFERENCES "products"("product_id"),
  "quantity"          integer,
  "price_at_purchase" decimal(10,2)
);

-- 4. КОММЕНТАРИИ

COMMENT ON COLUMN "categories"."parent_id"            IS 'NULL для корневых категорий, category_id родителя для подкатегорий';
COMMENT ON COLUMN "orders"."status"                   IS 'Pending, Shipped, Delivered, Cancelled';
COMMENT ON COLUMN "order_details"."price_at_purchase" IS 'Фиксируем цену товара на момент покупки';
