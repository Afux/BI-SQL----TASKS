CREATE OR REPLACE FUNCTION count_reserved_seats_by_customer(customer_name VARCHAR)
RETURN INTEGER AS
    v_reserved_count INTEGER;
    v_customer_id NUMBER;
    v_customer_exists INTEGER;
BEGIN
    v_reserved_count := -1;

    SELECT COUNT(*) INTO v_customer_exists FROM ZAKAZNIK WHERE JMENOZ = customer_name;

    IF v_customer_exists = 0 THEN
        -- raise_application_error(-20001, 'Customer with name '||customer_name||' is not registered.');
        DBMS_OUTPUT.PUT_LINE('ORA-20001: Customer with name '||customer_name||' is not registered.');
    ELSE
        SELECT ZID INTO v_customer_id FROM ZAKAZNIK WHERE JMENOZ = customer_name;
        SELECT COALESCE(SUM(POCET_MIST),0) INTO v_reserved_count
          FROM LOD L
          JOIN REZERVACE R ON (L.LODid = R.LODid)
         WHERE R.ZID = v_customer_id;
        -- DBMS_OUTPUT.PUT_LINE('Customer '|| customer_name ||' has reserved '|| v_reserved_count ||' seats.');
    END IF;

    RETURN v_reserved_count;
END;
/