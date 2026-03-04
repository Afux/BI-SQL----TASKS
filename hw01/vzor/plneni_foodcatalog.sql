-- vytvoreni precedury, ktera plni tabulku c_footcatalog


CREATE OR REPLACE PROCEDURE fill_c_foodCatalog(rowsNum INTEGER, doTruncate BOOLEAN) AUTHID CURRENT_USER IS
    startId INTEGER;
    prepRow C_FOODCATALOG%ROWTYPE; -- objekt s properties radku tabulky
    rndNum NUMBER;
    rowInserted INTEGER;

    TYPE T_NAME IS VARRAY(20) OF VARCHAR2(64);
    names T_NAME := T_NAME(
        'Perlička',
        'Mini kuřátko',
        'Světničkové kuře prsní řízky',
        'Toms Pizza Picante',
        'Angelato Zmrzlina pistáciová',
        'Míša Protein Tvaroh zmrzlina v kelímku',
        'Angelato Sorbet mango',
        'G7 Čokoládový sorbet',
        'Řeznická šunka',
        'Teekanne Čaj průdušky a plíce',
        'Vlašské ořechy',
        'Rasochovy brambory',
        'Mandarinky chemicky neošetřené',
        'Hruška červená',
        'Mandarinky s lístkem',
        'Okurka hadovka',
        'La Parcela Rajčata',
        'Brambora konzumní',
        'Sójový nápoj',
        'Sýr s bylinkami'
    );

BEGIN
    IF (doTruncate) THEN
        -- vkladani kompletne novych zaznamu
        EXECUTE IMMEDIATE 'DELETE FROM "C_FOODCATALOG"';
        --EXECUTE IMMEDIATE 'TRUNCATE TABLE "C_FOODCATALOG"';
        COMMIT;

        DBMS_OUTPUT.PUT_LINE('Tbl "c_FoodCatalog" promazana');

        startId := 1;

    ELSE
        -- pridani zaznamu
        SELECT MAX(id) INTO startId FROM C_FOODCATALOG;
        startId := startId + 1;

        DBMS_OUTPUT.PUT_LINE('Vkladani do "c_FoodCatalog" zacina od id #' || startId);

    END IF;

    rowInserted := 0;

    FOR cIdx IN 1..rowsNum LOOP
        prepRow.ID := startId;
        startId := startId + 1;

        prepRow.NAME := names(FLOOR(DBMS_RANDOM.value(1,20)));
        prepRow.PACKAGESIZE := DBMS_RANDOM.value(100, 2000) / 10.0;

        -- ruzne jednotky
        CASE ROUND(DBMS_RANDOM.value(1, 3))
            WHEN 1 THEN
                prepRow.PACKAGEUNIT := 'Kg';
                prepRow.PACKAGESIZE := DBMS_RANDOM.value(10, 100) / 10.0;

            WHEN 2 THEN
                prepRow.PACKAGEUNIT := 'g';
                prepRow.PACKAGESIZE := DBMS_RANDOM.value(100, 2000) / 10.0;

            WHEN 3 THEN
                prepRow.PACKAGEUNIT := 'Ks';
                prepRow.PACKAGESIZE := ROUND(DBMS_RANDOM.value(5, 30));
        END CASE;

        -- ziviny generovany tak, aby daly v souctu 100%
        rndNum := DBMS_RANDOM.value(0, 1000) / 10.0;
        prepRow.NUTRITIONCARBO := rndNum;

        rndNum := DBMS_RANDOM.value(0, 1000.00 - (prepRow.NUTRITIONCARBO * 10.0)) / 10.0;
        prepRow.NUTRITIONFATS := rndNum;

        prepRow.NUTRITIONPROTEINS := 100.0 - prepRow.NUTRITIONCARBO - prepRow.NUTRITIONFATS;

        INSERT INTO C_FOODCATALOG VALUES prepRow;
        rowInserted := rowInserted + sql%Rowcount;
        COMMIT;

    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Do tbl "c_FoodCatalog" vlozeno ' || rowInserted || ' radek');

END fill_c_foodCatalog;
/

