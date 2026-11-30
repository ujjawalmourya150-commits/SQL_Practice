
-- DAY 13: SQL PRACTICE
-- TOPICS: CTE + NESTED CTE + AGGREGATION + SUBQUERIES


-- PART 1: CTE + GROUP BY

-- Q1. Create a CTE named city_stats.
-- Calculate total marks and average marks for each city.
-- Display only cities whose average marks are greater than 75.

with city_stats as
(select city,sum(marks) as total_marks,avg(marks) as average_marks
from student_practise
group by city)
select * from city_stats
where average_marks > 75;

-- Q2. Create a CTE named age_groups.
-- Calculate the number of students in each age group.
-- Display only age groups having more than 2 students.

with age_groups as
(select age , count(*) as Number_of_students
from student_practise
group by age)
select age, Number_of_students from age_groups
where Number_of_students > 2;
 

-- Q3. Create a CTE named city_performance.
-- Calculate maximum, minimum and average marks for each city.
-- Display cities where the difference between maximum
-- and minimum marks is greater than 15.

with city_performance as
(select city , max(marks) as maximum_marks, min(marks) as minimum_marks, avg(marks) as average_marks 
from student_practise
group by city)
select city from city_performance
where maximum_marks - minimum_marks > 15;

-- PART 2: CTE + HAVING + SUBQUERIES

-- Q4. Create a CTE named city_average.
-- Calculate average marks for each city.
-- Display students whose marks are greater than
-- the average marks of their respective city.

with city_average as (
    select name, city, marks,
           avg(marks) over(partition by city) as avg_marks
    from student_practise
)
select name, city, marks
from city_average
where marks > avg_marks;

-- Q5. Create a CTE named city_totals.
-- Calculate total marks for each city.
-- Display only the city having the highest total marks.

with city_totals as (
    select city, sum(marks) as total_marks
    from student_practise
    group by city
)
select *
from city_totals
order by total_marks desc
limit 1;

-- Q6. Create a CTE named student_performance.
-- Calculate the average marks of all students.
-- Display students whose marks are greater than
-- the overall average.

with student_performance as
(select name,marks,avg(marks) over() as average_marks
from student_practise)
select name,marks from student_performance
where marks>average_marks;


-- PART 3: NESTED CTE + COMBINATION

-- Q7. Create a CTE named city_average.
-- Calculate average marks for each city.
-- Create another CTE named above_average.
-- Retrieve cities having average marks greater than 80.
-- Display the final result.

with city_average as
(
    select city, avg(marks) as average_marks
    from student_practise
    group by city
),
above_average as
(
    select *
    from city_average
    where average_marks > 80
)
select *
from above_average;

-- Q8. Create two CTEs:
-- First CTE: Calculate total marks of each city.
-- Second CTE: Calculate average of city-wise total marks.
-- Display cities whose total marks are greater than
-- the average city-wise total marks.

with city_total as
(
    select city, sum(marks) as total_marks
    from student_practise
    group by city
),

city_average as
(
    select avg(total_marks) as average_marks
    from city_total
)

select city, total_marks
from city_total
where total_marks > (select average_marks from city_average);

-- Q9. Create a CTE named city_ranking.
-- Assign DENSE_RANK() to cities based on their
-- average marks (highest first).
-- Display only the city having Rank 1.

with city_ranking as
(
    select city,
    avg(marks) as average_marks,
    dense_rank() over(order by avg(marks) desc) as rnk
    from student_practise
    group by city
)

select *
from city_ranking
where rnk = 1;



-- PART 4: FINAL CHALLENGE

-- Q10. Create a CTE named city_performance.
-- 1. Calculate average marks for each city.
-- 2. Calculate the overall average marks of all cities.
-- 3. Display cities whose average marks are
--    greater than the overall average of city averages.
-- 4. Display city, city average and overall average.

with city_performance as
(
    select city,
    avg(marks) as city_average,
    avg(avg(marks)) over() as overall_average
    from student_practise
    group by city
)

select city, city_average, overall_average
from city_performance
where city_average > overall_average;
