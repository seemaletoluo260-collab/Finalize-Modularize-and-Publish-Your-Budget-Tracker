CREATE OR REPLACE FUNCTION set_updated_at()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
    NEW.updated_at = now();
    RETURN NEW;
END;
$$;

CREATE TRIGGER expense_set_updated_at
BEFORE UPDATE ON expense
FOR EACH ROW EXECUTE FUNCTION set_updated_at();

CREATE OR REPLACE FUNCTION write_audit_event()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
    old_snapshot JSONB := CASE WHEN TG_OP IN ('UPDATE', 'DELETE') THEN to_jsonb(OLD) END;
    new_snapshot JSONB := CASE WHEN TG_OP IN ('INSERT', 'UPDATE') THEN to_jsonb(NEW) END;
    row_snapshot JSONB := coalesce(new_snapshot, old_snapshot);
    record_key UUID;
    tenant_key UUID;
BEGIN
    record_key := CASE TG_TABLE_NAME
        WHEN 'app_user' THEN (row_snapshot->>'user_id')::uuid
        WHEN 'workspace' THEN (row_snapshot->>'workspace_id')::uuid
        WHEN 'expense_category' THEN (row_snapshot->>'category_id')::uuid
        WHEN 'budget' THEN (row_snapshot->>'budget_id')::uuid
        WHEN 'expense' THEN (row_snapshot->>'expense_id')::uuid
        ELSE NULL
    END;
    tenant_key := CASE TG_TABLE_NAME
        WHEN 'workspace' THEN (row_snapshot->>'workspace_id')::uuid
        WHEN 'workspace_member' THEN (row_snapshot->>'workspace_id')::uuid
        WHEN 'expense_category' THEN (row_snapshot->>'workspace_id')::uuid
        WHEN 'budget' THEN (row_snapshot->>'workspace_id')::uuid
        WHEN 'expense' THEN (row_snapshot->>'workspace_id')::uuid
        ELSE NULL
    END;

    INSERT INTO audit_event (workspace_id, actor_user_id, table_name, record_id, operation, old_data, new_data, request_id)
    VALUES (
        tenant_key,
        NULLIF(current_setting('app.user_id', true), '')::uuid,
        TG_TABLE_NAME,
        record_key,
        TG_OP,
        old_snapshot,
        new_snapshot,
        NULLIF(current_setting('app.request_id', true), '')::uuid
    );
    IF TG_OP = 'DELETE' THEN
        RETURN OLD;
    END IF;
    RETURN NEW;
END;
$$;

CREATE TRIGGER app_user_audit AFTER INSERT OR UPDATE OR DELETE ON app_user FOR EACH ROW EXECUTE FUNCTION write_audit_event();
CREATE TRIGGER workspace_audit AFTER INSERT OR UPDATE OR DELETE ON workspace FOR EACH ROW EXECUTE FUNCTION write_audit_event();
CREATE TRIGGER category_audit AFTER INSERT OR UPDATE OR DELETE ON expense_category FOR EACH ROW EXECUTE FUNCTION write_audit_event();
CREATE TRIGGER budget_audit AFTER INSERT OR UPDATE OR DELETE ON budget FOR EACH ROW EXECUTE FUNCTION write_audit_event();
CREATE TRIGGER expense_audit AFTER INSERT OR UPDATE OR DELETE ON expense FOR EACH ROW EXECUTE FUNCTION write_audit_event();
