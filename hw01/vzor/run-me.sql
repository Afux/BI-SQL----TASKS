-- tento skript vykona veskerou praci

-- vytvori databazi
-- vytvori procedury

-- demonstruje spusteni procedury s ocekavanymi vysledky

-- nezapomente u kazdeho testu napsat v komentari, co se ocekava
-- aby kontrola byla snadna



spool ./run-me.log
set serveroutput on
set echo on


-- Skript, ktery otestuje celou ulohu
-- vcetne vytvoreni databaze
-- a vytvoreni PL/SQL kodu, ktery ulohu implementuje

-- autor Michal Valenta (valenta)

-- vytvoreni databaze

@./create.sql

-- vytvoreni plnicich prcedur


@./plneni_foodcatalog.sql

@./plneni_orderentity.sql

-- tato prcedura plni vztahovou tabulku c_orderitem
-- v ni se nahodne vybiraji data z tabulek c_footcatalog a c_oderentity

@./plneni_orderitem.sql


-- kontrola procedur



-- TABULKA C_FOOTKATALOG

    select count(*) from c_foodcatalog;
    -- ocekava se 0 radku

begin
    -- plneni s promazanim (druhy parametr)
    fill_c_foodCatalog(20, True);
    -- plneni bez promazani (druhý parametr)
    fill_c_foodCatalog(20, False);
end;
/

    select count(*) from c_foodcatalog;
    -- očekkava se 40 radku

-- TABULKA C_ORDERENTITY

    select count(*) from c_orderentity;
    -- ocekava se 0 radku

begin
    fill_c_orderEntity(100);
end;
/
   select count(*) from c_orderentity;
    -- ocekava se 100 radku

-- VZTAHOVA TABULKA C_ORDERITEM

    select count(*) from c_orderitem;
    -- ocekava se 0 radku

begin
    fill_c_orderItem(500);
end;
/
    select count(*) from c_orderitem;
    -- ocekava se 0 radku

spool off
-- exit
