CREATE OR REPLACE FUNCTION current_workspace_id()
RETURNS UUID
LANGUAGE sql
STABLE
AS $$
    SELECT NULLIF(current_setting('app.workspace_id', true), '')::uuid;
$$;

ALTER TABLE workspace ENABLE ROW LEVEL SECURITY;
ALTER TABLE workspace_member ENABLE ROW LEVEL SECURITY;
ALTER TABLE expense_category ENABLE ROW LEVEL SECURITY;
ALTER TABLE budget ENABLE ROW LEVEL SECURITY;
ALTER TABLE expense ENABLE ROW LEVEL SECURITY;
ALTER TABLE audit_event ENABLE ROW LEVEL SECURITY;

CREATE POLICY workspace_member_isolation ON workspace
    USING (workspace_id = current_workspace_id());
CREATE POLICY member_isolation ON workspace_member
    USING (workspace_id = current_workspace_id());
CREATE POLICY category_isolation ON expense_category
    USING (workspace_id = current_workspace_id());
CREATE POLICY budget_isolation ON budget
    USING (workspace_id = current_workspace_id());
CREATE POLICY expense_isolation ON expense
    USING (workspace_id = current_workspace_id());
CREATE POLICY audit_isolation ON audit_event
    USING (workspace_id = current_workspace_id());

-- The API transaction sets both values after authenticating the request:
-- SELECT set_config('app.workspace_id', :workspace_id, true);
-- SELECT set_config('app.user_id', :user_id, true);
