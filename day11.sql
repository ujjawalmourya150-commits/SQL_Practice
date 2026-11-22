
-- DAY 11 - SQL PRACTICE
-- Topic: Window Functions, CTE, Ranking,
-- Correlated Subqueries and Advanced Aggregation.

USE sample3;

-- PART 1: WINDOW FUNCTIONS

-- Q1. Display each student's name, marks and total number
-- of students using a window function.
-- Hint: count(*) over()

select name,marks,
count(*) over() as total_students
from student_practise;


-- Q2. Display each student's name, marks and average marks
-- of all students.
-- Hint: avg(marks) over()
select name,marks,
avg(marks) over() as average_marks
from student_practise;

-- Q3. Display each student's name, city and city-wise
-- average marks.
-- Hint: partition by city
select name,city,
avg(marks) over(partition by city) as Average_marks
from student_practise;

-- PART 2: RANKING FUNCTIONS

-- Q4. Assign a rank to every student based on marks,
-- highest marks first.
-- Hint: rank()
select
    name,
    marks,
    rank() over(order by marks desc) as ranks
from student_practise;

-- Q5. Assign a dense rank to every student based on marks,
-- highest marks first.
-- Hint: dense_rank()
select name,marks,
dense_rank() over(order by marks desc) as ranks
from student_practise;

-- Q6. Assign a unique row number to every student based
-- on marks, highest marks first.
-- Hint: row_number()
select name,marks,
row_number() over(
order by marks desc) as Row_numbers
from student_practise;

-- PART 3: CTE

-- Q7. Create a CTE named student_data that displays all
-- students. Then retrieve all records from that CTE.
with student_data as
(select name,city,marks
from student_practise)
select * from student_data;

-- Q8. Create a CTE named high_marks that finds students
-- scoring above 80. Display their names and marks.
with high_marks as
(select name,marks
from student_practise
where marks>80)
select * 
from high_marks;

-- Q9. Create a CTE that calculates average marks.
-- Display students scoring above that average.

with average_marks as
(select name,marks,(select avg(marks) from student_practise) as average_marks
from student_practise
where marks > (select avg(marks) from student_practise))
select * from average_marks;


-- PART 4: COMBINATION

-- Q10. Create a CTE that assigns dense_rank() to students
-- based on marks. Display only students having rank 1.
with Top_students as
(select name,marks,dense_rank() over(order by marks desc) as ranks
from student_practise)
select * from Top_students
where ranks=1;
