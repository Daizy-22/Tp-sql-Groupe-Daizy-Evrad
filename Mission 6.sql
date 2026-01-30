CREATE OR REPLACE VIEW v_active_users AS
SELECT
  u.id AS user_id,
  u.name AS user_name,
  u.email
FROM users u
JOIN enrollments e ON e.user_id = u.id
GROUP BY u.id, u.name, u.email;
SELECT *
FROM v_active_users;
CREATE OR REPLACE VIEW v_monthly_revenue AS
SELECT
  DATE_FORMAT(p.paid_at, '%Y-%m') AS month,
  SUM(p.amount) AS monthly_revenue
FROM payments p
GROUP BY DATE_FORMAT(p.paid_at, '%Y-%m')
ORDER BY month;
SELECT *
FROM v_monthly_revenue;
CREATE OR REPLACE VIEW v_popular_courses AS
SELECT
  c.id AS course_id,
  c.title AS course_title,
  COUNT(e.id) AS nb_inscriptions
FROM courses c
JOIN enrollments e ON e.course_id = c.id
GROUP BY c.id, c.title
ORDER BY nb_inscriptions DESC;
SELECT *
FROM v_popular_courses;


