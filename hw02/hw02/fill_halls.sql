CREATE OR REPLACE PROCEDURE fill_halls(rowCnt INTEGER) AUTHID CURRENT_USER AS
    
    m_currID INTEGER;
    m_rowRecord HALLS%ROWTYPE;
    rowInserted INTEGER;
    v_count INTEGER;
    TYPE T_NAME IS VARRAY(5) OF VARCHAR2(64);
    m_screenTypes T_NAME := T_NAME(
        'STANDARD',
        'IMAX',
        '4DX',
        '70mm',
        '3D'
    );


BEGIN
    SELECT COUNT(*) INTO v_count FROM HALLS;
        IF v_count = 0 THEN
            m_currID := 1;
        ELSE
         SELECT MAX(id) INTO m_currID FROM HALLS;
         m_currID := m_currID + 1;
        END IF;

    DBMS_OUTPUT.PUT_LINE('Inserting into table "HALLS" starting from id #' || m_currID);
    
    rowInserted := 0;

    FOR ind IN 1..rowCnt LOOP
        m_rowRecord.ID := m_currID;
        m_rowRecord.HALL_NUMBER := m_currID;
        m_currID := m_currID + 1;
        m_rowRecord.CAPACITY := FLOOR(DBMS_RANDOM.value(30,400));
        m_rowRecord.SCREEN_TYPE := m_screenTypes(FLOOR(DBMS_RANDOM.value(1,5)));
        INSERT INTO HALLS VALUES m_rowRecord;
        rowInserted := rowInserted + sql%Rowcount;
        COMMIT;
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Inserted ' || rowInserted || ' rows into "HALLS"');

END fill_halls;
/