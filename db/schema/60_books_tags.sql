DROP TABLE IF EXISTS books_tags CASCADE;

CREATE TABLE books_tags (
    book_id    BIGINT      NOT NULL,
    tag_id     BIGINT      NOT NULL,
    PRIMARY KEY (book_id, tag_id),
    CONSTRAINT fk_book_tags_book
        FOREIGN KEY (book_id) REFERENCES books(id),
    CONSTRAINT fk_book_tags_tag
        FOREIGN KEY (tag_id) REFERENCES tags(id)

); 