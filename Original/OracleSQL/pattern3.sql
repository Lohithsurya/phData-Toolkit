DECLARE
    v_counter NUMBER := 1;
    v_limit NUMBER := 5;
BEGIN
    WHILE v_counter <= v_limit LOOP
        IF MOD(v_counter, 2) = 0 THEN
            DBMS_OUTPUT.PUT_LINE('Even: ' || v_counter);
        ELSE
            DBMS_OUTPUT.PUT_LINE('Odd: ' || v_counter);
        END IF;
        v_counter := v_counter + 1;
    END LOOP;
END;
/