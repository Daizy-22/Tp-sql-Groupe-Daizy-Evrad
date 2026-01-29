SELECT
  c.title AS course_title,
  COUNT(e.id) AS nb_inscrits
FROM courses c
JOIN enrollments e ON e.course_id = c.id
GROUP BY c.id, c.title
ORDER BY nb_inscrits DESC;

SELECT
  c.title AS course_title,
  SUM(p.amount) AS revenu_total
FROM courses c
JOIN enrollments e ON e.course_id = c.id
JOIN users u ON u.id = e.user_id
JOIN payments p ON p.user_id = u.id
GROUP BY c.id, c.title
ORDER BY revenu_total DESC;

SELECT
  u.id AS user_id,
  u.name AS user_name,
  u.email AS user_email,
  COUNT(p.id) AS nb_paiements
FROM users u
JOIN payments p ON p.user_id = u.id
GROUP BY u.id, u.name, u.email
HAVING COUNT(p.id) >= 2
ORDER BY nb_paiements DESC;

SELECT
  u.id AS user_id,
  u.name AS user_name,
  u.email AS user_email
FROM users u
LEFT JOIN payments p ON p.user_id = u.id
WHERE p.id IS NULL
ORDER BY u.name;