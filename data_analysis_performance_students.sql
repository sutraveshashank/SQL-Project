CREATE DATABASE performance;
USE performance;
ALTER TABLE students ADD COLUMN id_student INT PRIMARY KEY AUTO_INCREMENT;
DESCRIBE students;
select * from students;

-- 1.Average score in each subject.
SELECT 
    ROUND(AVG(`math score`)) AS math_avg,
    ROUND(AVG(`writing score`)) AS writing_avg,
    ROUND(AVG(`reading score`)) AS reading_avg
FROM students
WHERE `math score` IS NOT NULL
  AND `writing score` IS NOT NULL
  AND `reading score` IS NOT NULL;

-- The average score per student is: in mathematics 66 out of 100, in writing 68 out of 100 and finally, in reading 69 out of 100.

-- 2.How many students took the test preparation course? 
SELECT 
    `test preparation course`,
    concat(round(count(`test preparation course`)/10,2),"%") as course_percentage
FROM
    students
GROUP BY `test preparation course`;
-- 64.20% of students did not take the exam preparation course, while 35.80% did.

-- 3.Is there a relationship between the student doing a test preparation course and the score in the exams?
SELECT round(avg((`math score`+`writing score`+`reading score`)/3)) as avg_total_score
from students
where `test preparation course` IS NOT NULL
        AND `test preparation course` = 'none'
        AND `math score` IS NOT NULL
        AND `writing score` IS NOT NULL
        AND `reading score` IS NOT NULL;
-- The average score per subject from a student who did not take the preparation course is 65 out of 100.

SELECT 
    ROUND(AVG(`math score`)),
    ROUND(AVG(`writing score`)),
    ROUND(AVG(`reading score`))
FROM
    students
WHERE
    `test preparation course` IS NOT NULL
        AND `test preparation course` = 'none'
        AND `math score` IS NOT NULL
        AND `writing score` IS NOT NULL
        AND `reading score` IS NOT NULL;
-- The average score per student who did not take the course is: in math 64 out of 100, in writing 65 out of 100 and finally, in reading 67 out of 100.

SELECT round(avg((`math score`+`writing score`+`reading score`)/3)) as avg_total_score
from students
where `test preparation course` IS NOT NULL
        AND `test preparation course` = 'completed'
        AND `math score` IS NOT NULL
        AND `writing score` IS NOT NULL
        AND `reading score` IS NOT NULL;
-- The average score per subject from a student who took the preparation course is 73 out of 100.

SELECT 
    ROUND(AVG(`math score`)),
    ROUND(AVG(`writing score`)),
    ROUND(AVG(`reading score`))
FROM
    students
WHERE
    `test preparation course` IS NOT NULL
        AND `test preparation course` = 'completed'
        AND `math score` IS NOT NULL
        AND `writing score` IS NOT NULL
        AND `reading score` IS NOT NULL;
-- The average score per student who took the course is: in math 70 out of 100, in writing 74 out of 100 and finally, in reading 74 out of 100.

-- 4.Number of students by gender.
SELECT 
    gender, COUNT(gender)
FROM
    students
GROUP BY gender
HAVING gender IS NOT NULL;
-- There are 518 female and 482 male students.

-- 5.Average score by gender.
SELECT round(avg((`math score`+`writing score`+`reading score`)/3)) as avg_total_score
from students
where gender = "female"
        AND `math score` IS NOT NULL
        AND `writing score` IS NOT NULL
        AND `reading score` IS NOT NULL;
-- The average score per subject for a female student is 70 out of 100. 

SELECT round(avg((`math score`+`writing score`+`reading score`)/3)) as avg_total_score
from students
where gender = "male"
        AND `math score` IS NOT NULL
        AND `writing score` IS NOT NULL
        AND `reading score` IS NOT NULL;
-- The average score per subject for a male student is 66 out of 100.

-- 6.Average score per subject by gender. 
SELECT 
    ROUND(AVG(`math score`)) as avg_math,
    ROUND(AVG(`writing score`)) as avg_writing,
    ROUND(AVG(`reading score`)) as avg_reading
FROM
    students
WHERE
    gender IS NOT NULL
        AND gender = 'female'
        AND `math score` IS NOT NULL
        AND `writing score` IS NOT NULL
        AND `reading score` IS NOT NULL;
-- The average score per female student is: in math 64 out of 100, in writing 72 out of 100 and finally, in reading 73 out of 100.

