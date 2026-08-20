export function calculateTotal(expenses) {
  return expenses.reduce((sum, expense) => sum + Number(expense.amount), 0);
}

export function renderExpenses(data, { querySelector, money, escapeHtml, state, origin, totalCalculator = calculateTotal }) {
  const items = data.results || [];
  querySelector('#expense-list').innerHTML = items.length
    ? items.map((expense, index) => `<article class="expense-item" style="animation-delay:${index * 45}ms"><div><p>${escapeHtml(expense.description)}</p><span class="expense-meta">${escapeHtml(expense.category)} / ${new Date(expense.created_at).toLocaleDateString()}</span></div><strong class="expense-price">${money(expense.amount)}</strong></article>`).join('')
    : '<p class="muted">No expenses match this view yet.</p>';
  querySelector('#total-amount').textContent = money(totalCalculator(items));
  querySelector('#entry-count').textContent = data.count || 0;
  querySelector('#previous-button').disabled = !data.previous;
  querySelector('#next-button').disabled = !data.next;
  querySelector('#previous-button').dataset.url = data.previous || '';
  querySelector('#next-button').dataset.url = data.next || '';
  querySelector('#page-label').textContent = `Page ${new URL(state.nextUrl, origin).searchParams.get('page') || 1}`;
}