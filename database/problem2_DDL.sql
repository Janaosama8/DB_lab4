CREATE DATABASE IF NOT EXISTS library;
USE library;

CREATE TABLE IF NOT EXISTS publisher (
    publisher_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(50)
);
CREATE TABLE IF NOT EXISTS category (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);


CREATE TABLE IF NOT EXISTS member (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    join_date DATE
);

ALTER TABLE book
ADD COLUMN publish_year INT,
ADD COLUMN publisher_id INT,
ADD COLUMN category_id INT;

ALTER TABLE book
ADD COLUMN cover_image VARCHAR(255) NULL;

ALTER TABLE book
ADD CONSTRAINT fk_book_publisher
FOREIGN KEY (publisher_id)
REFERENCES publisher(publisher_id);

ALTER TABLE book
ADD CONSTRAINT fk_book_category
FOREIGN KEY (category_id)
REFERENCES category(category_id);

CREATE TABLE IF NOT EXISTS loan (
    loan_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT NOT NULL,
    member_id INT NOT NULL,
    loan_date DATE NOT NULL,
    return_date DATE NULL,
    FOREIGN KEY (book_id)
        REFERENCES book(book_id)
        ON DELETE CASCADE,
    FOREIGN KEY (member_id)
        REFERENCES member(member_id)
);

CREATE TABLE review (
  review_id   INT AUTO_INCREMENT PRIMARY KEY,
  book_id     INT NOT NULL,
  member_id   INT NOT NULL,
  rating      TINYINT NOT NULL,
  review_date DATE NOT NULL,
  CONSTRAINT chk_review_rating CHECK (rating BETWEEN 1 AND 5),
  CONSTRAINT uq_review_book_member UNIQUE (book_id, member_id),
  CONSTRAINT fk_review_book   FOREIGN KEY (book_id)   REFERENCES book(book_id)     ON DELETE CASCADE,
  CONSTRAINT fk_review_member FOREIGN KEY (member_id) REFERENCES member(member_id) ON DELETE CASCADE
) ENGINE=InnoDB;



CREATE OR REPLACE VIEW book_details AS
SELECT
    b.book_id,
    b.title,
    b.price,
    a.name AS author_name,
    p.name AS publisher_name,
    c.name AS category_name
FROM library.book b
LEFT JOIN library.author a
    ON b.author_id = a.author_id
LEFT JOIN library.publisher p
    ON b.publisher_id = p.publisher_id
LEFT JOIN library.category c
    ON b.category_id = c.category_id
ORDER BY b.title;

