USE edu_pro;
SELECT c.course_id,c.course_name,t.full_name as teacher_name
FROM courses c
LEFT JOIN teachers t ON c.teacher_id = t.teacher_id;

SELECT * FROM students
WHERE YEAR(date_of_birth) = 2005;

SELECT s.full_name,s.student_id,e.score
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE c.course_name = 'Web Development'
ORDER BY e.score DESC;

SELECT s.full_name as student_name,c.course_name,t.full_name as teacher_name
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id
LEFT JOIN teachers t ON c.teacher_id = t.teacher_id;