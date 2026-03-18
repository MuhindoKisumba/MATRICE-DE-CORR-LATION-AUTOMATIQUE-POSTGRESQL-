DO $$
DECLARE
    col1 TEXT;
    col2 TEXT;
    sql TEXT := '';
BEGIN
    FOR col1 IN
        SELECT column_name
        FROM information_schema.columns
        WHERE table_name = 'ma_table'
        AND data_type IN ('integer','numeric','double precision','real')
    LOOP
        FOR col2 IN
            SELECT column_name
            FROM information_schema.columns
            WHERE table_name = 'ma_table'
            AND data_type IN ('integer','numeric','double precision','real')
        LOOP
            sql := sql || format(
                'SELECT %L AS colonne_1, %L AS colonne_2, corr(%I, %I) AS correlation FROM ma_table UNION ALL ',
                col1, col2, col1, col2
            );
        END LOOP;
    END LOOP;

    -- supprimer le dernier UNION ALL
    sql := left(sql, length(sql) - 10);

    EXECUTE sql;
END $$;
