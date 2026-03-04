CREATE OR REPLACE TRIGGER zkontroluj_psp BEFORE INSERT OR UPDATE ON plavba_s_pruvodcem 
FOR EACH ROW
DECLARE
    m_pocet_mist INTEGER;
    m_cnt INTEGER;
    m_namornik_jmeno VARCHAR2(20 BYTE);
BEGIN
    SELECT JMENON INTO m_namornik_jmeno  FROM NAMORNIK N WHERE N.NID = :NEW.NID;
    SELECT POCET_MIST INTO m_pocet_mist  FROM LOD L WHERE L.LODID = :NEW.ID_LOD;
    SELECT COALESCE(COUNT(*),0) INTO m_cnt FROM POKRYTI P JOIN LOD L on (L.LODID = P.LODID)
    WHERE L.POCET_MIST >= m_pocet_mist AND  P.NID=:NEW.NID;
    IF (m_cnt = 0)
        THEN
            DBMS_OUTPUT.PUT_LINE('ORA-20002: Pro tuto plavbu není námořník '||m_namornik_jmeno||' kvalifikován.');
            --RAISE_APPLICATION_ERROR(-20002,' Pro tuto plavbu není námořník '|| m_namornik_jmeno ||' kvalifikován');
    ELSE 
            DBMS_OUTPUT.PUT_LINE('Námořník '||m_namornik_jmeno||' může vykonávat plavbu.');
    END IF;

END zkontroluj_psp;
/