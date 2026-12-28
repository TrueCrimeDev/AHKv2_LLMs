// Only this article loads the catalog. Keep the JSON link in the post as a fallback.
const root = document.querySelector('#interpreter-catalog');
const css = document.createElement('link');
css.rel = 'stylesheet';
css.href = new URL('catalog.css', import.meta.url);
document.head.append(css);

const response = await fetch(new URL('checks.json', import.meta.url));
if (!response.ok) throw new Error('Catalog HTTP ' + response.status);
const checks = await response.json();
const byName = new Map(checks.map(check => [check.id, check]));
const modes = {
  shared: 'v2.0 compatibility',
  paired: 'v2.1 native',
  alpha: 'v2.1 only'
};
const sources = {
  history: 'Fix history',
  finetune: 'Fine-tuning examples',
  rust: 'Rust comparisons'
};

function element(tag, className, text) {
  const node = document.createElement(tag);
  if (className) node.className = className;
  if (text != null) node.textContent = text;
  return node;
}

function filter(label, entries) {
  const select = element('select');
  select.setAttribute('aria-label', label);
  select.add(new Option(label, ''));
  for (const [id, text] of entries) select.add(new Option(text, id));
  return select;
}

function link(label, id) {
  const a = element('a', '', label);
  a.href = '#' + id;
  return a;
}

function exitCode(check) {
  return check.diagnostic ? '2 on upstream · 12 on Console' : String(check.exit);
}

// Quote stdout as a JSON string so empty fields, whitespace and final newlines
// survive both on screen and in spreadsheets.
function expected(check) {
  return check.diagnostic || JSON.stringify(check.stdout);
}

function exportCSV(rows) {
  const header = ['Test ID', 'Area', 'Language mode', 'Source', 'Description', 'Expected stdout',
    'Expected load diagnostic (regex)', 'Exit code', 'Script arguments', 'Debugger check', 'Related commits'];
  const cells = rows.map(c => [c.id, c.area, modes[c.mode], sources[c.source], c.description,
    c.diagnostic ? '' : expected(c), c.diagnostic || '', exitCode(c), c.args ? JSON.stringify(c.args) : '',
    c.debugger ? 'Yes' : 'No', (c.commits || []).join(' ')]);
  const csv = [header, ...cells].map(row => row.map(cell => '"' + cell.replaceAll('"', '""') + '"').join(',')).join('\r\n');
  const file = new Blob(['\uFEFF', csv, '\r\n'], { type: 'text/csv;charset=utf-8' });
  const a = element('a');
  a.href = URL.createObjectURL(file);
  a.download = 'autohotkey-checks-' + rows.length + '.csv';
  a.click();
  setTimeout(() => URL.revokeObjectURL(a.href), 30000);
}

function detailsFor(c) {
  const detail = element('div', 'tc-detail');
  const fields = element('dl');
  function field(label, value, mono = false) {
    const content = element('dd');
    content.append(mono ? element('code', '', value) : value);
    fields.append(element('dt', '', label), content);
  }
  field(c.diagnostic ? 'Load error pattern' : 'Expected stdout', expected(c), true);
  field('Exit code', exitCode(c));
  if (c.args) field('Script arguments', JSON.stringify(c.args), true);
  if (c.debugger) field('Also required', 'The DBGp client must verify the response at a breakpoint.');
  field('Source', sources[c.source]);
  if (c.commits?.length) field('Related commits', c.commits.join(' · '), true);
  const actions = element('div', 'tc-actions');
  actions.append(link('Link to this check', c.id));
  const counterpart = c.mode === 'paired' ? c.id.slice(7) : 'native-' + c.id;
  if (byName.has(counterpart)) {
    actions.append(link('View ' + modes[byName.get(counterpart).mode], counterpart));
  }
  detail.append(fields, actions);
  return detail;
}

function makeRow(c) {
  const row = element('details', 'tc-row');
  row.id = c.id;
  const summary = element('summary');
  const label = element('span', 'tc-label');
  label.append(element('span', 'tc-id', c.id), element('span', 'tc-mode tc-' + c.mode, modes[c.mode]));
  summary.append(label, element('span', 'tc-description', c.description));
  row.append(summary);
  row.addEventListener('toggle', () => {
    if (row.open && !row.querySelector('.tc-detail')) row.append(detailsFor(c));
  });
  return row;
}

