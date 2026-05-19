/**
 * Прототип сайта: те же сущности, что в lib/data/mock_data.dart
 */
const CATEGORIES = ['Все', 'Обжарка', 'В зёрнах', 'Молотый', 'Наборы'];

const PRODUCTS = [
  {
    id: 'p1',
    name: 'Эфиопия Иргачиф',
    category: 'Обжарка',
    priceRub: 890,
    description: 'Яркая кислинка, цитрус, чайное тело. Светлая обжарка.',
    inStock: true,
    preorder: false,
  },
  {
    id: 'p2',
    name: 'Бразилия Сантос',
    category: 'В зёрнах',
    priceRub: 650,
    description: 'Орех, карамель, мягкое тело. Универсал для эспрессо и фильтра.',
    inStock: true,
    preorder: false,
  },
  {
    id: 'p3',
    name: 'Колумбия Супремо',
    category: 'Молотый',
    priceRub: 720,
    description: 'Красные ягоды, шоколадная сладость. Средняя обжарка.',
    inStock: true,
    preorder: false,
  },
  {
    id: 'p4',
    name: 'Набор «Дегустация»',
    category: 'Наборы',
    priceRub: 2100,
    description: 'Три пачки по 200 г — разные регионы. Подарочная упаковка.',
    inStock: true,
    preorder: true,
  },
];

const AI_OPTIONS = {
  strength: ['Мягкая', 'Средняя', 'Крепкая'],
  acidity: ['Низкая', 'Умеренная', 'Яркая'],
  brew: ['Эспрессо', 'Фильтр', 'Турка'],
  milk: ['Без молока', 'С молоком', 'Капучино/латте'],
};

const AI_STATE = {
  strength: 'Средняя',
  acidity: 'Умеренная',
  brew: 'Эспрессо',
  milk: 'С молоком',
};

/** @type {Map<string, number>} */
const cart = new Map();

function el(tag, attrs = {}, html = '') {
  const node = document.createElement(tag);
  Object.entries(attrs).forEach(([k, v]) => {
    if (k === 'class') node.className = v;
    else if (k.startsWith('data-')) node.setAttribute(k, v);
    else if (k === 'text') node.textContent = v;
    else node.setAttribute(k, v);
  });
  if (html) node.innerHTML = html;
  return node;
}

function escapeHtml(s) {
  return s
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;');
}

function getProduct(id) {
  return PRODUCTS.find((p) => p.id === id);
}

function cartCount() {
  let n = 0;
  cart.forEach((q) => {
    n += q;
  });
  return n;
}

function cartTotalRub() {
  let sum = 0;
  cart.forEach((qty, id) => {
    const p = getProduct(id);
    if (p) sum += p.priceRub * qty;
  });
  return sum;
}

function updateBadge() {
  const badge = document.getElementById('cartBadge');
  const n = cartCount();
  badge.textContent = String(n);
  badge.dataset.show = n > 0 ? '1' : '0';
}

function renderCategoryChips() {
  const host = document.getElementById('categoryChips');
  host.innerHTML = '';
  let selected = 'Все';
  const apply = () => {
    [...host.querySelectorAll('button')].forEach((btn) => {
      btn.setAttribute('aria-pressed', btn.dataset.cat === selected ? 'true' : 'false');
    });
    renderGrid(selected);
  };
  CATEGORIES.forEach((cat) => {
    const btn = el('button', { type: 'button', class: 'chip', 'data-cat': cat, text: cat });
    btn.setAttribute('aria-pressed', cat === selected ? 'true' : 'false');
    btn.addEventListener('click', () => {
      selected = cat;
      apply();
    });
    host.appendChild(btn);
  });
  apply();
}

function renderGrid(category) {
  const grid = document.getElementById('productGrid');
  grid.innerHTML = '';
  const list = category === 'Все' ? PRODUCTS : PRODUCTS.filter((p) => p.category === category);
  list.forEach((p) => {
    const card = el('article', { class: 'card' });
    const tags = [];
    if (p.preorder) tags.push('<span class="tag">Предзаказ</span>');
    card.innerHTML = `
      <div class="card-visual" aria-hidden="true">☕</div>
      <div class="card-body">
        <h3>${escapeHtml(p.name)}</h3>
        <div class="tags">${tags.join('')}</div>
        <div class="card-meta">${escapeHtml(p.category)}</div>
        <p class="card-desc">${escapeHtml(p.description)}</p>
        <div class="card-footer">
          <span class="price">${p.priceRub} ₽</span>
          <button type="button" class="btn-outline js-open" data-id="${p.id}">Подробнее</button>
        </div>
      </div>
    `;
    card.querySelector('.js-open').addEventListener('click', () => openModal(p.id));
    grid.appendChild(card);
  });
}

let modalProductId = null;

function openModal(id) {
  const p = getProduct(id);
  if (!p) return;
  modalProductId = id;
  document.getElementById('modalTitle').textContent = p.name;
  document.getElementById('modalDesc').textContent = p.description;
  document.getElementById('modalPrice').textContent = `${p.priceRub} ₽`;
  const tags = document.getElementById('modalTags');
  tags.innerHTML = '';
  tags.appendChild(el('span', { class: 'tag', text: p.category }));
  if (p.preorder) tags.appendChild(el('span', { class: 'tag', text: 'Предзаказ' }));
  document.getElementById('productModal').dataset.open = '1';
}

function closeModal() {
  document.getElementById('productModal').dataset.open = '0';
  modalProductId = null;
}

