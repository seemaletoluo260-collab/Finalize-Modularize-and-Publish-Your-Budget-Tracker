const state = { token: localStorage.getItem('spendwiseToken'), nextUrl: '/api/expenses/', category: '', search: '' };
const $ = (selector) => document.querySelector(selector);

function setView(isLoggedIn) { $('#login-view').classList.toggle('hidden', isLoggedIn); $('#dashboard-view').classList.toggle('hidden', !isLoggedIn); }
function showError(selector, message) { $(selector).textContent = message || ''; }
function money(value) { return new Intl.NumberFormat('en-US', { style: 'currency', currency: 'USD' }).format(value); }

async function apiFetch(url, options = {}) {
  const headers = { ...(options.body ? { 'Content-Type': 'application/json' } : {}), Authorization: `Token ${state.token}`, ...options.headers };
  const response = await fetch(url, { ...options, headers });
  if (response.status === 401) { localStorage.removeItem('spendwiseToken'); state.token = null; setView(false); throw new Error('Your session expired. Please sign in again.'); }
  const data = await response.json();
  if (!response.ok) throw new Error(data.detail || 'The API could not complete that request.');
  return data;
}

function renderExpenses(data) {
  const items = data.results || [];
  $('#expense-list').innerHTML = items.length ? items.map((expense, index) => `<article class="expense-item" style="animation-delay:${index * 45}ms"><div><p>${escapeHtml(expense.description)}</p><span class="expense-meta">${escapeHtml(expense.category)} / ${new Date(expense.created_at).toLocaleDateString()}</span></div><strong class="expense-price">${money(expense.amount)}</strong></article>`).join('') : '<p class="muted">No expenses match this view yet.</p>';
  const total = items.reduce((sum, expense) => sum + Number(expense.amount), 0);
  $('#total-amount').textContent = money(total);
  $('#entry-count').textContent = data.count || 0;
  $('#previous-button').disabled = !data.previous;
  $('#next-button').disabled = !data.next;
  $('#previous-button').dataset.url = data.previous || '';
  $('#next-button').dataset.url = data.next || '';
  $('#page-label').textContent = `Page ${new URL(state.nextUrl, window.location.origin).searchParams.get('page') || 1}`;
}

function escapeHtml(value) { const node = document.createElement('div'); node.textContent = value; return node.innerHTML; }
async function loadExpenses(url = '/api/expenses/') { state.nextUrl = url; const requestUrl = new URL(url, window.location.origin); if (state.category) requestUrl.searchParams.set('category', state.category); else requestUrl.searchParams.delete('category'); if (state.search) requestUrl.searchParams.set('search', state.search); else requestUrl.searchParams.delete('search'); requestUrl.searchParams.set('ordering', '-created_at'); try { const data = await apiFetch(requestUrl.toString()); renderExpenses(data); showError('#api-error', ''); } catch (error) { showError('#api-error', error.message); } }

$('#login-form').addEventListener('submit', async (event) => { event.preventDefault(); showError('#login-error', ''); try { const response = await fetch('/api/login/', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ username: $('#username').value, password: $('#password').value }) }); const data = await response.json(); if (!response.ok) throw new Error('That username or password was not accepted.'); state.token = data.token; localStorage.setItem('spendwiseToken', state.token); setView(true); loadExpenses(); } catch (error) { showError('#login-error', error.message); } });
$('#logout-button').addEventListener('click', () => { localStorage.removeItem('spendwiseToken'); state.token = null; setView(false); });
$('#expense-form').addEventListener('submit', async (event) => { event.preventDefault(); const payload = { amount: $('#amount').value, description: $('#description').value, category: $('#category').value }; try { await apiFetch('/api/expenses/', { method: 'POST', body: JSON.stringify(payload) }); event.target.reset(); await loadExpenses(); } catch (error) { showError('#api-error', error.message); } });
$('#search').addEventListener('input', (event) => { state.search = event.target.value.trim(); loadExpenses(); });
$('#category-buttons').addEventListener('click', (event) => { const button = event.target.closest('[data-category]'); if (!button) return; state.category = button.dataset.category; document.querySelectorAll('.category-button').forEach((item) => item.classList.toggle('active', item === button)); loadExpenses(); });
$('#previous-button').addEventListener('click', () => loadExpenses($('#previous-button').dataset.url));
$('#next-button').addEventListener('click', () => loadExpenses($('#next-button').dataset.url));
setView(Boolean(state.token)); if (state.token) loadExpenses();
