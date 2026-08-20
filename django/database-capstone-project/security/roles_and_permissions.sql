-- Run as a PostgreSQL administrator during environment provisioning.
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'spendwise_readonly') THEN
        CREATE ROLE spendwise_readonly NOLOGIN;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'spendwise_readwrite') THEN
        CREATE ROLE spendwise_readwrite NOLOGIN;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'spendwise_app') THEN
        CREATE ROLE spendwise_app LOGIN;
    END IF;
END
$$;

-- Set the login secret out of band, for example with ALTER ROLE or a secret manager.

REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO spendwise_readonly, spendwise_readwrite, spendwise_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO spendwise_readonly;
GRANT SELECT, INSERT, UPDATE ON app_user, workspace_member, expense_category, budget, expense TO spendwise_readwrite;
GRANT SELECT ON workspace, audit_event TO spendwise_readwrite;
GRANT spendwise_readwrite TO spendwise_app;
REVOKE DELETE ON ALL TABLES IN SCHEMA public FROM spendwise_app;
REVOKE ALL ON audit_event FROM spendwise_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO spendwise_app;

ALTER DEFAULT PRIVILEGES IN SCHEMA public REVOKE ALL ON TABLES FROM PUBLIC;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO spendwise_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO spendwise_readwrite;
