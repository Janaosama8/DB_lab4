USE library;

INSERT INTO AUTHOR (name, country) VALUES
('Jana', 'Egypt'),
('Takwa', 'Egypt'),
('Manuela', 'Egypt');

INSERT INTO BOOK (title, price, author_id) VALUES
('The Beginning', 150.00, 1),
('Dreams', 120.00, 1),
('The Journey', 200.00, 2),
('Memories', 180.00, 2),
('New World', 250.00, 3),
('Our Story', 220.00, 3);
INSERT INTO member (member_id, name, email, join_date) VALUES
 (1, 'Ahmed Hassan',  'ahmed.hassan@example.com',  '2026-01-10'),
 (2, 'Mona Ali',      'mona.ali@example.com',      '2026-02-14'),
 (3, 'Omar Khaled',   'omar.khaled@example.com',   '2026-03-03'),
 (4, 'Sara Mostafa',  'sara.mostafa@example.com',  '2026-04-21'),
 (5, 'Youssef Adel',  'youssef.adel@example.com',  '2026-05-30'),
 (6, 'Laila Nabil',   'laila.nabil@example.com',   '2026-06-18');

INSERT INTO review ( book_id, member_id, rating, review_date) VALUES
 ( 1, 1, 5, '2026-09-20'),
 (  1, 2, 4, '2026-09-28'),
 (  4, 1, 5, '2026-09-25'),
 (  2, 1, 4, '2026-10-05'),
 (  3, 3, 3, '2026-09-30'),
 (  5, 2, 3, '2026-10-16'),
 (  4, 5, 2, '2026-10-27'),
 (  2, 3, 4, '2026-10-22'),
 (  2, 2, 3, '2026-10-30'),
 ( 4, 4, 4, '2026-10-20');
