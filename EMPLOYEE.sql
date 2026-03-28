USE EMPLOYEE;
SELECT * FROM DATA_SCIENCE_TEAM;
SELECT * FROM EMP_RECORD_TABLE;
SELECT * FROM PROJ_TABLE;

SELECT EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPT
FROM EMP_RECORD_TABLE;

-- EMP RALTING < 2 --
SELECT EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPT, EMP_RATING
FROM EMP_RECORD_TABLE
WHERE EMP_RATING < 2;

-- EMP RATING > 4 --
SELECT EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPT, EMP_RATING
FROM EMP_RECORD_TABLE
WHERE EMP_RATING > 4;

-- EMP RATING B/W 2&4 --
SELECT EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPT, EMP_RATING
FROM EMP_RECORD_TABLE
WHERE EMP_RATING BETWEEN 2 AND 4;

SELECT CONCAT(FIRST_NAME, ' ', LAST_NAME) AS NAME
FROM EMP_RECORD_TABLE
WHERE DEPT = 'FINANCE';

-- REPORTEES --
SELECT MANAGER_ID AS EMP_ID,
    COUNT(*) AS REPORTERS
FROM EMP_RECORD_TABLE
WHERE MANAGER_ID IS NOT NULL
GROUP BY MANAGER_ID;

-- employees from the healthcare and finance Using union --
select emp_id
from emp_record_table
where (dept = 'healthcare' or 'finance')
union
select emp_id
from data_science_team
where (dept = 'healthcare' or 'finance');

-- or --
SELECT * FROM EMP_RECORD_TABLE
WHERE DEPT = 'HEALTHCARE'
UNION
SELECT * FROM EMP_RECORD_TABLE
WHERE DEPT = 'FINANCE';

-- max emp rating --
SELECT EMP_ID, FIRST_NAME, LAST_NAME, ROLE, DEPT, EMP_RATING, MAX(EMP_RATING) OVER (PARTITION BY DEPT) AS MAX_DEPT_RATING
FROM EMP_RECORD_TABLE;
-- MIN AND MAX FUN GROUP BY ROLE --
SELECT ROLE, MIN(SALARY) AS MIN_SALARY,
MAX(SALARY) AS MAX_SALARY
FROM EMP_RECORD_TABLE
GROUP BY ROLE;

-- RANK ON THE BASES OF EXPERIENCE --
SELECT EMP_ID, FIRST_NAME, LAST_NAME, ROLE, DEPT, EXP,
RANK() OVER (ORDER BY EXP DESC) AS EXP_RANK
FROM EMP_RECORD_TABLE;

-- salary > 6000 --
SELECT EMP_ID, FIRST_NAME, LAST_NAME, ROLE, DEPT, COUNTRY, SALARY as high_sal
from emp_record_table
where salary > 6000;

-- exp > 10 yrs using in clause (inner subquery) --
select * from emp_record_table
where emp_id in (select emp_id
				 from emp_record_table
                 where exp > 10); 

-- stored procedure using delimiter --
DELIMITER //
CREATE PROCEDURE Exp_Emp()
BEGIN
    SELECT * FROM EMP_RECORD_TABLE
    WHERE EXP > 3;
END //
DELIMITER ;
call Exp_Emp();

-- match org. standerds --
DELIMITER //

CREATE FUNCTION GetStandardRole(exp INT)
RETURNS VARCHAR(50)
DETERMINISTIC
BEGIN
    DECLARE standard_role VARCHAR(50);

    IF exp <= 2 THEN
        SET standard_role = 'JUNIOR DATA SCIENTIST';
    ELSEIF exp <= 5 THEN
        SET standard_role = 'ASSOCIATE DATA SCIENTIST';
    ELSEIF exp <= 10 THEN
        SET standard_role = 'SENIOR DATA SCIENTIST';
    ELSEIF exp <= 12 THEN
        SET standard_role = 'LEAD DATA SCIENTIST';
    ELSEIF exp <= 16 THEN
        SET standard_role = 'MANAGER';
    ELSE
        SET standard_role = 'UNKNOWN';
    END IF;

    RETURN standard_role;
END //

DELIMITER ;

SELECT EMP_ID, FIRST_NAME, LAST_NAME, EXP, 
ROLE AS Actual_Role,
GetStandardRole(EXP) AS Standard_Role,
CASE WHEN ROLE = GetStandardRole(EXP) THEN 'MATCH'
	ELSE 'MISMATCH'
    END AS Role_Status
FROM DATA_SCIENCE_TEAM;

-- index to improve the cost and performance --
SELECT * FROM EMP_RECORD_TABLE WHERE FIRST_NAME = 'Eric';
CREATE INDEX idx_first_name ON EMP_RECORD_TABLE(FIRST_NAME(100));
EXPLAIN ANALYZE
SELECT *
FROM emp_record_table
WHERE FIRST_NAME = 'Eric';

-- bonus --
SELECT emp_id, first_name, last_name, gender, country, role, dept,salary, emp_rating,
(0.05 * salary * emp_rating) AS bonus
FROM emp_record_table;

-- avg salary based on continent and country --
SELECT continent, country,
 AVG(salary) AS avg_salary
FROM emp_record_table
GROUP BY continent, country;
