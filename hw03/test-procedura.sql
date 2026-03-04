spool test-procedura.log
set serveroutput on
set echo on
BEGIN

  -- Vydry Iason -- muzska
  rodova_linie('Iason', 'mužská');
   -- Vydry Iason -- zenska
  rodova_linie('Iason', 'ženská');
  -- Vydry Iason -- obe
  rodova_linie('Iason', 'obě');
    -- Vydry Zoran -- obe
  rodova_linie('Zoran', 'obě');
    -- Vydry Celestyn -- obe
  rodova_linie('Celestyn', 'obě');
END;
/
spool off;