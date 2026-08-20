-- V3 owns the trigger implementation. This file is the operational verification query.
SELECT tgname, tgenabled
FROM pg_trigger
WHERE tgrelid IN ('expense'::regclass, 'budget'::regclass, 'expense_category'::regclass)
  AND NOT tgisinternal
ORDER BY tgname;

SELECT audit_id, workspace_id, actor_user_id, table_name, operation, changed_at
FROM audit_event
ORDER BY changed_at DESC
LIMIT 20;

-- Example request context, set inside an API transaction only:
-- BEGIN;
-- SELECT set_config('app.user_id', '00000000-0000-0000-0000-000000000001', true);
-- SELECT set_config('app.workspace_id', '10000000-0000-0000-0000-000000000001', true);
-- UPDATE expense SET description = 'Updated receipt' WHERE expense_id = '40000000-0000-0000-0000-000000000001';
-- COMMIT;
