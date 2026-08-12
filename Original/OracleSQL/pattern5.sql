CREATE OR REPLACE FUNCTION calc_bonus (
    p_salary NUMBER,
    p_rating NUMBER
) RETURN NUMBER IS
    v_bonus NUMBER;
BEGIN
    IF p_rating = 5 THEN
        v_bonus := p_salary * 0.2;
    ELSIF p_rating = 4 THEN
        v_bonus := p_salary * 0.1;
    ELSE
        v_bonus := p_salary * 0.05;
    END IF;

    RETURN v_bonus;
END;
/
