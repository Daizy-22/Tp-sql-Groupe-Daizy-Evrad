SELECT
  c.title AS course_title,
  AVG(e.progress) AS avg_progress
FROM courses c
JOIN enrollments e ON e.course_id = c.id
GROUP BY c.id, c.title
ORDER BY avg_progress DESC;