SELECT 
    ROUND(AVG(`math score`)) as avg_math,
    ROUND(AVG(`writing score`)) as avg_writing,
    ROUND(AVG(`reading score`)) as avg_reading
FROM
    students
WHERE
    gender IS NOT NULL
        AND gender = 'male'
        AND `math score` IS NOT NULL
        AND `writing score` IS NOT NULL
        AND `reading score` IS NOT NULL;
-- The average score per male student is: in math 69 out of 100, in writing 63 out of 100 and finally, in reading 65 out of 100.

-- 7.Student with the highest total score.
SELECT 
    id_student,
    (`math score` + `writing score` + `reading score`) AS total_score
FROM
    students
ORDER BY total_score DESC; 
-- The students with the highest total score are three, they also have a perfect score in all the exams. students with id: 101, 812 and 941.

-- 8.Student with the lowest total score.
SELECT 
    id_student,
    (`math score` + `writing score` + `reading score`) AS total_score
FROM
    students
ORDER BY total_score ASC; 
-- The student with the lowest total score in the exams is the student id: 60.

-- 9.What role did ethnicity and educational level from their parents play?

SELECT 
    `race/ethnicity`, `parental level of education`
FROM students
ORDER BY `race/ethnicity` ASC;

SELECT 
    `race/ethnicity`, COUNT(`race/ethnicity`) AS count_students
FROM students
GROUP BY `race/ethnicity`
ORDER BY `race/ethnicity` ASC;

-- The group with most amount of students is the C with 319. 
-- The group with less amount of students is the A with 89. 

SELECT 
   `parental level of education`, COUNT(`parental level of education`)
FROM
    students
GROUP BY `parental level of education`;
-- Most of parents' education is some college.
-- The least amount of education they have is a master's degree.

SELECT 
    `parental level of education`, COUNT(`parental level of education`)
FROM
    students
WHERE
    `race/ethnicity` = 'group A'
GROUP BY `parental level of education`;
-- Most parents' education in group A is some high school.
-- Most parents' least amount of education in group A is a master degree.

SELECT 
    `parental level of education`, COUNT(`parental level of education`)
FROM
    students
WHERE
    `race/ethnicity` = 'group B'
GROUP BY `parental level of education`;
-- Most parents' education in group B is high school.
-- Most parents' least amount of education in group B is a master degree.

SELECT 
    `parental level of education`, COUNT(`parental level of education`)
FROM
    students
WHERE
    `race/ethnicity` = 'group C'
GROUP BY `parental level of education`;
-- Most parents' education in group C is associate degree.
-- Most parents' least amount of education in group C is a master degree.

SELECT 
    `parental level of education`, COUNT(`parental level of education`)
FROM
    students
WHERE
    `race/ethnicity` = 'group D'
GROUP BY `parental level of education`;
-- Most parents' education in group D is some college.
-- Most parents' least amount of education in group D is a master degree.

SELECT 
    `parental level of education`, COUNT(`parental level of education`)
FROM
    students
WHERE
    `race/ethnicity` = 'group E'
GROUP BY `parental level of education`;
-- Most parents' education in group E is associate degree.
-- Most parents' least amount of education in group E is a master degree.

-- The least obtained level of parental education is a master degree, regardless of ethnicity group.

-- 10.How do ethnicity and lunch behave?
SELECT 
    lunch, COUNT(lunch)
FROM
    students
GROUP BY lunch;
-- Most students access the standard lunch.

SELECT 
    lunch, COUNT(lunch)
FROM
    students
WHERE
    `race/ethnicity` = 'group A'
GROUP BY lunch;
-- Most students in group A access the standard lunch.

SELECT 
    lunch, COUNT(lunch)
FROM
    students
WHERE
    `race/ethnicity` = 'group B'
GROUP BY lunch;
-- Most students in group B access the standard lunch.

SELECT 
    lunch, COUNT(lunch)
FROM
    students
WHERE
    `race/ethnicity` = 'group C'
GROUP BY lunch;
-- Most students in group C access the standard lunch.

SELECT 
    lunch, COUNT(lunch)
FROM
    students
WHERE
    `race/ethnicity` = 'group D'
GROUP BY lunch;
-- Most students in group D access the standard lunch.

SELECT 
    lunch, COUNT(lunch)
FROM
    students
WHERE
    `race/ethnicity` = 'group E'
GROUP BY lunch;
-- Most students in group E access the standard lunch.

-- Most students, regardless of their group, have access to the standard lunch.