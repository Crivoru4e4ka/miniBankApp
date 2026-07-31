-- +goose Up


CREATE INDEX idx_customers_inn
ON customers(inn);


CREATE INDEX idx_customers_snils
ON customers(snils);


CREATE INDEX idx_customers_email
ON customers(email);


CREATE INDEX idx_customers_phone
ON customers(phone);


CREATE INDEX idx_customers_name
ON customers(last_name, first_name);


CREATE INDEX idx_customers_birth_date
ON customers(birth_date);


CREATE INDEX idx_history_customer_id
ON customer_history(customer_id);


CREATE INDEX idx_addresses_city
ON addresses(city);



-- +goose Down


DROP INDEX IF EXISTS idx_customers_inn;

DROP INDEX IF EXISTS idx_customers_snils;

DROP INDEX IF EXISTS idx_customers_email;

DROP INDEX IF EXISTS idx_customers_phone;

DROP INDEX IF EXISTS idx_customers_name;

DROP INDEX IF EXISTS idx_customers_birth_date;

DROP INDEX IF EXISTS idx_history_customer_id;

DROP INDEX IF EXISTS idx_addresses_city;