CREATE TABLE IF NOT EXISTS DEPARTMENT (
    EMPLOYEE_ID TEXT,
    NAME TEXT,
    DEPARTMENT_ID TEXT,
    MANAGER_ID TEXT,
    SALARY REAL
);
INSERT INTO DEPARTMENT (EMPLOYEE_ID,NAME,DEPARTMENT_ID,MANAGER_ID,SALARY) VALUES
    ('1', 'Mini Guy','90','100',24000),
    ('2', 'Little Guy','90','100',17000),
    ('3', 'Messi','90','102',9000000),
    ('4', 'Bill Gates','60','103',4800000),
    ('5', 'Elon Musk','60','103',250000000),
    ('6', 'Ronaldo','50','100',4200000),
    ('7', 'Mrbeast','60','102',1000000),
    ('8', 'Ishowspeed','90','100',180000);
SELECT department_id AS "Department Code",
COUNT(*) AS "No of Employee" FROM DEPARTMENT
GROUP BY department_id;
SELECT department_id, SUM(salary)
FROM DEPARTMENT
GROUP BY department_id;

SELECT department_id AS "Department Code",
COUNT(*) AS "NO OF EMPLOYEE",
SUM(salary) AS "TOTAL SALARY"
FROM DEPARTMENT
GROUP BY department_id;

SELECT department_id AS "Department Code",
SUM(salary) AS "TOTAL SALARY"
FROM DEPARTMENT
WHERE MANAGER_ID = '103'
GROUP BY department_id;

SELECT department_id,
COUNT(*) AS "No of Employee"
FROM DEPARTMENT
GROUP BY department_id
HAVING COUNT(*) > 2;