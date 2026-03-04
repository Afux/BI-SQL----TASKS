spool run-me.log
set serveroutput on
set echo on

-- vytvoreni databaze
@./create_script.sql
@./filling_promitani.sql
@./filling_osoby.sql
@./filling_rezervace.sql
-- Stav před plněním, vše na 0
select count(*) from OSOBA;

select count(*) from PROMITANI;
begin

    fill_promitani(20);
    fill_osoby(20);
    FILL_REZERVACE(10);

end;
/
-- Nových 20 záznamů
select count(*) from OSOBA;
-- Nových 20 záznamů
select count(*) from PROMITANI;
-- Nových 10 záznamů
select count(*) from REZERVACE;
spool off
-- exit

