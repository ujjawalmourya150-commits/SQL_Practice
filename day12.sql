
-- DAY 11: SQL PRACTICE
-- TOPICS: WINDOW FUNCTIONS + CTE + COMBINATION


-- PART 1: WINDOW FUNCTIONS

-- Q1. Display each student's name and marks.
-- Also display the total marks of all students
-- alongside every student.
-- Use a Window Function.
select name,marks,
sum(marks) over() as Total_marks
from student_practise;


-- Q2. Display each student's name, city and marks.
-- Also display the minimum marks of all students
-- alongside every student.
-- Use a Window Function.
select name,city,marks,
min(marks) over() as Minimum_marks
from student_practise;


-- Q3. Display each student's name, city and marks.
-- Also display the highest marks obtained in their city.
-- Use partition by.
select name,city,marks,
max(marks) over(partition by city) as Higest_marks
from student_practise;

-- Q4. Assign a rank to every student based on age.
-- Youngest student should get Rank 1.
-- Use rank().
select name,age,
rank() over(order by age asc) as ranks
from student_practise;

-- Q5. Assign a unique row number to students
-- based on marks, lowest marks first.
-- Use row_number().
select name,marks,
row_number() over(order by marks asc) as n
from student_practise;


-- PART 2: CTE PRACTICE

-- Q6. Create a CTE named indore_students.
-- Display only students who belong to Indore.
-- Retrieve all records from the CTE.

with indore_students as
(select name,city from student_practise
where city='indore')
select * from indore_students;

-- Q7. Create a CTE named young_students.
-- Find students whose age is below 21.
-- Display name, age and city.

with young_students as
(select name,age,city
from student_practise
where age<21)
select * from young_students;

-- Q8. Create a CTE named city_average.
-- Calculate average marks for each city.
-- Display city and average_marks.
-- Use group by inside the CTE.

with city_average as
(select avg(marks) as Average_marks , city 
from student_practise
group by city)
select * from city_average;


-- PART 3: COMBINATION (CTE + WINDOW FUNCTIONS)

-- Q9. Create a CTE named city_ranking.
-- Assign dense_rank() to students separately
-- within each city based on marks.
-- Highest marks should get Rank 1.
-- Display all students with their ranks.

with city_ranking as
(select name,marks,city,
dense_rank() over(partition by city order by marks desc) as ranks
from student_practise)
select * from city_ranking;


-- Q10. Create a CTE named student_ranking.
-- Assign row_number() to students separately
-- within each city based on marks.
-- Highest marks should get number 1.
-- Display only the first-ranked student from each city.

with student_ranking as 
(select name,marks,
row_number() over(partition by city order by marks desc) as n
from student_practise)
select * from student_ranking
where n=1;
