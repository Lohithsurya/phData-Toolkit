-- Merge data into a target table based on a source table
MERGE INTO target_table t
USING source_table s
ON (t.id = s.id)
WHEN MATCHED THEN
    UPDATE SET t.updated_at = SYSDATE
WHEN NOT MATCHED THEN
    INSERT (id, name, updated_at)
    VALUES (s.id, NVL(s.name, 'Unknown'), SYSDATE);

-- Selecting a constant using dual
SELECT 'Hello from Oracle' AS greeting FROM dual;
