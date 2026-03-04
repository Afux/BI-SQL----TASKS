CREATE OR REPLACE FUNCTION pocty_mist_v_rez (name VARCHAR)
RETURN INTEGER AS
 ret_cnt INTEGER;
 m_id_zakaz NUMBER;
 m_zakaznik_exists INTEGER;
 m_zakaznik_has_reserv INTEGER;
BEGIN
   ret_cnt :=-1;
  
    SELECT COUNT(*) INTO m_zakaznik_exists FROM ZAKAZNIK WHERE JMENOZ = name;

    IF m_zakaznik_exists = 0 THEN
       -- raise_application_error (-20001, 'Zákazník se jménem '||name||' není registrovaným zákazníkem.');
        DBMS_OUTPUT.PUT_LINE('ORA-20001: Zákazník se jménem '||name||' není registrovaným zákazníkem.');

    ELSE
        SELECT ZID INTO m_id_zakaz FROM ZAKAZNIK WHERE JMENOZ = name;
        SELECT COALESCE(SUM (POCET_MIST),0)  INTO ret_cnt FROM LOD L 
        JOIN REZERVACE R ON (L.LODid=R.LODid) WHERE R.ZID = m_id_zakaz;
        --DBMS_OUTPUT.PUT_LINE('Zakaznik '|| name ||' ma rezerovanych ' || ret_cnt ||' mist.');
    END IF;
   RETURN ret_cnt;
END;
/