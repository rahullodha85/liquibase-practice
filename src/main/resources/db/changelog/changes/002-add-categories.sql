--liquibase formatted sql

--changeset system:2
--comment: Creating categories table and linking to products
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE
);

ALTER TABLE products
ADD COLUMN category_id INTEGER REFERENCES categories(id);

--rollback ALTER TABLE products DROP COLUMN category_id;
--rollback DROP TABLE categories;