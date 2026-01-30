EXPLAIN
SELECT
  u.id,
  u.name,
  u.email
FROM users u
WHERE u.email = 'LAN@gmail.com';
EXPLAIN
SELECT
  p.id,
  p.user_id,
  p.amount,
  p.paid_at
FROM payments p
WHERE p.paid_at >= '2025-11-01'
  AND p.paid_at <  '2025-12-01';
EXPLAIN
SELECT
  e.user_id,
  e.course_id,
  e.progress
FROM enrollments e
WHERE e.course_id = 3;
CREATE INDEX idx_users_email
ON users(email);
CREATE INDEX idx_payments_paid_at
ON payments(paid_at);
CREATE INDEX idx_enrollments_course_user
ON enrollments(course_id, user_id);
SHOW INDEX FROM users;
EXPLAIN
SELECT
  u.id,
  u.name,
  u.email
FROM users u
WHERE u.email = 'LAN@gmail.com';
EXPLAIN
SELECT
  p.id,
  p.user_id,
  p.amount,
  p.paid_at
FROM payments p
WHERE p.paid_at >= '2025-11-01'
  AND p.paid_at <  '2025-12-01';
EXPLAIN
SELECT
  e.user_id,
  e.course_id,
  e.progress
FROM enrollments e
WHERE e.course_id = 3;

