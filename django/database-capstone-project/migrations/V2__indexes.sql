CREATE INDEX idx_workspace_member_user ON workspace_member (user_id, workspace_id);
CREATE INDEX idx_expense_workspace_date ON expense (workspace_id, expense_date DESC);
CREATE INDEX idx_expense_workspace_category_date ON expense (workspace_id, category_id, expense_date DESC);
CREATE INDEX idx_expense_created_by_date ON expense (created_by, expense_date DESC);
CREATE INDEX idx_budget_workspace_month ON budget (workspace_id, budget_month DESC);
CREATE INDEX idx_audit_workspace_changed_at ON audit_event (workspace_id, changed_at DESC);
CREATE INDEX idx_expense_active_workspace_date ON expense (workspace_id, expense_date DESC)
    WHERE archived_at IS NULL AND status = 'posted';
CREATE INDEX idx_expense_search ON expense USING GIN
    (to_tsvector('simple', coalesce(merchant, '') || ' ' || coalesce(description, '')));
