CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE app_user (
    user_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email TEXT NOT NULL UNIQUE,
    display_name TEXT NOT NULL,
    password_hash TEXT NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT app_user_email_ck CHECK (position('@' IN email) > 1)
);

CREATE TABLE workspace (
    workspace_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    reporting_timezone TEXT NOT NULL DEFAULT 'UTC',
    created_by UUID NOT NULL REFERENCES app_user(user_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT workspace_name_ck CHECK (length(trim(name)) BETWEEN 2 AND 120)
);

CREATE TABLE workspace_member (
    workspace_id UUID NOT NULL REFERENCES workspace(workspace_id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES app_user(user_id) ON DELETE CASCADE,
    role TEXT NOT NULL DEFAULT 'member',
    joined_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (workspace_id, user_id),
    CONSTRAINT workspace_member_role_ck CHECK (role IN ('owner', 'admin', 'member', 'viewer'))
);

CREATE TABLE expense_category (
    category_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspace(workspace_id) ON DELETE CASCADE,
    name TEXT NOT NULL,
    color_hex CHAR(7) NOT NULL DEFAULT '#2563EB',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (workspace_id, name),
    UNIQUE (workspace_id, category_id),
    CONSTRAINT category_color_ck CHECK (color_hex ~ '^#[0-9A-Fa-f]{6}$')
);

CREATE TABLE budget (
    budget_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspace(workspace_id) ON DELETE CASCADE,
    category_id UUID,
    budget_month DATE NOT NULL,
    currency CHAR(3) NOT NULL DEFAULT 'USD',
    limit_amount NUMERIC(12,2) NOT NULL,
    created_by UUID NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (workspace_id, category_id, budget_month, currency),
    CONSTRAINT budget_scope_fk FOREIGN KEY (workspace_id, category_id)
        REFERENCES expense_category (workspace_id, category_id),
    CONSTRAINT budget_creator_fk FOREIGN KEY (created_by) REFERENCES app_user(user_id),
    CONSTRAINT budget_month_ck CHECK (budget_month = date_trunc('month', budget_month)::date),
    CONSTRAINT budget_amount_ck CHECK (limit_amount > 0),
    CONSTRAINT budget_currency_ck CHECK (currency ~ '^[A-Z]{3}$')
);

CREATE TABLE expense (
    expense_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspace(workspace_id) ON DELETE CASCADE,
    category_id UUID NOT NULL,
    created_by UUID NOT NULL REFERENCES app_user(user_id),
    amount NUMERIC(12,2) NOT NULL,
    currency CHAR(3) NOT NULL DEFAULT 'USD',
    merchant TEXT NOT NULL,
    description TEXT,
    expense_date DATE NOT NULL,
    status TEXT NOT NULL DEFAULT 'posted',
    receipt_url TEXT,
    archived_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT expense_category_fk FOREIGN KEY (workspace_id, category_id)
        REFERENCES expense_category (workspace_id, category_id),
    CONSTRAINT expense_amount_ck CHECK (amount > 0),
    CONSTRAINT expense_currency_ck CHECK (currency ~ '^[A-Z]{3}$'),
    CONSTRAINT expense_status_ck CHECK (status IN ('pending', 'posted', 'rejected', 'refunded')),
    CONSTRAINT expense_archive_ck CHECK (archived_at IS NULL OR status IN ('rejected', 'refunded'))
);

CREATE TABLE audit_event (
    audit_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    workspace_id UUID REFERENCES workspace(workspace_id) ON DELETE SET NULL,
    actor_user_id UUID REFERENCES app_user(user_id) ON DELETE SET NULL,
    table_name TEXT NOT NULL,
    record_id UUID,
    operation TEXT NOT NULL,
    old_data JSONB,
    new_data JSONB,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    request_id UUID,
    CONSTRAINT audit_operation_ck CHECK (operation IN ('INSERT', 'UPDATE', 'DELETE'))
);
