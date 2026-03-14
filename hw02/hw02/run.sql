spool run-me.log
set serveroutput on
set echo on

-- create database objects
@./create_script.sql
@./fill_screenings.sql
@./fill_people.sql
@./fill_reservations.sql
@./fill_tariffs.sql
@./fill_tickets.sql
@./fill_halls.sql
@./tickets_spec.sql;
@./io1.sql;
@./package_io2.sql;


/*
IO_1: NUMBER OF SOLD TICKETS FOR A SCREENING MUST NOT EXCEED THE HALL CAPACITY
IO_2: THERE MUST NOT BE TWO SCREENINGS ON THE SAME DATE IN THE SAME HALL
*/

DECLARE
CURR_TICKET_ID INTEGER;
POM INTEGER;
CURR_DATE DATE := CURRENT_DATE();
begin

    -- Populate helper data
    fill_tariffs();
    fill_halls(20);
    fill_people(20);
    
     -- Positive scenario for IO2: insert screenings with unique (date, hall)
    IO2.fill_screenings_with_valid_data(50);
    
    -- Negative scenario for IO2 using package - try to insert two identical records
    IO2.Insert_rec(CURRENT_DATE(),2);
    IO2.Insert_rec(CURRENT_DATE(),2);
    -- Second insert should be rejected; count of screenings on today's date in hall 2 stays 1
    SELECT COUNT(*) INTO POM FROM SCREENINGS WHERE SCREENING_DATE = CURR_DATE AND HALL_ID = 2;
    DBMS_OUTPUT.PUT_LINE( POM );
    
    -- Populate helper data
    fill_reservations(10);

    -- Positive scenario for IO1 - insert 15 valid tickets (min hall capacity is 30)
    fill_tickets_with_valid_data(15);

 
   -- Negative scenario for IO1 - fill hall capacity for screening with ID = 9
    fill_tickets_with_screening_id(9);

    -- Inserting another ticket for screening ID = 9 should fire the trigger
    SELECT COUNT(*) INTO  CURR_TICKET_ID FROM TICKETS;
    CURR_TICKET_ID := CURR_TICKET_ID+1;
    INSERT INTO TICKETS VALUES (CURR_TICKET_ID, 1, 400, 2, 4, CURR_DATE, 9);


end;
/
spool off
-- exit

