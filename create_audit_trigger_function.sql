CREATE OR REPLACE FUNCTION audit_trigger_func() RETURNS TRIGGER AS $$
BEGIN
    IF (TG_OP = 'INSERT') THEN
        INSERT INTO audit_log(table_name, operation, changed_by, change_time, old_data, new_data)
        VALUES (TG_TABLE_NAME, TG_OP, current_user, CURRENT_TIMESTAMP, NULL, row_to_json(NEW));
        RETURN NEW;
    ELSIF (TG_OP = 'UPDATE') THEN
        INSERT INTO audit_log(table_name, operation, changed_by, change_time, old_data, new_data)
        VALUES (TG_TABLE_NAME, TG_OP, current_user, CURRENT_TIMESTAMP, row_to_json(OLD), row_to_json(NEW));
        RETURN NEW;
    ELSIF (TG_OP = 'DELETE') THEN
        INSERT INTO audit_log(table_name, operation, changed_by, change_time, old_data, new_data)
        VALUES (TG_TABLE_NAME, TG_OP, current_user, CURRENT_TIMESTAMP, row_to_json(OLD), NULL);
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;