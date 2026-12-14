
CREATE TABLE students (
    student_id VARCHAR(20) PRIMARY KEY,
    cgpa NUMERIC(4,2),
    attendance NUMERIC(5,2),
    study_hours NUMERIC(4,1),
    internship VARCHAR(10),
    skills TEXT,
    projects INTEGER,
    branch VARCHAR(50),
    placement_status VARCHAR(20),
    salary_lpa NUMERIC(6,2)
);

SELECT *
FROM students
LIMIT 10;

SELECT COUNT(*)
FROM students;

--Question 1. Does CGPA relate to placement?
--Query 1 — Average CGPA by placement status

SELECT
    placement_status,
    ROUND(AVG(cgpa), 2) AS average_cgpa,
    COUNT(*) AS total_students
FROM students
GROUP BY placement_status;

--Query 2 — Placement rate by CGPA range

SELECT
    CASE
        WHEN cgpa < 6 THEN 'Below 6'
        WHEN cgpa < 7 THEN '6-7'
        WHEN cgpa < 8 THEN '7-8'
        WHEN cgpa < 9 THEN '8-9'
        ELSE '9-10'
    END AS cgpa_group,

    COUNT(*) AS total_students,

    SUM(
        CASE WHEN placement_status = 'Placed'
        THEN 1 ELSE 0 END
    ) AS placed_students,

    ROUND(
        100.0 * SUM(
            CASE WHEN placement_status = 'Placed'
            THEN 1 ELSE 0 END
        ) / COUNT(*), 2
    ) AS placement_rate

FROM students
GROUP BY cgpa_group
ORDER BY MIN(cgpa);

--Question 2. Does attendance relate to placement?

SELECT
    placement_status,
    ROUND(AVG(attendance), 2) AS average_attendance
FROM students
GROUP BY placement_status;

--Question 3. Which skills are most common among placed students?

SELECT
    TRIM(skill) AS skill,
    COUNT(*) AS student_count
FROM students,
LATERAL UNNEST(STRING_TO_ARRAY(skills, ',')) AS skill
WHERE placement_status = 'Placed'
GROUP BY TRIM(skill)
ORDER BY student_count DESC
LIMIT 10;

--Question 4. Does internship experience relate to placement?

SELECT
    internship,

    COUNT(*) AS total_students,

    SUM(
        CASE WHEN placement_status = 'Placed'
        THEN 1 ELSE 0 END
    ) AS placed_students,

    ROUND(
        100.0 * SUM(
            CASE WHEN placement_status = 'Placed'
            THEN 1 ELSE 0 END
        ) / COUNT(*), 2
    ) AS placement_rate

FROM students
GROUP BY internship
ORDER BY placement_rate DESC;

--Question 5. Which factors are associated with higher salary?
--Query 1 — Average salary by CGPA group

SELECT
    CASE
        WHEN cgpa < 6 THEN 'Below 6'
        WHEN cgpa < 7 THEN '6-7'
        WHEN cgpa < 8 THEN '7-8'
        WHEN cgpa < 9 THEN '8-9'
        ELSE '9-10'
    END AS cgpa_group,

    ROUND(AVG(salary_lpa), 2) AS average_salary

FROM students
WHERE placement_status = 'Placed'
GROUP BY cgpa_group
ORDER BY MIN(cgpa);

--Query 2 — Average salary by internship

SELECT
    internship,
    COUNT(*) AS students,
    ROUND(AVG(salary_lpa), 2) AS average_salary
FROM students
WHERE placement_status = 'Placed'
GROUP BY internship;

--Query 3 — Average salary by number of projects

SELECT
    projects,
    COUNT(*) AS students,
    ROUND(AVG(salary_lpa), 2) AS average_salary
FROM students
WHERE placement_status = 'Placed'
GROUP BY projects
ORDER BY projects;