function addToCart(id, qty = 1) {
  const prev = cart.get(id) || 0;
  cart.set(id, prev + qty);
  updateBadge();
  renderCartDrawer();
}

function renderCartDrawer() {
  const body = document.getElementById('cartLines');
  body.innerHTML = '';
  if (cart.size === 0) {
    body.appendChild(el('p', { text: 'Корзина пуста. Добавьте товары из каталога.' }));
  } else {
    cart.forEach((qty, id) => {
      const p = getProduct(id);
      if (!p) return;
      const row = el('div', { class: 'cart-line' });
      row.innerHTML = `
        <div style="flex:1">
          <div style="font-weight:600">${escapeHtml(p.name)}</div>
          <div style="font-size:0.85rem;color:var(--color-on-surface-variant)">${p.priceRub} ₽ × ${qty}</div>
        </div>
        <button type="button" data-act="-" data-id="${id}">−</button>
        <span>${qty}</span>
        <button type="button" data-act="+" data-id="${id}">+</button>
      `;
      row.querySelector('[data-act="-"]').addEventListener('click', () => {
        const q = (cart.get(id) || 1) - 1;
        if (q <= 0) cart.delete(id);
        else cart.set(id, q);
        updateBadge();
        renderCartDrawer();
      });
      row.querySelector('[data-act="+"]').addEventListener('click', () => addToCart(id, 1));
      body.appendChild(row);
    });
  }
  document.getElementById('cartTotal').textContent = `${cartTotalRub()} ₽`;
}

function setCartOpen(open) {
  document.getElementById('cartWrap').dataset.cartOpen = open ? '1' : '0';
}

function buildChoiceChips(groupId, key, options) {
  const host = document.getElementById(groupId);
  host.innerHTML = '';
  options.forEach((label) => {
    const btn = el('button', { type: 'button', class: 'chip', text: label });
    btn.setAttribute('aria-pressed', AI_STATE[key] === label ? 'true' : 'false');
    btn.addEventListener('click', () => {
      AI_STATE[key] = label;
      [...host.querySelectorAll('button')].forEach((b) => {
        b.setAttribute('aria-pressed', b.textContent === label ? 'true' : 'false');
      });
    });
    host.appendChild(btn);
  });
}

function aiBlurb(p) {
  switch (p.id) {
    case 'p1':
      return 'Подходит под фильтр и яркий вкус: отмеченная кислинка и лёгкое тело.';
    case 'p2':
      return 'Сбалансированная база для эспрессо и молочных напитков.';
    case 'p3':
      return 'Универсальная средняя обжарка с ягодным акцентом.';
    default:
      return 'Соответствует каталогу и вашему запросу в рамках MVP.';
  }
}

function runAi() {
  const free = document.getElementById('aiFree').value.trim();
  const prefs = `${AI_STATE.strength}, ${AI_STATE.acidity}, ${AI_STATE.brew}, ${AI_STATE.milk}. ${free}`;
  document.getElementById('aiPrefsEcho').textContent = `Учтено: ${prefs || 'ваши предпочтения'}`;
  const list = document.getElementById('aiResultsList');
  list.innerHTML = '';
  PRODUCTS.slice(0, 3).forEach((p) => {
    const div = el('div', { class: 'rec-card' });
    div.innerHTML = `
      <h4>${escapeHtml(p.name)}</h4>
      <p>${escapeHtml(aiBlurb(p))}</p>
      <div class="rec-actions">
        <span class="price">${p.priceRub} ₽</span>
        <button type="button" class="btn-outline js-card" data-id="${p.id}">Карточка</button>
        <button type="button" class="btn-filled js-add" data-id="${p.id}">В корзину</button>
      </div>
    `;
    div.querySelector('.js-card').addEventListener('click', () => openModal(p.id));
    div.querySelector('.js-add').addEventListener('click', () => {
      addToCart(p.id, 1);
      setCartOpen(true);
    });
    list.appendChild(div);
  });
  document.getElementById('aiResults').dataset.open = '1';
  document.getElementById('aiResults').scrollIntoView({ behavior: 'smooth', block: 'start' });
}

function init() {
  renderCategoryChips();
  updateBadge();
  renderCartDrawer();

  buildChoiceChips('aiStrength', 'strength', AI_OPTIONS.strength);
  buildChoiceChips('aiAcidity', 'acidity', AI_OPTIONS.acidity);
  buildChoiceChips('aiBrew', 'brew', AI_OPTIONS.brew);
  buildChoiceChips('aiMilk', 'milk', AI_OPTIONS.milk);

  document.getElementById('btnAiRun').addEventListener('click', runAi);

  document.getElementById('btnCart').addEventListener('click', () => setCartOpen(true));
  document.getElementById('cartBackdrop').addEventListener('click', () => setCartOpen(false));
  document.getElementById('cartClose').addEventListener('click', () => setCartOpen(false));

  document.getElementById('modalClose').addEventListener('click', closeModal);
  document.getElementById('productModal').addEventListener('click', (e) => {
    if (e.target.id === 'productModal') closeModal();
  });
  document.getElementById('modalAddCart').addEventListener('click', () => {
    if (modalProductId) {
      addToCart(modalProductId, 1);
      closeModal();
      setCartOpen(true);
    }
  });

  document.getElementById('btnCheckout').addEventListener('click', () => {
    if (cartCount() === 0) {
      window.alert('Корзина пуста');
      return;
    }
    window.alert(`Прототип: заказ на ${cartTotalRub()} ₽. Дальше — экран оформления как в приложении.`);
  });
}

document.addEventListener('DOMContentLoaded', init);
