CREATE OR REPLACE TRIGGER check_sailor_qualification BEFORE INSERT OR UPDATE ON plavba_s_pruvodcem 
FOR EACH ROW
DECLARE
    v_required_seats INTEGER;
    v_qualification_count INTEGER;
    v_sailor_name VARCHAR2(20 BYTE);
BEGIN
    SELECT JMENON INTO v_sailor_name FROM NAMORNIK N WHERE N.NID = :NEW.NID;
    SELECT POCET_MIST INTO v_required_seats FROM LOD L WHERE L.LODID = :NEW.ID_LOD;
    SELECT COALESCE(COUNT(*),0) INTO v_qualification_count
      FROM POKRYTI P
      JOIN LOD L ON (L.LODID = P.LODID)
     WHERE L.POCET_MIST >= v_required_seats
       AND P.NID = :NEW.NID;

    IF v_qualification_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('ORA-20002: Sailor '|| v_sailor_name ||' is not qualified for this voyage.');
        -- RAISE_APPLICATION_ERROR(-20002,'Sailor '|| v_sailor_name ||' is not qualified for this voyage.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Sailor '|| v_sailor_name ||' is qualified for this voyage.');
    END IF;

END check_sailor_qualification;
/