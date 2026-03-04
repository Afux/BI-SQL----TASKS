-- vytvoreni procedury, ktera plni tabulku c_order_entity

CREATE OR REPLACE PROCEDURE fill_c_orderEntity(rowsNum INTEGER) AUTHID CURRENT_USER IS
    TYPE T_RECS IS TABLE OF C_ORDERENTITY%ROWTYPE;
    recs T_RECS;
    cIdx INTEGER;
    numToIns INTEGER;
    insStep INTEGER;
    pKey INTEGER;

    TYPE T_NAME IS VARRAY(15) OF VARCHAR2(64);
    names T_NAME := T_NAME(
        'Miloš',
        'Zora',
        'Ingrid',
        'Otilie',
        'Otýlie',
        'Zdislava',
        'Zdeslava',
        'Robin',
        'Marika',
        'Hynek',
        'Nela',
        'Blažej',
        'Jarmila',
        'Dobromila',
        'Vanda'
    );
    surNames T_NAME := T_NAME(
        'Svoboda',
        'Novotná',
        'Novotný',
        'Dvořáková',
        'Dvořák',
        'Černá',
        'Černý',
        'Procházková',
        'Procházka',
        'Kučerová',
        'Kučera',
        'Veselá',
        'Veselý',
        'Horáková',
        'Marková'
    );

BEGIN
    EXECUTE IMMEDIATE 'DELETE FROM "C_ORDERENTITY"';
    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Tbl "c_OrderEntity" promazana');

    numToIns := rowsNum;
    insStep := 10; -- delka kroku
    pKey := 1;

    WHILE (numToIns > 0) LOOP
        IF (insStep >= numToIns) THEN
            insStep := numToIns; -- uz zbyva mene zaznamu nez je krok
        END IF;

        recs := T_RECS();

        FOR cIdx IN 1..insStep LOOP

            recs.extend(1);

            recs(cIdx).ID := pKey;
            pKey := pKey + 1;

            recs(cIdx).PEOPLENAME := names(FLOOR(DBMS_RANDOM.value(1,15))) || ' ' || surNames(FLOOR(DBMS_RANDOM.value(1,15)));
            recs(cIdx).CREATEDATE := CURRENT_DATE;

        END LOOP;

        -- nalyti zaznamu v davce
        FORALL cIdx IN INDICES OF recs SAVE EXCEPTIONS
            INSERT INTO C_ORDERENTITY VALUES recs(cIdx);
        DBMS_OUTPUT.PUT_LINE('Do tbl "c_OrderEntity" vlozeno ' || sql%Rowcount || ' radek');
        COMMIT;

        numToIns := numToIns - insStep;
    END LOOP;
END fill_c_orderEntity;
/


