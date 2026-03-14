spool test-procedure.log
set serveroutput on
set echo on

@./procedure.sql

BEGIN

  -- Otter Iason -- male
  ancestry_line('Iason', 'male');
   -- Otter Iason -- female
  ancestry_line('Iason', 'female');
  -- Otter Iason -- both
  ancestry_line('Iason', 'both');
    -- Otter Zoran -- both
  ancestry_line('Zoran', 'both');
    -- Otter Celestyn -- both
  ancestry_line('Celestyn', 'both');
END;
/
spool off;