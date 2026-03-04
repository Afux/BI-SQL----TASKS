-- vytvoreni databaze
-- staci mi 3 tabulky
-- jedna z nich je vztahova a implementuje vztah M:N
-- muzete pouzit vetsi databazi, treba inspirovanou vasi semestralkou
-- bude se vam hodit pro 2. ulohu


-- oracle stale nepodporuje
-- DRROP TABLE <tablename> IF EXISTS;
-- takze, zkratka dostaneme 3x chybu pri prvnim spusteni...

DROP TABLE c_OrderItem;
DROP TABLE c_FoodCatalog;
DROP TABLE c_OrderEntity;

CREATE TABLE c_FoodCatalog (
    id                  INTEGER NOT NULL,
    name                VARCHAR2(64) NOT NULL,
    packagesize         NUMBER NOT NULL,
    packageunit         VARCHAR2(3) NOT NULL,
    nutritionproteins   NUMBER NOT NULL,
    nutritioncarbo      NUMBER NOT NULL,
    nutritionfats       NUMBER NOT NULL
);

ALTER TABLE c_FoodCatalog ADD CONSTRAINT c_FoodCatalog_pk PRIMARY KEY ( id );

CREATE TABLE c_OrderEntity (
    id           INTEGER NOT NULL,
    peopleName   VARCHAR2(64) NOT NULL,
    createdate   DATE NOT NULL
);

ALTER TABLE c_OrderEntity ADD CONSTRAINT c_OrderEntity_pk PRIMARY KEY ( id );

CREATE TABLE c_OrderItem (
    orderEntity_id   INTEGER NOT NULL,
    foodCatalog_id   INTEGER NOT NULL,
    quantity         INTEGER NOT NULL
);

ALTER TABLE c_OrderItem ADD CONSTRAINT c_OrderItem_pk PRIMARY KEY ( orderEntity_id, foodCatalog_id );

ALTER TABLE c_OrderItem
    ADD CONSTRAINT related_order FOREIGN KEY ( orderEntity_id )
        REFERENCES c_OrderEntity ( id );

ALTER TABLE c_OrderItem
    ADD CONSTRAINT related_catalog FOREIGN KEY ( foodCatalog_id )
        REFERENCES c_FoodCatalog ( id );