const areas = [...new Set(checks.map(c => c.area))].sort((a,b) => a.localeCompare(b));
const controls = element('div', 'tc-controls');
const search = element('input');
search.type = 'search';
search.placeholder = 'Search by feature, test ID or error';
search.setAttribute('aria-label', 'Search interpreter checks');
const filters = element('div', 'tc-filters');
const area = filter('All areas', areas.map(name => [name, name]));
const mode = filter('All modes', Object.entries(modes));
const source = filter('All sources', Object.entries(sources));
filters.append(area, mode, source);
const status = element('div', 'tc-status');
const count = element('span');
count.setAttribute('role', 'status');
const reset = element('button', 'tc-reset', 'Clear filters');
const download = element('button', 'tc-export', 'Download CSV');
status.append(count, reset, download);
controls.append(search, filters, status);

const list = element('div', 'tc-list');
const groups = new Map();
const entries = checks.map(c => {
  if (!groups.has(c.area)) {
    const section = element('section', 'tc-section');
    const heading = element('h3', '', c.area + ' ');
    const number = element('span');
    heading.append(number);
    section.append(heading);
    groups.set(c.area, { section, number });
    list.append(section);
  }
  const row = makeRow(c);
  groups.get(c.area).section.append(row);
  const text = [c.id, c.area, c.description, sources[c.source], modes[c.mode],
    expected(c), ...(c.commits || [])].join(' ').toLowerCase();
  return { c, row, text };
});
const empty = element('p', 'tc-empty', 'No matching checks. Try a shorter search or clear the filters.');
const jsonLink = root.querySelector('a');
jsonLink.className = 'tc-json';
let matches = [];

function update() {
  const terms = search.value.trim().toLowerCase().split(/\s+/).filter(Boolean);
  const totals = new Map();
  matches = [];
  for (const { c, row, text } of entries) {
    const visible = (!mode.value || c.mode === mode.value) && (!source.value || c.source === source.value)
      && (!area.value || c.area === area.value) && terms.every(term => text.includes(term));
    row.hidden = !visible;
    if (visible) {
      matches.push(c);
      totals.set(c.area, (totals.get(c.area) || 0) + 1);
    }
  }
  for (const [name, {section, number}] of groups) {
    section.hidden = !totals.has(name);
    number.textContent = totals.get(name) || 0;
  }
  count.textContent = matches.length + ' of ' + checks.length + ' checks';
  empty.hidden = matches.length > 0;
  reset.hidden = !(terms.length || area.value || mode.value || source.value);
  download.disabled = !matches.length;
  download.title = 'Download ' + matches.length + ' matching checks';
}

function clearFilters() {
  search.value = area.value = mode.value = source.value = '';
}

function showLinkedCheck() {
  const id = location.hash.slice(1);
  if (!byName.has(id)) return;
  const row = document.getElementById(id);
  if (row.hidden) {
    clearFilters();
    update();
  }
  row.open = true;
  row.querySelector('summary').focus({ preventScroll: true });
  row.scrollIntoView({block: 'start'});
}

function changed() {
  if (byName.has(location.hash.slice(1))) history.replaceState(null, '', location.pathname + location.search);
  update();
  if (root.getBoundingClientRect().top < 0) root.scrollIntoView({block:'start'});
}
search.addEventListener('input', changed);
for (const select of [area, mode, source]) select.addEventListener('change', changed);
reset.addEventListener('click', () => {
  clearFilters();
  changed();
  search.focus({preventScroll:true});
});
download.addEventListener('click', () => exportCSV(matches));
window.addEventListener('hashchange', showLinkedCheck);
update();
root.replaceChildren(controls, list, empty, jsonLink);
if (location.hash) {
  if (!css.sheet) await new Promise(resolve => {
    css.onload = css.onerror = resolve;
    setTimeout(resolve, 1500);
  });
  await document.fonts.ready;
  showLinkedCheck();
}
