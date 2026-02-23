DROP TABLE IF EXISTS tags CASCADE;

CREATE TABLE tags (
    id            BIGSERIAL PRIMARY KEY,
    name          TEXT NOT NULL,
    created_at    TIMESTAMPTZ NOT NULL
)