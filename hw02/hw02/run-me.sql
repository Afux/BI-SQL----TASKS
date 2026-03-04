spool run-me.log
set serveroutput on
set echo on

-- vytvoreni databaze
@./create_script.sql
@./filling_promitani.sql
@./filling_osoby.sql
@./filling_rezervace.sql
@./filling_tarify.sql
@./filling_vstupenky.sql
@./filling_saly.sql
@./vstupenky_spec.sql;
@./IO1.sql;
@./pckgIO2.sql;


/*
IO_1: POČET PRODANÝCH VSTUPENEK NA PROMITANI NESMÍ BÝT VĚTŠÍ NĚŽ JE KAPACITA SALU
IO_2: NESMÍ EXISTOVAT DVĚ PROMÍTANÍ VE STEJNÝ DATUM, VE STEJNÉM SÁLE (Předpokládejme, že se v sále promítá celý den)
*/

DECLARE
CURR_VSTUPENKA_ID INTEGER;
POM INTEGER;
CURR_DATE DATE := CURRENT_DATE();
begin

    -- Plnení pomocné DB
    fill_tarify();
    fill_saly(20);
    fill_osoby(20);
    
     -- Pozitivní scénář pro IO2, vkládání promítaní s unikatní dvojicí (datum, číslo sálu)
    IO2.fill_promitani_with_valid_data(50);
    
    -- Negativní scénář pro IO2 pomocí package - přidání dvou "stejných" záznamů
    IO2.Insert_rec(CURRENT_DATE(),2);
    IO2.Insert_rec(CURRENT_DATE(),2);
    -- Záznam se nepřidal, počet promítaní v sále č. dvě s dnešním datumem je stále 1
    SELECT COUNT(*) INTO POM FROM PROMITANI  WHERE DATUM_PROMITANI = CURR_DATE AND ID_SALU = 2;
    DBMS_OUTPUT.PUT_LINE( POM );
    
    -- Plnení pomocné DB
    fill_rezervace(10);

    -- Pozitivní scénář pro IO1 - Přida se 15 validních vstupenek, minimální kapacita sálu je 30
    fill_vstupenky_with_valid_data(15);

 
   -- Negativnní scénář pro IO1 - Naplní se maximalní kapacita na promitani s ID = 9
    fill_vstupenky_with_promitaniID(9);

    -- Vložení další vstupenky na promitaní s ID = 9 spustí trigger
    SELECT COUNT(*) INTO  CURR_VSTUPENKA_ID FROM VSTUPENKY;
    CURR_VSTUPENKA_ID := CURR_VSTUPENKA_ID+1;
    INSERT INTO VSTUPENKY VALUES (CURR_VSTUPENKA_ID, 1, 400, 2, 4, CURR_DATE, 9);


end;
/
spool off
-- exit

