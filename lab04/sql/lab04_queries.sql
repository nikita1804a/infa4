-- Лабораторная работа №4, вариант 2
-- Запросы для выполнения в SandboxSQL

-- 1. Количество записей в таблицах
SELECT COUNT(*) AS total_groups FROM groups;
SELECT COUNT(*) AS total_students FROM students;
SELECT COUNT(*) AS total_teachers FROM teachers;
SELECT COUNT(*) AS total_courses FROM courses;
SELECT COUNT(*) AS total_enrollments FROM enrollments;
SELECT COUNT(*) AS total_results FROM results;

-- 2. Структура
PRAGMA table_info(enrollments);

-- 3. Фильтрация и сортировка
SELECT id, course_name, hours
FROM courses
WHERE hours >= 60
ORDER BY hours DESC, course_name ASC;

SELECT id, full_name, admission_year
FROM students
WHERE admission_year = 2025
ORDER BY full_name ASC
LIMIT 10;

-- 4. Агрегация
SELECT COUNT(*) AS total_enrollments FROM enrollments;

SELECT MIN(hours) AS min_hours, MAX(hours) AS max_hours,
       AVG(hours) AS avg_hours, SUM(hours) AS sum_hours
FROM courses;

SELECT status, COUNT(*) AS total
FROM enrollments
GROUP BY status
ORDER BY total DESC;

SELECT status, COUNT(*) AS total
FROM enrollments
GROUP BY status
HAVING COUNT(*) > 100
ORDER BY total DESC;

-- 5. JOIN
SELECT s.full_name, g.group_name
FROM students s
INNER JOIN groups g ON s.group_id = g.id
ORDER BY s.id
LIMIT 10;

SELECT c.course_name, t.full_name AS teacher
FROM courses c
INNER JOIN teachers t ON c.teacher_id = t.id
ORDER BY c.id
LIMIT 10;

SELECT t.id, t.full_name, c.course_name
FROM teachers t
LEFT JOIN courses c ON t.id = c.teacher_id
ORDER BY t.id, c.id;

-- 6. Проверка качества
SELECT COUNT(*) AS invalid_scores
FROM results
WHERE score < 0 OR score > 100 OR score IS NULL;

SELECT COUNT(*) AS orphan_results
FROM results r
LEFT JOIN enrollments e ON r.enrollment_id = e.id
WHERE e.id IS NULL;

-- 7. Индивидуальный вариант 2
SELECT g.group_name, COUNT(r.id) AS grades_count,
       ROUND(AVG(r.score), 2) AS avg_score,
       MIN(r.score) AS min_score, MAX(r.score) AS max_score
FROM groups g
LEFT JOIN students s ON s.group_id = g.id
LEFT JOIN enrollments e ON e.student_id = s.id
LEFT JOIN results r ON r.enrollment_id = e.id
GROUP BY g.id, g.group_name
ORDER BY avg_score DESC, grades_count DESC;

SELECT g.group_name, COUNT(DISTINCT s.id) AS students_count,
       COUNT(r.id) AS grades_count, ROUND(AVG(r.score), 2) AS avg_score
FROM groups g
INNER JOIN students s ON s.group_id = g.id
INNER JOIN enrollments e ON e.student_id = s.id
INNER JOIN results r ON r.enrollment_id = e.id
GROUP BY g.id, g.group_name
HAVING COUNT(r.id) >= 50
ORDER BY avg_score DESC, grades_count DESC;
