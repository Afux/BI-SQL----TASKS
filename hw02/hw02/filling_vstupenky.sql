CREATE OR REPLACE PROCEDURE fill_vstupenky_with_valid_data(rowCnt INTEGER) AUTHID CURRENT_USER AS

    m_currID INTEGER;    
    m_cena INTEGER;
    m_cisloSedadla INTEGER;
    m_cisloRady INTEGER;
    m_datumProdeje DATE;
    m_promitaniID INTEGER;
    m_sleva INTEGER;
    m_tarifID INTEGER;
    
    TYPE T_NUMBERS IS TABLE OF INTEGER;
    m_promitani_IDs T_NUMBERS;
    m_tarif_IDs T_NUMBERS;

    coll INTEGER;
    tmpVAR INTEGER;
    currInserted INTEGER;


    TMPS INTEGER;

BEGIN



    currInserted := 0;
   
    SELECT ID BULK COLLECT INTO m_promitani_IDs FROM PROMITANI;
    SELECT ID BULK COLLECT INTO m_tarif_IDs FROM TARIFY;


    SELECT COUNT(*) INTO tmpVAR FROM VSTUPENKY;
        IF tmpVAR = 0 THEN
            m_currID := 1;
        ELSE
         SELECT MAX(ID) INTO m_currID FROM VSTUPENKY;
         m_currID := m_currID + 1;
        END IF;

    LOOP
        
        m_promitaniID := m_promitani_IDs(FLOOR(DBMS_RANDOM.value(1, m_promitani_IDs.COUNT)));
        m_tarifID := m_tarif_IDs(FLOOR(DBMS_RANDOM.value(1, m_tarif_IDs.COUNT)));
        SELECT SLEVA INTO m_sleva FROM TARIFY WHERE ID = m_tarifID;
        m_cena := 400*(m_sleva/100);
        m_cisloSedadla := FLOOR(DBMS_RANDOM.value(1,30));
        m_cisloRady :=FLOOR(DBMS_RANDOM.value(1,10));
        m_datumProdeje := TRUNC (SYSDATE, 'MM')+ FLOOR(DBMS_RANDOM.value(1,1000));
            INSERT INTO VSTUPENKY VALUES (m_currID,m_tarifID, m_cena, m_cisloSedadla,m_cisloRady,m_datumProdeje,m_promitaniID);
            m_currID := m_currID+1;
            currInserted:=currInserted+1;
        EXIT WHEN currInserted = rowCnt ;

    END LOOP;

    SELECT COUNT(*) INTO TMPS FROM VSTUPENKY ;
   

    DBMS_OUTPUT.PUT_LINE('Do tabulky "VSTUPENKY" vlozeno ' || TMPS || ' radek');

END fill_vstupenky_with_valid_data;
/