-- +goose Up

CREATE TABLE passports (
    id BIGSERIAL PRIMARY KEY,

    series VARCHAR(4) NOT NULL,
    number VARCHAR(6) NOT NULL,

    issue_date DATE NOT NULL,
    department_code VARCHAR(7) NOT NULL,
    issued_by VARCHAR(255) NOT NULL,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT unique_passport UNIQUE (series, number)
);


-- +goose Down

DROP TABLE IF EXISTS passports;