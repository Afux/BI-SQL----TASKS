spool run-me.log
set serveroutput on
set echo on

-- create schema
@./create_script.sql
@./filling_screenings.sql
@./filling_persons.sql
@./filling_reservations.sql
-- state before population, should be 0
select count(*) from PERSON;

select count(*) from SCREENING;
begin

    fill_screenings(20);
    fill_persons(20);
    fill_reservations(10);

end;
/
-- 20 new rows
select count(*) from PERSON;
-- 20 new rows
select count(*) from SCREENING;
-- 10 new rows
select count(*) from RESERVATION;
spool off
-- exit

