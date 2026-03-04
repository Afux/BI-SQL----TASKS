spool uloha-1-run-me.log
set serveroutput on
set echo on

@./uloha-1.sql

BEGIN


DBMS_OUTPUT.PUT_LINE('Zakaznik Gerald ma rezerovanych ' || pocty_mist_v_rez('Gerald') ||' mist.');

DBMS_OUTPUT.PUT_LINE('Zakaznik Odysseus ma rezerovanych ' || pocty_mist_v_rez('Odysseus') ||' mist.');

DBMS_OUTPUT.PUT_LINE('Zakaznik Yoda ma rezerovanych ' || pocty_mist_v_rez('Yoda') ||' mist.');


END;
/


SPOOL OFF