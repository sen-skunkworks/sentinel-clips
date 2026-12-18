SELECT student
FROM enrollments
WHERE course = 'Math'
INTERSECT
SELECT student
FROM enrollments
WHERE course = 'Physics'
ORDER BY student;
