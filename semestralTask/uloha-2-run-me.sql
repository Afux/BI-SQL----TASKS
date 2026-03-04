spool uloha-2-run-me.log
set serveroutput on
set echo on

@./uloha-2.sql
DECLARE
CURR_DATE DATE := CURRENT_DATE();
curr_name VARCHAR2(20 BYTE);
BEGIN

-- Pridani plavby s lodi s kapacitou 145 a namornikem č. 8, který muze ridit  - OK
SELECT JMENON INTO curr_name FROM NAMORNIK WHERE NID = 8;
DBMS_OUTPUT.PUT_LINE('Pridaní námořníka '||curr_name);
INSERT INTO plavba_s_pruvodcem VALUES (7,8,8,CURR_DATE);

-- Pridani plavby lodi s ID 8 a jinym namornikem - TRIGGER
SELECT JMENON INTO curr_name FROM NAMORNIK WHERE NID = 2;
DBMS_OUTPUT.PUT_LINE('Změna na námořníka '||curr_name);
INSERT INTO plavba_s_pruvodcem VALUES (7,8,2,CURR_DATE);

-- Zmena ID lodi na mensi lod s kapacitou 50 - OK
DBMS_OUTPUT.PUT_LINE('Změna na mensi lod');
UPDATE plavba_s_pruvodcem SET ID_LOD = 2 WHERE ID_LOD = 8 AND NID = 8 AND DATUM_PL=CURR_DATE;

-- Zmena ID namornika na toho, kdo nemuze ridit lod - TRIGGER
SELECT JMENON INTO curr_name FROM NAMORNIK WHERE NID = 1;
DBMS_OUTPUT.PUT_LINE('Změna na námořníka '||curr_name);
UPDATE plavba_s_pruvodcem SET NID = 1 WHERE  ID_LOD = 2 AND NID = 8 AND DATUM_PL=CURR_DATE;

DELETE FROM plavba_s_pruvodcem WHERE DATUM_PL=CURR_DATE;
END;
/
SPOOL OFF