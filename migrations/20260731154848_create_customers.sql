-- +goose Up

CREATE TABLE customers (
    id BIGSERIAL PRIMARY KEY,

    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    middle_name VARCHAR(100),

    birth_date DATE NOT NULL,

    inn VARCHAR(12) UNIQUE,
    snils VARCHAR(11) UNIQUE,

    email VARCHAR(255) UNIQUE,
    phone VARCHAR(20) UNIQUE,

    citizenship VARCHAR(100) NOT NULL,

    passport_id BIGINT NOT NULL,

    registration_address_id BIGINT NOT NULL,
    residential_address_id BIGINT NOT NULL,

    is_deleted BOOLEAN NOT NULL DEFAULT FALSE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),


    CONSTRAINT fk_customer_passport
        FOREIGN KEY (passport_id)
        REFERENCES passports(id),

    CONSTRAINT fk_registration_address
        FOREIGN KEY (registration_address_id)
        REFERENCES addresses(id),

    CONSTRAINT fk_residential_address
        FOREIGN KEY (residential_address_id)
        REFERENCES addresses(id)
);


-- +goose Down

DROP TABLE IF EXISTS customers;