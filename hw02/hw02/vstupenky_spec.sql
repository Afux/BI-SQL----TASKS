CREATE OR REPLACE PROCEDURE fill_vstupenky_with_promitaniID(promitaniID INTEGER) AUTHID CURRENT_USER AS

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
    rowCnt INTEGER;
    m_salID INTEGER;
    m_salCapacity INTEGER;
    m_soldTicketsWithPromitaniID INTEGER;


    vstupenky_cnt INTEGER;
    TMPS INTEGER;

BEGIN
    
    
   -- POCET ZAZNAMU = KAPACITA SÁLU, VE KTERÉM SE KONÁ PROMÍTANÍ S ID:N - POCET PRODANYCH VBSTUPENEK NA PROMITANI S ID:N 
    SELECT ID_SALU INTO m_salID FROM PROMITANI WHERE ID = promitaniID;
    SELECT KAPACITA INTO m_salCapacity FROM SAL WHERE ID = m_salID;
    SELECT COUNT(*) INTO m_soldTicketsWithPromitaniID FROM VSTUPENKY WHERE ID_PROMITANI = promitaniID;
    rowCnt:= m_salCapacity - m_soldTicketsWithPromitaniID;
  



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
       
        SELECT COUNT(*) INTO coll FROM VSTUPENKY WHERE  ID_PROMITANI = m_promitaniID;
        INSERT INTO VSTUPENKY VALUES (m_currID,m_tarifID, m_cena, m_cisloSedadla,m_cisloRady,m_datumProdeje,promitaniID);
        m_currID := m_currID+1;
        currInserted:=currInserted+1;
        EXIT WHEN currInserted = rowCnt ;

    END LOOP;

    SELECT COUNT(*) INTO TMPS FROM VSTUPENKY ;
    SELECT COUNT(*) INTO vstupenky_cnt FROM VSTUPENKY WHERE ID_PROMITANI = promitaniID;

    DBMS_OUTPUT.PUT_LINE('Do tabulky "VSTUPENKY" vlozeno ' || TMPS || ' radek' || ', do sálu č: ' || m_salID || ' s kapacitou ' || m_salCapacity || ' je prodáno ' || vstupenky_cnt);

END fill_vstupenky_with_promitaniID;
/