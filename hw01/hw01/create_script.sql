DROP TABLE REZERVACE;
DROP TABLE PROMITANI;
DROP TABLE OSOBA;

CREATE TABLE PROMITANI (
    id                      INTEGER NOT NULL,
    datum_promitani   DATE NOT NULL
);

ALTER TABLE PROMITANI ADD CONSTRAINT PROMITANI_PK PRIMARY KEY ( id );

CREATE TABLE Rezervace (
    id_rezervace  INTEGER NOT NULL,
    id_osoby      INTEGER NOT NULL,
    id_promitani  INTEGER NOT NULL,
    pocetOsob     INTEGER NOT NULL,
    jeZaplacena   INTEGER NOT NULL
);

ALTER TABLE REZERVACE ADD CONSTRAINT REZERVACE_PK PRIMARY KEY ( id_rezervace );

CREATE TABLE Osoba (
    id         INTEGER NOT NULL,
    jmeno      VARCHAR(64) NOT NULL,
    prijmeni   VARCHAR(64) NOT NULL
);

ALTER TABLE Osoba ADD CONSTRAINT Osoba_pk PRIMARY KEY ( id );

ALTER TABLE Rezervace
    ADD CONSTRAINT related_osoba FOREIGN KEY ( id_osoby )
        REFERENCES Osoba ( id );

ALTER TABLE Rezervace
    ADD CONSTRAINT related_promitani FOREIGN KEY ( id_promitani )
        REFERENCES Promitani ( id );
