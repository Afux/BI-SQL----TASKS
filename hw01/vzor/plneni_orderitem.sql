-- vytvoreni procedury, ktera plni vztahovou tabulku
-- plni ji na zaklade pseudonahodneho vyberu klici z tabulek, na ktere je vazana
-- pres cizi klic
CREATE OR REPLACE PROCEDURE fill_c_orderItem(relCount INTEGER) AUTHID CURRENT_USER IS
    cIdx INTEGER;
    orderId INTEGER;
    catalogId INTEGER;
    quantity INTEGER;

    TYPE T_NUMBERS IS TABLE OF INTEGER;
    orderIdList T_NUMBERS;
    catalogIdList T_NUMBERS;

    relCountRemain INTEGER;
    rowInserted INTEGER;
    exCnt INTEGER;

BEGIN
    EXECUTE IMMEDIATE 'DELETE FROM "C_ORDERITEM"';
    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Tbl "c_OrderItem" promazana');

    rowInserted := 0;

    -- nacteni seznamu idcek
    SELECT id BULK COLLECT INTO orderIdList FROM C_ORDERENTITY;
    SELECT id BULK COLLECT INTO catalogIdList FROM C_FOODCATALOG;

    relCountRemain := relCount;

    WHILE (relCountRemain > 0) LOOP

        -- prirazeni nahodnych idcek
        orderId := orderIdList(FLOOR(DBMS_RANDOM.value(1, orderIdList.COUNT)));
        catalogId := catalogIdList(FLOOR(DBMS_RANDOM.value(1, catalogIdList.COUNT)));
        quantity := ROUND(DBMS_RANDOM.value(1, 20));

        -- hledani pripadne kolize
        SELECT COUNT(*) INTO exCnt FROM C_ORDERITEM
        WHERE orderEntity_id = orderId AND foodCatalog_id = catalogId;

        IF (exCnt = 0) THEN
            INSERT INTO C_ORDERITEM VALUES (orderId, catalogId, quantity);
            rowInserted := rowInserted + sql%Rowcount;
            COMMIT;

            -- nebyla nalezena kolize - zbyva o jedna mene zaznamu
            relCountRemain := relCountRemain - 1;
        END IF;

    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Do vztahove tbl "c_OrderItem" vlozeno ' || rowInserted || ' radek');

END fill_c_orderItem;
/

