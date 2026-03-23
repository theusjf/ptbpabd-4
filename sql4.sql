-- questão 1

SELECT 
    instructor.ID, 
    instructor.name, 
    COUNT(teaches.course_id) AS "Number of sections"
FROM instructor
LEFT OUTER JOIN teaches ON instructor.ID = teaches.ID
GROUP BY instructor.ID, instructor.name;

-- questão 2 

SELECT 
    I.ID, 
    I.name, 
    (SELECT COUNT(*) 
     FROM teaches T 
     WHERE T.ID = I.ID) AS "Number of sections"
FROM instructor I;

-- questão 3 

SELECT 
    S.course_id, 
    S.sec_id, 
    S.semester, 
    S.year, 
    COALESCE(I.name, '-') AS "Instructor Name"
FROM section S
LEFT OUTER JOIN teaches T ON S.course_id = T.course_id 
                          AND S.sec_id = T.sec_id 
                          AND S.semester = T.semester 
                          AND S.year = T.year
LEFT OUTER JOIN instructor I ON T.ID = I.ID
WHERE S.semester = 'Spring' AND S.year = 2010;

-- questão 4 

SELECT 
    S.ID, 
    S.name, 
    C.title, 
    S.dept_name, 
    T.grade, 
    GP.points, 
    C.credits,
    (GP.points * C.credits) AS "Pontos totais"
FROM student S
JOIN takes T ON S.ID = T.ID
JOIN course C ON T.course_id = C.course_id
LEFT JOIN (
    VALUES 
        ('A+', 4.0), ('A', 3.7), ('A-', 3.3),
        ('B+', 3.0), ('B', 2.7), ('B-', 2.3),
        ('C+', 2.0), ('C', 1.7), ('C-', 1.3),
        ('D', 1.0), ('F', 0.0)
) AS GP(grade, points) ON T.grade = GP.grade;

-- questão 5 

CREATE VIEW coeficiente_rendimento AS
SELECT 
    S.ID, 
    S.name, 
    C.title, 
    S.dept_name, 
    T.grade, 
    GP.points, 
    C.credits,
    (GP.points * C.credits) AS "Pontos totais"
FROM student S
JOIN takes T ON S.ID = T.ID
JOIN course C ON T.course_id = C.course_id
LEFT JOIN (
    VALUES 
        ('A+', 4.0), ('A', 3.7), ('A-', 3.3),
        ('B+', 3.0), ('B', 2.7), ('B-', 2.3),
        ('C+', 2.0), ('C', 1.7), ('C-', 1.3),
        ('D', 1.0), ('F', 0.0)
) AS GP(grade, points) ON T.grade = GP.grade;

SELECT * FROM coeficiente_rendimento;