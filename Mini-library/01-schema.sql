-- 1. Readers table
CREATE TABLE readers (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    badge_of_reader VARCHAR(50) UNIQUE NOT NULL,
    name_of_reader VARCHAR(100) NOT NULL,
    registered_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 2. Books table
CREATE TABLE books (
    id_book INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    book_name VARCHAR(200) NOT NULL,
    total_quantity INT NOT NULL DEFAULT 1 CHECK (total_quantity >= 0)
);

-- 3. Book_logs table
CREATE TABLE book_logs (
    event_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_book INT NOT NULL,
    badge_of_reader VARCHAR(50) NOT NULL,
    given_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    accepted_at TIMESTAMP NULL,
    CONSTRAINT fk_book
        FOREIGN KEY (id_book) REFERENCES books(id_book)
        ON DELETE RESTRICT,
    CONSTRAINT fk_reader
        FOREIGN KEY (badge_of_reader) REFERENCES readers(badge_of_reader)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_return_after_given
        CHECK (accepted_at IS NULL OR accepted_at >= given_at)
);

-- Indexes to speed up analytics joins
CREATE INDEX idx_book_logs_id_book ON book_logs(id_book);
CREATE INDEX idx_book_logs_badge ON book_logs(badge_of_reader);

-- 4. Live view calculating available_quantity automatically
CREATE VIEW book_availability AS
SELECT
    b.id_book,
    b.book_name,
    b.total_quantity,
    COUNT(l.event_id) FILTER (WHERE l.accepted_at IS NULL) AS borrowed_quantity,
    b.total_quantity - COUNT(l.event_id) FILTER (WHERE l.accepted_at IS NULL) AS available_quantity
FROM books b
LEFT JOIN book_logs l ON b.id_book = l.id_book
GROUP BY b.id_book, b.book_name, b.total_quantity;
