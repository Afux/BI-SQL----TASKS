CREATE OR REPLACE PROCEDURE ancestry_line (p_name VARCHAR2, p_type VARCHAR2)
AS
    v_exists NUMBER;
    v_otter_id NUMBER;
    v_has_lineage NUMBER;
    
    CURSOR lineage_cur (otter_id NUMBER, line_type VARCHAR2) IS
        -- Query adapted from "queries.sql"
        WITH lineage(generation, cv_father_c, cv_mother_c, otter_name_c, cv_c) AS 
            (SELECT 0, FATHER, MOTHER, NAME, CV
            FROM OTTER V
            WHERE cv = otter_id
            UNION ALL
            SELECT generation + 1, V2.FATHER, V2.MOTHER, V2.NAME, V2.CV 
            FROM OTTER V2 INNER JOIN lineage L ON
                (
                    (line_type = 'male' AND (L.cv_father_c = V2.CV)) OR
                    (line_type = 'female' AND (L.cv_mother_c = V2.CV)) OR 
                    (line_type = 'both' AND ((L.cv_father_c = V2.CV) OR (L.cv_mother_c = V2.CV)))
                )
            )
        SELECT generation, otter_name_c, cv_c FROM lineage WHERE NOT cv_c = otter_id;

BEGIN
     v_has_lineage := 0;
    DBMS_OUTPUT.PUT_LINE( 'Displaying ancestry line for otter: '||p_name||', type = '|| p_type );
     -- Check if an otter with this name exists
    SELECT COUNT(*) INTO v_exists FROM otter WHERE name = p_name;
    IF v_exists = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Otter ' || p_name || ' does not exist.');
    ELSE
        -- Get otter id by name
        SELECT CV INTO v_otter_id FROM otter WHERE name = p_name;
        FOR cur_record IN lineage_cur(v_otter_id, p_type)
        LOOP
            DBMS_OUTPUT.PUT_LINE( 'Generation: '||cur_record.generation
            ||', Name: '||cur_record.otter_name_c);
            v_has_lineage := 1;
        END LOOP;
        IF v_has_lineage = 0 THEN
            DBMS_OUTPUT.PUT_LINE( 'Ancestry for otter: '||p_name||' cannot be composed.');
        END IF;
    END IF;
END;
/
