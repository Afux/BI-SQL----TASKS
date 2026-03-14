spool queries.log
set serveroutput on
set echo on
-- Male line
    WITH
    lineage(generation, cv_father_c, cv_mother_c, otter_name_c, cv_c) AS 
    (SELECT 0, FATHER, MOTHER, NAME, CV
    FROM OTTER V
    WHERE CV = 10
    UNION ALL
    SELECT generation + 1, V2.FATHER, V2.MOTHER, V2.NAME, V2.CV
    FROM OTTER V2 INNER JOIN lineage L ON (L.cv_father_c = V2.CV)
    )
    -- Display lineage excluding original otter
    SELECT generation, otter_name_c FROM lineage WHERE NOT cv_c = 10; 
-- Female line
    WITH
    lineage(generation, cv_father_c, cv_mother_c, otter_name_c, cv_c) AS 
    (SELECT 0, FATHER, MOTHER, NAME, CV
    FROM OTTER V
    WHERE CV = 10
    UNION ALL
    SELECT generation + 1, V2.FATHER, V2.MOTHER, V2.NAME, V2.CV
    FROM OTTER V2 INNER JOIN lineage L ON (L.cv_mother_c = V2.CV)
    ) SELECT generation, otter_name_c FROM lineage WHERE NOT cv_c = 10; 
-- All ancestors
    WITH
    lineage(generation, cv_father_c, cv_mother_c, otter_name_c, cv_c) AS 
    (SELECT 0, FATHER, MOTHER, NAME, CV
    FROM OTTER V
    WHERE CV = 10
    UNION ALL
    SELECT generation + 1, V2.FATHER, V2.MOTHER, V2.NAME, V2.CV
    FROM OTTER V2 INNER JOIN lineage L ON (L.cv_father_c = V2.CV) OR (L.cv_mother_c = V2.CV) 
    )SELECT generation, otter_name_c FROM lineage WHERE NOT cv_c = 10; 
spool off
