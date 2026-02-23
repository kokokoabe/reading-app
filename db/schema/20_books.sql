DROP TABLE IF EXISTS books CASCADE;

CREATE TABLE books (
    id BIGSERIAL primary key,
    title TEXT not null,
    author_id BIGINT not null,
    CONSTRAINT fk_books_aurthor_id FOREIGN KEY (author_id) REFERENCES authors(id),
    published_at DATE
)