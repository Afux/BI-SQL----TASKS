# Oracle PL/SQL - procedury pro generování dat

## Cíle
* Vyzkoušet si napsat procedury pro plnění daty pro dvě vhodně zvolené tabulky a jednu vztahovou mezi nimi.

## Zadání
* Vymyslete si 3 tabulky z nichž jedna je vztahová a implementuje vztah M:N mezi zbylými dvěma.
* Každá tabulka bude mít definovaný primární klíč.
* Vztahová tabulka bude mít dva cizí klíče, které odkazují do příslušných tabulek.
* Parametrem je vždy počet řádek, které se mají vygenerovat.
* Vztahovou tabulku musíte plnit tak, že náhodně vybíráte záznamy z tabulek, na které se odkazuje cizím klíčem.

* pro jejich generování pseudonáhodných dat používejte [package **DBMS_RANDOM**](https://docs.oracle.com/database/121/TTPLP/d_random.htm#TTPLP71231)
* Lze ho použít pro generování obyč. tabulek i těch vztahových.

## Realizace
* Podívejte se do adresáře **vzor**, který je součástí tohoto repozitáře.
* Důležité je, abyste měli pro své řešení svůj skript **run-me.sql**, který vygeneruje **run-me.log**.
* Skript **run-me.log** je součástí vašeho odevzdání.

## Hodnocení
* Projdu si skripty run-me.sql a další skripty, které vytvářejí databázi a procedury.
* Podívám se na skript run-me.log, abych viděl, jak vypadá váš výstup.
* Zejména budu hodnotit, jestli je celé řešení ze skriptu dobře srozumitelné a kompletní.
* Náhodně, nebo, když budu mít pochybnosti, že váš skript funguje, si ho spustím.
* Skript run-me.sql musí být spustitelný opakovaně (nezapomeňte promazat databázi než ji znovu vytovříte)

## Bodování
* Za tuto úlohu můžete získat až 9 bodů.
* Po odevzdání můžete v gitlabu IGA systému udělat issue s požadavkem na ohodnocení a přiřadit mi ho.


