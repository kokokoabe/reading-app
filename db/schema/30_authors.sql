DROP TABLE IF EXISTS authors CASCADE;

CREATE TABLE authors (
    id BIGSERIAL primary key,
    name TEXT not null,
    created_at    TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at    TIMESTAMPTZ NOT NULL DEFAULT now()
);