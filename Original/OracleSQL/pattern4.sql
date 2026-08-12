-- Get the top 3 highest paid employees per department using RANK and ROWNUM
SELECT *
FROM (
    SELECT 
        employee_id,
        department_id,
        salary,
        RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) AS rnk
    FROM employees
)
WHERE rnk <= 3 AND ROWNUM <= 100;
