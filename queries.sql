-- queries.sql
-- Useful queries / reports

-- 1) List courses with instructor name and enrollment count
SELECT c.course_id, c.title, u.full_name AS instructor, COUNT(e.enrollment_id) AS enrollments
FROM courses c
LEFT JOIN users u ON c.instructor_id = u.user_id
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.title, u.full_name
ORDER BY enrollments DESC;

-- 2) Students enrolled in a course (course_id = :cid)
SELECT u.user_id, u.full_name, e.enrolled_at, e.status
FROM enrollments e
JOIN users u ON e.user_id = u.user_id
WHERE e.course_id = :cid;

-- 3) Progress of a student across a course
-- Assumes content.module -> course mapping via modules
SELECT u.user_id, u.full_name, c.course_id, COUNT(p.progress_id) FILTER (WHERE p.status='completed') AS completed_contents,
       COUNT(co.content_id) AS total_contents
FROM users u
JOIN enrollments e ON u.user_id = e.user_id
JOIN courses c ON e.course_id = c.course_id
JOIN modules m ON m.course_id = c.course_id
JOIN content co ON co.module_id = m.module_id
LEFT JOIN progress p ON p.user_id = u.user_id AND p.content_id = co.content_id
WHERE u.user_id = :student_id AND c.course_id = :cid
GROUP BY u.user_id, u.full_name, c.course_id;

-- 4) Pending assessments due in next 7 days
SELECT a.assessment_id, a.title, a.due_date, c.title AS course_title
FROM assessments a
JOIN courses c ON a.course_id = c.course_id
WHERE a.due_date BETWEEN SYSDATE AND SYSDATE + 7
ORDER BY a.due_date;

-- 5) Top performers in a course
SELECT u.user_id, u.full_name, g.final_score
FROM grades g
JOIN enrollments e ON g.enrollment_id = e.enrollment_id
JOIN users u ON e.user_id = u.user_id
WHERE e.course_id = :cid
ORDER BY g.final_score DESC
FETCH FIRST 10 ROWS ONLY;
