DROP TABLE IF EXISTS reviews CASCADE;

CREATE TABLE reviews (
    id  BIGSERIAL PRIMARY KEY,

    book_id BIGINT NOT NULL,
    CONSTRAINT fk_reviews_book_id FOREIGN KEY (book_id) REFERENCES books(id),

    user_id BIGINT NOT NULL,
    CONSTRAINT fk_reviews_user_id FOREIGN KEY (user_id) REFERENCES users(id),

    rating INT CHECK (rating BETWEEN 1 AND 5),
    comment TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()

);