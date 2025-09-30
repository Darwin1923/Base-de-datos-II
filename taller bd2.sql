use employees;
-- ejercicio 1 --
SELECT COUNT(*) AS empo_no FROM employees;

-- ejercicio 2 --

select max(salary) AS max_salary, min(salary) min_salary from salaries;

-- ejercicio 3 --

select avg(salary) AS prome_salary from salaries;

-- ejercicio 4 --

SELECT gender, COUNT(*) AS total_empleados FROM employees
GROUP BY gender;
 
 -- ejercicio 5 --
 
 select title, COUNT(*) as num_title_employees_ocupado from titles GROUP BY title
ORDER BY count(title) DESC; 

-- ejercicio 6 --

select title, count(*) as num_title_employees_ocupado from titles group by title having count(title) > 75000;
 
-- ejercicio 7 ¿Cuántos empleados masculinos y femeninos hay por cada cargo? --

SELECT t.title, e.gender,COUNT(*) AS total_empleados FROM employees e JOIN titles t ON e.emp_no = t.emp_no GROUP BY t.title, e.gender
ORDER BY t.title, e.gender;

-- ejercicio 8 --

SELECT e.emp_no, e.first_name, dep.dept_name AS departamento FROM employees e JOIN dept_emp de ON e.emp_no = de.emp_no
JOIN departments dep ON de.dept_no = dep.dept_no;
 
 -- ejercicio 9 --
 
 SELECT e.emp_no, e.first_name, e.last_name, dep.dept_name AS departamento FROM employees e JOIN dept_emp de ON e.emp_no = de.emp_no JOIN departments dep ON de.dept_no = dep.dept_no
where  dep.dept_name in ("Marketing");


-- ejercicio 10

SELECT e.emp_no, e.first_name, e.last_name, dep.dept_name AS departamento FROM employees e
inner JOIN dept_manager  dm ON e.emp_no = dm.emp_no
JOIN departments dep ON dm.dept_no = dep.dept_no
JOIN titles t ON e.emp_no = t.emp_no
WHERE t.to_date = '9999-01-01';

-- ejercicio 11--

SELECT dep.dept_name AS departamento, AVG(s.salary) AS promedio_salario FROM employees e JOIN dept_emp de ON e.emp_no = de.emp_no
JOIN departments dep ON de.dept_no = dep.dept_no JOIN salaries s ON e.emp_no = s.emp_no JOIN titles t ON e.emp_no = t.emp_no
WHERE t.to_date = '9999-01-01' GROUP BY dep.dept_name ORDER BY promedio_salario DESC;

-- ejercicio 12 --
SELECT title, from_date, to_date FROM titles WHERE emp_no = 10006;

-- ejercicio 13 --

SELECT d.dept_no, d.dept_name FROM departments d LEFT JOIN dept_emp de ON d.dept_no = de.dept_no
WHERE de.emp_no IS NULL;

-- ejercicio 14 --

select e.first_name, e.last_name, s.salary from employees e join salaries s on e.emp_no = s.emp_no
WHERE s.to_date = '9999-01-01';

-- ejercicio 15 --
 
 select  e.first_name, e.last_name, s.salary, avg(salary) as promedio from employees e join salaries s on e.emp_no = s.emp_no
WHERE s.to_date = '9999-01-01' and s.salary > (SELECT AVG(salary) 
FROM salaries);

-- ejercicio 16 --
SELECT e.first_name, e.last_name FROM employees e
WHERE e.emp_no IN (SELECT dm.emp_no FROM dept_manager dm);
    
    -- ejercicio 17 --
    SELECT e.first_name, e.last_name FROM employees e WHERE e.emp_no not IN 
    (SELECT dm.emp_no FROM dept_manager dm);
    
    -- ejercicio 18 -- 
    SELECT e.first_name, e.last_name FROM employees e WHERE e.emp_no not IN (SELECT dm.emp_no
    FROM dept_manager dm);
    
    -- ejercicio 19 -- 
    
    select e.first_name, e.last_name from employees e join dept_manager dm on dm.emp_no =e.emp_no
   join  departments dep on dep.dept_no = dm.dept_no wHERE dept_name in ("Development")  ;
    
    -- ejerccio 20 -- 
    
    SELECT e.first_name, e.last_name, s.salary FROM employees e join salaries s on s.emp_no = e.emp_no
    where salary  =(SELECT MAX(salary) FROM salaries)

-- ejercico 21 --
SELECT CONCAT(first_name, ' ', last_name) AS nombre_completo FROM employees LIMIT 100;

-- ejercico 22 --

SELECT first_name, last_name, TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) AS antiguedad
FROM employees;

-- ejercico 23 -- 

SELECT e.first_name, e.last_name, s.salary,
    CASE WHEN s.salary < 50000 THEN 'Bajo' WHEN s.salary BETWEEN 50000 AND 90000 THEN 'Medio'ELSE 'Alto'
END AS categoria_salario FROM employees e JOIN salaries s ON e.emp_no = s.emp_no
WHERE s.to_date = '9999-01-01';

-- ejercico 24 -- 

