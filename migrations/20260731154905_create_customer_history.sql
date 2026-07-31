-- +goose Up

CREATE TABLE customer_history (
    id BIGSERIAL PRIMARY KEY,

    customer_id BIGINT NOT NULL,

    old_data JSONB,
    new_data JSONB,

    changed_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),


    CONSTRAINT fk_history_customer
        FOREIGN KEY(customer_id)
        REFERENCES customers(id)
        ON DELETE CASCADE
);


-- +goose Down

DROP TABLE IF EXISTS customer_history;