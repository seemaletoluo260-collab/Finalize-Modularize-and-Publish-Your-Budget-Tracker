-- All parameters are bound by the application; no string concatenation is used.

-- 1. Monthly spend by category (aggregation)
SELECT ec.name, e.currency, SUM(e.amount) AS total_spend, COUNT(*) AS expense_count
FROM expense e
JOIN expense_category ec ON ec.category_id = e.category_id
WHERE e.workspace_id = :workspace_id
  AND e.expense_date >= :month_start
  AND e.expense_date < :next_month
  AND e.archived_at IS NULL
GROUP BY ec.name, e.currency
ORDER BY total_spend DESC;

-- 2. Budget utilization (aggregation)
SELECT b.budget_month, ec.name, b.limit_amount,
       COALESCE(SUM(e.amount) FILTER (WHERE e.status = 'posted'), 0) AS actual_spend,
       ROUND(COALESCE(SUM(e.amount) FILTER (WHERE e.status = 'posted'), 0) / b.limit_amount * 100, 2) AS utilization_pct
FROM budget b
LEFT JOIN expense_category ec ON ec.category_id = b.category_id
LEFT JOIN expense e ON e.workspace_id = b.workspace_id
    AND (b.category_id IS NULL OR e.category_id = b.category_id)
    AND e.currency = b.currency
    AND e.expense_date >= b.budget_month
    AND e.expense_date < b.budget_month + INTERVAL '1 month'
    AND e.archived_at IS NULL
WHERE b.workspace_id = :workspace_id AND b.budget_month = :month_start
GROUP BY b.budget_month, ec.name, b.limit_amount;

-- 3. Top three merchants by month, using a window function
WITH merchant_totals AS (
    SELECT merchant, DATE_TRUNC('month', expense_date)::date AS month, SUM(amount) AS total_spend
    FROM expense
    WHERE workspace_id = :workspace_id AND currency = 'USD' AND archived_at IS NULL
    GROUP BY merchant, DATE_TRUNC('month', expense_date)
), ranked AS (
    SELECT *, DENSE_RANK() OVER (PARTITION BY month ORDER BY total_spend DESC) AS spend_rank
    FROM merchant_totals
)
SELECT month, merchant, total_spend, spend_rank
FROM ranked
WHERE spend_rank <= 3
ORDER BY month DESC, spend_rank;
