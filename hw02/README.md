# Oracle PL/SQL - implementace složitějších IO

## Cíle

* Integritní omezení (IO) jsou tvrzení o datech, která musí databáze splňovat. Jaká data jsou v DB povolena a jaká ne. Problematiku již znáte ze svých semestrálek BI-DBS.
* Pokud to lze, snažíme se je implementovat pomocí standardních prostředků databáze (SQL v našem případě). Takovým IO říkáme **deklarativní**. Jsou to **domény atributů**, **NOT NULL**, **PRIMARY | UNIQUE | FOREIGN KEY** a **CHECK**.
    * Tohle jste dělali v semestrálce z BI-DBS.
* Pokud to nelze, musíme využít dalších prostředků na straně DB serveru - konkrétně **TRIGGERS | PACKAGES | PROCEDURES | FUNCTIONS** v případě PL/SQL nebo implementovat taková IO až na úrovni aplikace (což může přinášet komplikace).
    * Taková IO jste v semestrálce z BI-DBS nechali pouze na úrovni popisu při tvorbě ER schématu a dále jste je neřešili.
* Cílem tohoto úkolu je nad vaším vlastním schématem formulovat dvě složitější integritní omezení. Jedno implementovat pomocí **TRIGGERU** a jedno pomocí **PACKAGE** v jazyku PL/SQL.
    * Můžete (ale nemusíte) implementovat právě ta IO, která jste v semestrálce z BI-DBS neřešili a nechali je jen na úrovni návrhu.

## Zadání

* Ve svém schématu zformulujte **dvě složitější IO (taková, která nejde implementovat deklativně v SQL)**.
* Jedno z nich implementujte pomocí **TRIGGER**u v PL/SQL.
* Druhé implementujte pomocí **PACKAGE** v PL/SQL. Zde si musíte uvědomit:
    * že uživateli/aplikaci (v praxi) zakážete přímé DML operace nad dotčenou tabulkou/tabulkami,
    * to v našem školním prostředí nedokážete proto si to jen myslete,
    * a místo toho mu poskytnete **PACKAGE**, který bude mít funkce/procedury, kterými tyto **DML operace nahradíte**.
* Pro implementaci každého IO vypracujte **testovací scénář** (prakticky unit test), kterým ověříte, že vaše řešení
    * **funguje v pozitivním** (data na vstupu či při změnách jsou povolena)
    * i **negativním případě** (data na vstupu či při změnách nejsou povolena).

## Realizace

Inspiraci pro realizaci IO a jeho kontroly najdetete například [v tomto příkladu tgriggeru](https://courses.fit.cvut.cz/BI-SQL/lectures/04/index.html#_trigger-statement-level-p%C5%99%C3%ADklad). Mám na mysli odstavce 3.1 - testovací skript a 3.2 - log testovacího skriptu.

Očekávám opět jeden hlavní script **run-me.sql**, který vyrobí **run-me.log** jako v předchozím úkolu. Samozřejmě si můžete úkol rozdělit na dílčí skripty, aby se vám lépe pracovalo.

Součástí vašeho odevzdání bude také:

* SQL script pro vytvoření databáze
     * tento script **bude formou komentářů obshahovat formulací integritních omezení, která budete implementovat**
* případně insert script pro naplnění databáze vhodnými daty, bude-li to třeba.
* scripty, které implementují vámi definovaná IO
* hlavní script **run-me.sql**
* **run-me.log** jako výsledný protokol

## Hodnocení
* Projdu si skripty run-me.sql a další skripty.
* Podívám se na run-me.log, abych viděl, jak vypadá váš výstup.
* Zejména budu hodnotit, jestli je celé řešení ze skriptu dobře srozumitelné a kompletní.
* Náhodně, nebo, když budu mít pochybnosti, že váš skript funguje, si ho spustím.
* Skript run-me.sql musí být spustitelný opakovaně (nezapomeňte promazat databázi než ji znovu vytovříte)

## Bodování
* Za tuto úlohu můžete získat až 9 bodů.
* Po odevzdání můžete v gitlabu IGA systému udělat issue s požadavkem na ohodnocení a přiřadit mi ho.


