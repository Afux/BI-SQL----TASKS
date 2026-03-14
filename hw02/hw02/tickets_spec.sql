CREATE OR REPLACE PROCEDURE fill_tickets_with_screening_id(screeningID INTEGER) AUTHID CURRENT_USER AS

    m_currID INTEGER;    
    m_price INTEGER;
    m_seatNumber INTEGER;
    m_rowNumber INTEGER;
    m_saleDate DATE;
    m_screeningID INTEGER;
    m_discount INTEGER;
    m_tariffID INTEGER;
    
    TYPE T_NUMBERS IS TABLE OF INTEGER;
    m_screening_IDs T_NUMBERS;
    m_tariff_IDs T_NUMBERS;

    coll INTEGER;
    tmpVAR INTEGER;
    currInserted INTEGER;
    rowCnt INTEGER;
    m_hallID INTEGER;
    m_hallCapacity INTEGER;
    m_soldTicketsWithScreeningID INTEGER;


    tickets_cnt INTEGER;
    TMPS INTEGER;

BEGIN
    
    
   -- RECORD COUNT = HALL CAPACITY (WHERE SCREENING OCCURS) - SOLD TICKETS FOR GIVEN SCREENING 
    SELECT HALL_ID INTO m_hallID FROM SCREENINGS WHERE ID = screeningID;
    SELECT CAPACITY INTO m_hallCapacity FROM HALLS WHERE ID = m_hallID;
    SELECT COUNT(*) INTO m_soldTicketsWithScreeningID FROM TICKETS WHERE SCREENING_ID = screeningID;
    rowCnt := m_hallCapacity - m_soldTicketsWithScreeningID;
  



    currInserted := 0;
   
    SELECT ID BULK COLLECT INTO m_screening_IDs FROM SCREENINGS;
    SELECT ID BULK COLLECT INTO m_tariff_IDs FROM TARIFFS;


    SELECT COUNT(*) INTO tmpVAR FROM TICKETS;
        IF tmpVAR = 0 THEN
            m_currID := 1;
        ELSE
         SELECT MAX(ID) INTO m_currID FROM TICKETS;
         m_currID := m_currID + 1;
        END IF;

    LOOP
        
       
        m_screeningID := m_screening_IDs(FLOOR(DBMS_RANDOM.value(1, m_screening_IDs.COUNT)));
        m_tariffID := m_tariff_IDs(FLOOR(DBMS_RANDOM.value(1, m_tariff_IDs.COUNT)));
        SELECT DISCOUNT INTO m_discount FROM TARIFFS WHERE ID = m_tariffID;
        m_price := 400*(m_discount/100);
        m_seatNumber := FLOOR(DBMS_RANDOM.value(1,30));
        m_rowNumber :=FLOOR(DBMS_RANDOM.value(1,10));
        m_saleDate := TRUNC (SYSDATE, 'MM')+ FLOOR(DBMS_RANDOM.value(1,1000));
       
        SELECT COUNT(*) INTO coll FROM TICKETS WHERE  SCREENING_ID = m_screeningID;
        INSERT INTO TICKETS VALUES (m_currID,m_tariffID, m_price, m_seatNumber,m_rowNumber,m_saleDate,screeningID);
        m_currID := m_currID+1;
        currInserted:=currInserted+1;
        EXIT WHEN currInserted = rowCnt ;

    END LOOP;

    SELECT COUNT(*) INTO TMPS FROM TICKETS ;
    SELECT COUNT(*) INTO tickets_cnt FROM TICKETS WHERE SCREENING_ID = screeningID;

    DBMS_OUTPUT.PUT_LINE('Inserted ' || TMPS || ' rows into "TICKETS"' || ', hall id: ' || m_hallID || ' capacity ' || m_hallCapacity || ' sold ' || tickets_cnt);

END fill_tickets_with_screening_id;
/