SELECT
  u.id AS user_id,
  SUM(p.amount) AS total_spent
FROM users u
JOIN payments p ON p.user_id = u.id
GROUP BY u.id;
SELECT
  u.id AS user_id,
  SUM(p.amount) AS total_spent
FROM users u
JOIN payments p ON p.user_id = u.id
GROUP BY u.id
HAVING SUM(p.amount) >
(
  SELECT AVG(user_total)
  FROM (
    SELECT SUM(p2.amount) AS user_total
    FROM payments p2
    GROUP BY p2.user_id
  ) AS sub
);
SELECT
  c.id AS course_id,
  c.title AS course_title,
  c.price
FROM courses c
WHERE c.price >
(
  SELECT AVG(c2.price)
  FROM courses c2
);
SELECT
  u.id AS user_id,
  u.name AS user_name,
  COUNT(e.course_id) AS nb_courses
FROM users u
JOIN enrollments e ON e.user_id = u.id
GROUP BY u.id, u.name
HAVING COUNT(e.course_id) >= 2;
SELECT
  c.id AS course_id,
  c.title AS course_title
FROM courses c
JOIN enrollments e ON e.course_id = c.id
LEFT JOIN payments p ON p.user_id = e.user_id
GROUP BY c.id, c.title
HAVING COUNT(p.id) = 0;

