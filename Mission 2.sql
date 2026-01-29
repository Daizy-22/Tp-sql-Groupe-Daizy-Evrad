USE educore;
INSERT INTO users (name, email) VALUES
  ('VELT',   'VELT@gmail.com'),
  ('LAN DSOH',   'DSOH@gmail.com'),
  ('TCHAMEN LAN',  'TCHAMEN@gmail.com'),
  ('DSOH TCHAMEN',   'DELT@gmail.com'),
  ('DAIZY MOMHA',    'DAIZY@gmail.com'),
  ('NGO MOMHA',   'NGO@gmail.com'),
  ('NADINE FLORE',   'NADINE@gmail.com'),
  ('NICOLAS DUPONT',    'NICOLAS@gmail.com'),
  ('INES PETIT',     'INES@gmail.com'),
  ('DARGA HERCUL',  'DARGA@gmail.com');
INSERT INTO courses (title, price) VALUES
  ('Développement Web', 249.00),
  ('Python',          199.00),
  ('SQL & Modélisation',            99.00),
  ('Fondamentaux Cybersécurité',   299.00),
  ('Machine Learning appliqué',    349.00),
  ('DevOps',        279.00);
INSERT INTO enrollments (user_id, course_id, progress) VALUES
  (1, 3,  80),
  (1, 4,  20),
  (2, 1,  55),
  (2, 3, 100),
  (3, 2,  10),
  (3, 5,  35),
  (4, 4,  60),
  (4, 6,   0),
  (5, 1,  15),
  (5, 2,  75),
  (6, 4,  90),
  (7, 5,  40),
  (8, 6,  25),
  (9, 2,  95),
  (10,3,  50);
INSERT INTO payments (user_id, amount, paid_at) VALUES
  (1,  99.00,  '2025-10-05 10:12:00'),
  (1, 299.00,  '2025-11-02 18:03:00'),
  (2, 249.00,  '2025-10-12 09:45:00'),
  (2,  99.00,  '2025-10-13 14:20:00'),
  (3, 199.00,  '2025-09-25 11:00:00'),
  (3, 349.00,  '2025-12-01 16:30:00'),
  (4, 299.00,  '2025-10-20 08:10:00'),
  (5, 249.00,  '2025-11-15 19:05:00'),
  (5, 199.00,  '2025-11-18 12:40:00'),
  (6, 299.00,  '2025-12-20 10:00:00'),
  (9, 199.00,  '2025-12-28 17:25:00'),
  (10, 99.00,  '2026-01-05 09:10:00');
SELECT 'users' AS table_name, COUNT(u.id) AS row_count
FROM users u
UNION ALL
SELECT 'courses' AS table_name, COUNT(c.id) AS row_count
FROM courses c
UNION ALL
SELECT 'enrollments' AS table_name, COUNT(e.id) AS row_count
FROM enrollments e
UNION ALL
SELECT 'payments' AS table_name, COUNT(p.id) AS row_count
FROM payments p;

SELECT COUNT(e.id) AS invalid_progress_count
FROM enrollments e
WHERE e.progress < 0 OR e.progress > 100;

SELECT COUNT(e.id) AS orphan_enrollments_countç
FROM enrollments e
LEFT JOIN users u   ON u.id = e.user_id
LEFT JOIN courses c ON c.id = e.course_id
WHERE u.id IS NULL OR c.id IS NULL;

SELECT COUNT(p.id) AS non_positive_payments_count
FROM payments p
WHERE p.amount <= 0;