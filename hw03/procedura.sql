CREATE OR REPLACE PROCEDURE rodova_linie (p_jmeno VARCHAR2, p_typ  VARCHAR2)
AS
    m_existuje NUMBER;
    m_cislo_vydry NUMBER;
    m_existuje_rodokmen NUMBER;
    
    CURSOR rodokmen_cur (cislo_vydry NUMBER, linie VARCHAR2) IS
        -- Dotaz z "dotazy.sql"
        WITH rodokmen(generace,cv_otec_c, cv_matka_c, jmeno_vydry_c, cv_c) AS 
            (SELECT 0, OTEC, MATKA, JMENO, CV
            FROM VYDRA V
            WHERE cv = cislo_vydry
            UNION ALL
            SELECT generace + 1, V2.OTEC ,V2.MATKA, V2.JMENO, V2.CV 
            FROM VYDRA V2 INNER JOIN rodokmen R ON
                (
                    (linie = 'mužská' AND (R.cv_otec_c = V2.CV)) OR
                    (linie = 'ženská' AND  (R.cv_matka_c = V2.CV)) OR 
                    (linie = 'obě' AND ((R.cv_otec_c = V2.CV) OR (R.cv_matka_c = V2.CV)))
                )
            )
        SELECT generace, jmeno_vydry_c, cv_c FROM rodokmen WHERE NOT cv_c = cislo_vydry;

BEGIN
     m_existuje_rodokmen := 0;
    DBMS_OUTPUT.PUT_LINE( 'Vypis rodokmene vydry: '||p_jmeno||', linie = '|| p_typ );
     -- Kontrola zda vydra s takovym jmenem existuje
    SELECT COUNT(*) INTO m_existuje FROM vydra WHERE jmeno = p_jmeno;
    IF m_existuje = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Vydra ' || p_jmeno || ' neexistuje.');
    
    ELSE
        -- Prirazeni cisla vydry na zaklade jmena
        SELECT CV INTO m_cislo_vydry FROM vydra WHERE jmeno = p_jmeno;
        FOR cur_record IN rodokmen_cur(m_cislo_vydry, p_typ)
        LOOP
        DBMS_OUTPUT.PUT_LINE( 'Generace: '||cur_record.generace
        ||', Jmeno: '||cur_record.jmeno_vydry_c);
        m_existuje_rodokmen := 1;
        END LOOP;
        IF m_existuje_rodokmen = 0 THEN
            DBMS_OUTPUT.PUT_LINE( 'Rodokmen vydry: '||p_jmeno||' nelze sestavit.');
        END IF;

    END IF;
    
END;
/
