-- +goose Up

CREATE TABLE addresses (
    id BIGSERIAL PRIMARY KEY,

    country VARCHAR(100) NOT NULL,
    region VARCHAR(100),
    city VARCHAR(100) NOT NULL,

    street VARCHAR(150) NOT NULL,
    house VARCHAR(20) NOT NULL,
    building VARCHAR(20),
    apartment VARCHAR(20),

    postal_code VARCHAR(20),

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);


-- +goose Down

DROP TABLE IF EXISTS addresses;