-- Create a table with NUMBER and VARCHAR2
CREATE TABLE employees (
    employee_id NUMBER PRIMARY KEY,
    first_name VARCHAR2(50),
    hire_date DATE DEFAULT SYSDATE
);

-- Create a sequence
CREATE SEQUENCE emp_seq
    START WITH 1000
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

-- PL/SQL block to insert a new employee using the sequence
BEGIN
    INSERT INTO employees (employee_id, first_name)
    VALUES (emp_seq.NEXTVAL, 'Alice');
END;
/
