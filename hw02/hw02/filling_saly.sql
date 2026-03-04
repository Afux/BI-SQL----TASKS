CREATE OR REPLACE PROCEDURE fill_saly(rowCnt INTEGER) AUTHID CURRENT_USER AS
    
    m_currID INTEGER;
    m_rowRecord SAL%ROWTYPE;
    rowInserted INTEGER;
    V_POM INTEGER;
    TYPE T_NAME IS VARRAY(5) OF VARCHAR2(64);
    m_screenTypes T_NAME := T_NAME(
        'STANDART',
        'IMAX',
        '4DX',
        '70mm',
        '3D'
    );


BEGIN
    SELECT COUNT(*) INTO V_POM FROM SAL;
        IF V_POM = 0 THEN
            m_currID := 1;
        ELSE
         SELECT MAX(id) INTO m_currID FROM SAL;
         m_currID := m_currID + 1;
        END IF;

    DBMS_OUTPUT.PUT_LINE('Vkladani do tabulky "SALY" zacina od id #' || m_currID);
    
    rowInserted := 0;

    FOR ind IN 1..rowCnt LOOP
        m_rowRecord.ID := m_currID;
        m_rowRecord.CISLO_SALU := m_currID;
        m_currID := m_currID + 1;
        m_rowRecord.KAPACITA := FLOOR(DBMS_RANDOM.value(30,400));
        m_rowRecord.TYP_PLATNA := m_screenTypes(FLOOR(DBMS_RANDOM.value(1,5)));
        INSERT INTO SAL VALUES m_rowRecord;
        rowInserted := rowInserted + sql%Rowcount;
        COMMIT;
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Do tabulky "SAL" vlozeno ' || rowInserted || ' radek');

END fill_saly;
/