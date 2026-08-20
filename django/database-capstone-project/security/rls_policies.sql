-- Verification/redeployment script for tenant policies created in V4.
-- The API must set these transaction-local settings after authentication.
SELECT set_config('app.workspace_id', :workspace_id, true);
SELECT set_config('app.user_id', :user_id, true);

ALTER TABLE workspace FORCE ROW LEVEL SECURITY;
ALTER TABLE workspace_member FORCE ROW LEVEL SECURITY;
ALTER TABLE expense_category FORCE ROW LEVEL SECURITY;
ALTER TABLE budget FORCE ROW LEVEL SECURITY;
ALTER TABLE expense FORCE ROW LEVEL SECURITY;
ALTER TABLE audit_event FORCE ROW LEVEL SECURITY;

-- A policy test should return zero rows for a workspace the actor does not belong to.
SELECT count(*) AS visible_rows FROM expense WHERE workspace_id = :workspace_id;
