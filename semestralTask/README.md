# Úloha místo PL/SQL testu

## data

* v adresáři máte k dispozici skript **database.sql**, který vytvoří tabulky a vloží do nich testovací data
* ve stejném adresáři máte též vizualizované relační schéma databáze

## úkol 1 - funkce pocty_mist_v_rez(jmeno_zakaznika) : integer

* v PL/SQL navrhněte a odlaďte funkci **pocty_mist_v_rez**
* vstupním parametrem je jméno zákazníka (jmenoz v tabulce zakaznik)
* funkce vrátí sumu počtu míst (pocet_mist v tabulce lod) ze všech rezervací, které zákazník má v tabulce rezervace

### výjimky

* funkce nechť správně reaguje na neexistujícího zákazníka (**ORA-20001: Zákazník se jménem XXX není registrovaným zákazníkem.**

### testování

* otestujte na těchto vstupních hodnotách:
* **Gerald** (rezervoal si 2x stejnou loď), očekávaný výsledek je 290
* **Odysseus** (nerezervoval si nic), očekávaný výsledek je 0
* **Yoda** (není registrovaný zákazník), očekávaný výsledke je ORA-20001

## úkol 2 - trigger zkontroluj_psp

* nad tabulkou **plavba_s_pruvodcem** navrhněte a oddlaďte trigger **zkontroluj_psp**
* trigger bude reagovat na **insert a update** tabulky **plavba_s_pruvodcem**
* trigger zkontroluje, že měněný nebo vkládaný záznam (do tabulky plavba_s_pruvodcem) bude realizovat (sloupeček NID) jen takový námořník, který již pokryl nějaký spoj (tabulka pokrytí) s lodí, která má alespoň tolik míst, jako loď, ve které má realizovat plavbu_s_pruvodcem.
* pokud vkládaný/měněný záznam v plavba_s_průvodcem nemá námořníka s odpovídající kvalifikací (viz výše), trigger vyvolá vyjímku: **ORA-20002: Pro tuto plavbu není námořník XXX kvalifikován.** a příslušnou změnu neudělá.
* nesoulad dat v tabulkách pokryti a plavba_s_pruvodcem neřešte, trigger bude reagovat pouze na případný insert nebo update

### testování

* sami si navrhněte data, kdy během testu jeden případ update projde a jeden neprojde a jeden případ insert projde a jeden neprojde

## odevzdaní

očekávám, že odevzdate:

* uloha-1.sql (kód funkce)
* uloha-1-run-me.sql (kod, ktery vyrobi funkci a otestuje ji)
* uloha-1-run-me.log (log soubor, z behu uloha-1-run-me.log)
* uloha-2.sql (kód triggeru)
* uloha-2-run-me.sql (kod, ktery vyrobi trigger a otestuje ho)
* uloha-2-run-me.log (log soubor, z behu uloha-2-run-me.log)
* nezapoomeňte vyrobit issue, které mi přiřadíte
