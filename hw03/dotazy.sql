spool dotazy.log
set serveroutput on
set echo on
-- Muzska linie
    WITH
    rodokmen(generace,cv_otec_c, cv_matka_c, jmeno_vydry_c, cv_c) AS 
    (SELECT 0, OTEC, MATKA, JMENO, CV
    FROM VYDRA V
    WHERE CV = 10
    UNION ALL
    SELECT generace + 1, V2.OTEC ,V2.MATKA, V2.JMENO, V2.CV
    FROM VYDRA V2 INNER JOIN rodokmen R ON(R.cv_otec_c = V2.CV)
    )
    -- Vypis rodokmene bez puvodni vydry
    SELECT generace,jmeno_vydry_c FROM rodokmen WHERE NOT cv_c = 10; 
-- Zenska linie
    WITH
    rodokmen(generace,cv_otec_c, cv_matka_c, jmeno_vydry_c, cv_c) AS 
    (SELECT 0, OTEC, MATKA, JMENO, CV
    FROM VYDRA V
    WHERE CV = 10
    UNION ALL
    SELECT generace + 1, V2.OTEC ,V2.MATKA, V2.JMENO, V2.CV
    FROM VYDRA V2 INNER JOIN rodokmen R ON(R.cv_matka_c = V2.CV)
    ) SELECT generace,jmeno_vydry_c FROM rodokmen WHERE NOT cv_c = 10; 
-- Vsichni predci
    WITH
    rodokmen(generace,cv_otec_c, cv_matka_c, jmeno_vydry_c, cv_c) AS 
    (SELECT 0, OTEC, MATKA, JMENO, CV
    FROM VYDRA V
    WHERE CV = 10
    UNION ALL
    SELECT generace + 1, V2.OTEC ,V2.MATKA, V2.JMENO, V2.CV
    FROM VYDRA V2 INNER JOIN rodokmen R ON(R.cv_otec_c = V2.CV) OR (R.cv_matka_c = V2.CV) 
    )SELECT generace,jmeno_vydry_c FROM rodokmen WHERE NOT cv_c = 10; 
spool off
