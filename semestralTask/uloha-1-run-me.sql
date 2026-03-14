spool uloha-1-run-me.log
set serveroutput on
set echo on

@./uloha-1.sql

BEGIN


DBMS_OUTPUT.PUT_LINE('Customer Gerald has reserved ' || count_reserved_seats_by_customer('Gerald') ||' seats.');

DBMS_OUTPUT.PUT_LINE('Customer Odysseus has reserved ' || count_reserved_seats_by_customer('Odysseus') ||' seats.');

DBMS_OUTPUT.PUT_LINE('Customer Yoda has reserved ' || count_reserved_seats_by_customer('Yoda') ||' seats.');


END;
/


SPOOL OFF