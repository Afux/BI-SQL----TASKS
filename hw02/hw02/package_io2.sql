/*
IO_2: THERE MUST NOT BE TWO SCREENINGS ON THE SAME DATE IN THE SAME HALL
*/

CREATE OR REPLACE PACKAGE IO2 AUTHID CURRENT_USER AS

   m_screening_date   DATE;
   m_hallID           INTEGER;
   m_cnt              INTEGER;
   m_screeningID      INTEGER;

   PROCEDURE Insert_rec(SCREENING_DATE DATE, HALL_ID INTEGER);
   PROCEDURE Update_rec(ID INTEGER, SCREENING_DATE DATE, HALL_ID INTEGER);
   PROCEDURE Delete_rec(ID INTEGER);
   PROCEDURE fill_screenings_with_valid_data(AMOUNT INTEGER);
   FUNCTION isValid(screeningDate DATE) RETURN BOOLEAN;

END IO2;
/

CREATE OR REPLACE PACKAGE BODY IO2 AS

   
   PROCEDURE Insert_rec(SCREENING_DATE DATE, HALL_ID INTEGER) IS
   BEGIN
      SELECT COUNT(*) INTO m_screeningID FROM SCREENINGS;
      m_screeningID := m_screeningID+1;
      
      m_hallID := HALL_ID;
      IF isValid(SCREENING_DATE) = TRUE THEN
      INSERT INTO SCREENINGS VALUES(m_screeningID, SCREENING_DATE, HALL_ID);
      ELSE
      DBMS_OUTPUT.PUT_LINE('ERROR-IO2:THERE MUST NOT BE TWO SCREENINGS ON THE SAME DATE IN THE SAME HALL');
      END IF;
   END Insert_rec;
 
   PROCEDURE fill_screenings_with_valid_data(AMOUNT INTEGER) IS
    currID INTEGER;
    rowRecord SCREENINGS%ROWTYPE;
    rowInserted INTEGER;
    v_count INTEGER;
    
    TYPE T_NUMBERS IS TABLE OF INTEGER;
    m_hallIDs T_NUMBERS;
   
   BEGIN
   SELECT ID BULK COLLECT INTO m_hallIDs FROM HALLS;

    SELECT COUNT(*) INTO v_count FROM SCREENINGS;
        IF v_count = 0 THEN
            currID := 1;
        ELSE
         SELECT MAX(id) INTO currID FROM SCREENINGS;
         currID := currID + 1;
        END IF;

    DBMS_OUTPUT.PUT_LINE('Inserting into table "SCREENINGS" starting from id #' || currID);


   
    rowInserted := 0;
    FOR ind IN 1..AMOUNT LOOP
        rowRecord.id := currID;
        currID := currID + 1;
        rowRecord.screening_date := TRUNC (SYSDATE, 'MM');
        rowRecord.screening_date :=  rowRecord.screening_date + FLOOR(DBMS_RANDOM.value(1,1000));
        WHILE isValid(rowRecord.screening_date) = FALSE
         LOOP
            rowRecord.screening_date := TRUNC (SYSDATE, 'MM');
            rowRecord.screening_date :=  rowRecord.screening_date + FLOOR(DBMS_RANDOM.value(1,1000));
        END LOOP;
       
        rowRecord.HALL_ID :=  ROUND(DBMS_RANDOM.value(1,m_hallIDs.COUNT));
        
        INSERT INTO SCREENINGS VALUES rowRecord;
        rowInserted := rowInserted + sql%Rowcount;
        COMMIT;

    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Inserted ' || rowInserted || ' rows into "SCREENINGS"');
   END fill_screenings_with_valid_data;

   PROCEDURE Delete_rec(ID INTEGER) IS
   BEGIN
      DELETE FROM SCREENINGS WHERE ID = ID;
   END Delete_rec;

   PROCEDURE Update_rec(ID INTEGER, SCREENING_DATE DATE, HALL_ID INTEGER) IS
   BEGIN
      m_hallID := HALL_ID;
      IF isValid(SCREENING_DATE) = TRUE THEN
      UPDATE SCREENINGS SET SCREENING_DATE= SCREENING_DATE, HALL_ID=HALL_ID WHERE ID= ID;
      ELSE
      DBMS_OUTPUT.PUT_LINE('ERROR-IO2:THERE MUST NOT BE TWO SCREENINGS ON THE SAME DATE IN THE SAME HALL');
      END IF;
   END Update_rec;

   FUNCTION isValid(screeningDate DATE) RETURN BOOLEAN IS
   BEGIN
    
      SELECT COUNT(*) INTO m_cnt FROM SCREENINGS WHERE SCREENING_DATE = screeningDate AND HALL_ID = m_hallID;
      IF m_cnt >= 1 THEN
        RETURN FALSE;
      ELSE
        RETURN TRUE;
      END IF;
   END isValid;

END IO2;
/
