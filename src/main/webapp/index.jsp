<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>UrbanCart · user‑friendly storefront</title>
  <!-- Font Awesome 6 (free) -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
  <style>
    /* ---------- GLOBAL RESET & TYPOGRAPHY ---------- */
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Inter', 'Segoe UI', Roboto, system-ui, sans-serif;
      background: #f5f7fb;
      color: #1e293b;
      line-height: 1.5;
      display: flex;
      flex-direction: column;
      min-height: 100vh;
    }

    /* ---------- CUSTOM SCROLLBAR (nice touch) ---------- */
    ::-webkit-scrollbar {
      width: 8px;
      height: 8px;
    }
    ::-webkit-scrollbar-track {
      background: #e9eef3;
    }
    ::-webkit-scrollbar-thumb {
      background: #b9c7d9;
      border-radius: 20px;
    }
    ::-webkit-scrollbar-thumb:hover {
      background: #94a3b8;
    }

    /* ---------- HEADER ---------- */
    .header {
      background: white;
      box-shadow: 0 4px 20px rgba(0, 0, 0, 0.02), 0 1px 3px rgba(0, 0, 0, 0.03);
      padding: 0.8rem 2rem;
      display: flex;
      align-items: center;
      justify-content: space-between;
      flex-wrap: wrap;
      gap: 1rem;
      position: sticky;
      top: 0;
      z-index: 50;
      backdrop-filter: blur(6px);
      background: rgba(255, 255, 255, 0.9);
    }

    .brand {
      display: flex;
      align-items: center;
      gap: 10px;
      font-size: 1.5rem;
      font-weight: 700;
      letter-spacing: -0.3px;
      color: #0f172a;
    }

    .brand i {
      color: #3b82f6;
      font-size: 1.7rem;
    }

    .brand span {
      color: #3b82f6;
    }

    /* ---------- SEARCH (clean, pill-shaped) ---------- */
    .search-wrapper {
      display: flex;
      align-items: center;
      background: #f1f5f9;
      border-radius: 60px;
      padding: 0.15rem 0.15rem 0.15rem 1.2rem;
      flex: 1 1 320px;
      max-width: 480px;
      transition: box-shadow 0.2s, background 0.2s;
      border: 1px solid transparent;
    }

    .search-wrapper:focus-within {
      background: white;
      border-color: #3b82f6;
      box-shadow: 0 0 0 4px rgba(59, 130, 246, 0.1);
    }

    .search-wrapper i {
      color: #94a3b8;
      font-size: 1rem;
    }

    .search-wrapper input {
      border: none;
      background: transparent;
      padding: 0.7rem 0.8rem;
      font-size: 0.95rem;
      width: 100%;
      outline: none;
      color: #1e293b;
    }

    .search-wrapper input::placeholder {
      color: #94a3b8;
      font-weight: 400;
    }

    .search-btn {
      background: #3b82f6;
      border: none;
      border-radius: 60px;
      padding: 0.55rem 1.3rem;
      color: white;
      font-weight: 600;
      font-size: 0.9rem;
      cursor: pointer;
      transition: background 0.15s, transform 0.1s;
      display: flex;
      align-items: center;
      gap: 6px;
      white-space: nowrap;
      letter-spacing: 0.2px;
    }

    .search-btn:hover {
      background: #2563eb;
    }

    .search-btn:active {
      transform: scale(0.97);
    }

    /* ---------- CART TRIGGER BUTTON ---------- */
    .cart-trigger {
      display: flex;
      align-items: center;
      gap: 10px;
      background: white;
      border: 1px solid #e2e8f0;
      padding: 0.55rem 1.2rem 0.55rem 1rem;
      border-radius: 60px;
      font-weight: 600;
      font-size: 0.95rem;
      cursor: pointer;
      transition: all 0.2s;
      color: #1e293b;
      box-shadow: 0 1px 4px rgba(0, 0, 0, 0.02);
    }

    .cart-trigger i {
      font-size: 1.2rem;
      color: #3b82f6;
    }

    .cart-trigger:hover {
      background: #f8fafc;
      border-color: #cbd5e1;
    }

    .cart-badge {
      background: #3b82f6;
      color: white;
      border-radius: 40px;
      padding: 0.1rem 0.6rem;
      font-size: 0.8rem;
      font-weight: 700;
      line-height: 1.4;
      min-width: 24px;
      text-align: center;
    }

    /* ---------- CATEGORY NAVIGATION (clean chips) ---------- */
    .category-bar {
      background: white;
      padding: 0.8rem 2rem;
      display: flex;
      flex-wrap: wrap;
      gap: 0.6rem;
      border-bottom: 1px solid #eef2f6;
      box-shadow: 0 2px 8px rgba(0, 0, 0, 0.01);
    }

    .cat-chip {
      background: #f1f5f9;
      border: none;
      padding: 0.5rem 1.3rem;
      border-radius: 40px;
      font-size: 0.9rem;
      font-weight: 500;
      color: #334155;
      cursor: pointer;
      transition: all 0.15s;
      display: flex;
      align-items: center;
      gap: 6px;
    }

    .cat-chip i {
      font-size: 0.8rem;
      color: #64748b;
    }

    .cat-chip:hover {
      background: #e2e8f0;
    }

    .cat-chip.active {
      background: #3b82f6;
      color: white;
      font-weight: 600;
      box-shadow: 0 4px 10px rgba(59, 130, 246, 0.25);
    }

    .cat-chip.active i {
      color: white;
    }

    /* ---------- MAIN LAYOUT (grid + sticky cart sidebar) ---------- */
    .store-layout {
      display: flex;
      flex-wrap: wrap;
      max-width: 1400px;
      margin: 0 auto;
      padding: 2rem 1.8rem;
      gap: 2rem;
      flex: 1;
    }

    .products-area {
      flex: 3 1 600px;
    }

    .products-header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      margin-bottom: 1.5rem;
      flex-wrap: wrap;
      gap: 0.8rem;
    }

    .products-header h2 {
      font-size: 1.5rem;
      font-weight: 700;
      color: #0f172a;
    }

    .products-header span {
      color: #64748b;
      font-weight: 400;
      font-size: 0.95rem;
      margin-left: 8px;
    }

    /* ---------- PRODUCT GRID ---------- */
    .product-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
      gap: 1.5rem;
    }

    .product-card {
      background: white;
      border-radius: 24px;
      padding: 1.4rem 1rem 1.2rem;
      box-shadow: 0 6px 16px rgba(0, 0, 0, 0.02), 0 2px 8px rgba(0, 0, 0, 0.03);
      transition: transform 0.2s, box-shadow 0.25s;
      display: flex;
      flex-direction: column;
      align-items: center;
      text-align: center;
      border: 1px solid #f1f5f9;
      position: relative;
    }

    .product-card:hover {
      transform: translateY(-6px);
      box-shadow: 0 20px 30px -12px rgba(0, 0, 0, 0.1);
      border-color: #e2e8f0;
    }

    .product-icon {
      background: #eff6ff;
      width: 90px;
      height: 90px;
      border-radius: 30px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 2.8rem;
      color: #3b82f6;
      margin-bottom: 1rem;
      transition: background 0.2s;
    }

    .product-card:hover .product-icon {
      background: #dbeafe;
    }

    .product-name {
      font-size: 1.1rem;
      font-weight: 700;
      color: #0f172a;
      margin-bottom: 0.2rem;
      line-height: 1.3;
    }

    .product-cat {
      font-size: 0.75rem;
      text-transform: uppercase;
      letter-spacing: 0.4px;
      color: #64748b;
      margin-bottom: 0.7rem;
      font-weight: 500;
    }

    .product-price {
      font-size: 1.4rem;
      font-weight: 800;
      color: #0f172a;
      margin: 0.4rem 0 0.9rem;
    }

    .add-btn {
      background: #3b82f6;
      color: white;
      border: none;
      border-radius: 50px;
      padding: 0.7rem 1.2rem;
      width: 100%;
      font-weight: 600;
      font-size: 0.9rem;
      cursor: pointer;
      transition: all 0.15s;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      margin-top: auto;
      box-shadow: 0 4px 10px rgba(59, 130, 246, 0.25);
      letter-spacing: 0.2px;
    }

    .add-btn:hover {
      background: #2563eb;
      box-shadow: 0 8px 16px rgba(59, 130, 246, 0.3);
    }

    .add-btn:active {
      transform: scale(0.97);
    }

    .add-btn i {
      font-size: 0.9rem;
    }

    /* ---------- CART SIDEBAR (sticky, friendly) ---------- */
    .cart-sidebar {
      flex: 1 1 320px;
      max-width: 360px;
      background: white;
      border-radius: 28px;
      box-shadow: 0 12px 30px rgba(0, 0, 0, 0.04);
      padding: 1.5rem 1.4rem 1.6rem;
      height: fit-content;
      position: sticky;
      top: 88px;
      border: 1px solid #f1f5f9;
    }

    .cart-sidebar h3 {
      display: flex;
      align-items: center;
      gap: 10px;
      font-size: 1.3rem;
      font-weight: 700;
      color: #0f172a;
      margin-bottom: 0.3rem;
    }

    .cart-sidebar h3 i {
      color: #3b82f6;
      font-size: 1.4rem;
    }

    .cart-subhead {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 1rem;
      color: #64748b;
      font-size: 0.85rem;
      border-bottom: 1px solid #eef2f6;
      padding-bottom: 0.7rem;
    }

    .clear-cart-link {
      background: transparent;
      border: none;
      color: #94a3b8;
      font-size: 0.8rem;
      cursor: pointer;
      transition: color 0.15s;
      display: flex;
      align-items: center;
      gap: 4px;
      padding: 0.2rem 0.4rem;
      border-radius: 20px;
    }

    .clear-cart-link:hover {
      color: #dc2626;
      background: #fef2f2;
    }

    .cart-items-list {
      list-style: none;
      max-height: 320px;
      overflow-y: auto;
      padding-right: 4px;
      margin-bottom: 1.2rem;
    }

    .cart-item {
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 0.85rem 0;
      border-bottom: 1px solid #f1f5f9;
      font-size: 0.95rem;
      gap: 0.5rem;
    }

    .cart-item:last-child {
      border-bottom: none;
    }

    .cart-item-info {
      flex: 1;
    }

    .cart-item-name {
      font-weight: 600;
      color: #1e293b;
      display: block;
      font-size: 0.95rem;
    }

    .cart-item-meta {
      font-size: 0.8rem;
      color: #64748b;
      display: flex;
      gap: 8px;
      margin-top: 2px;
    }

    .cart-item-price {
      font-weight: 700;
      color: #0f172a;
      font-size: 0.95rem;
      white-space: nowrap;
    }

    .cart-item-actions {
      display: flex;
      align-items: center;
      gap: 6px;
    }

    .qty-btn {
      background: transparent;
      border: 1px solid #e2e8f0;
      width: 24px;
      height: 24px;
      border-radius: 8px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 0.7rem;
      color: #475569;
      cursor: pointer;
      transition: all 0.1s;
      font-weight: 600;
    }

    .qty-btn:hover {
      background: #f1f5f9;
      border-color: #94a3b8;
    }

    .item-qty-display {
      font-size: 0.85rem;
      font-weight: 600;
      min-width: 22px;
      text-align: center;
      color: #1e293b;
    }

    .remove-btn {
      background: transparent;
      border: none;
      color: #cbd5e1;
      cursor: pointer;
      font-size: 1.1rem;
      padding: 0 0.2rem;
      transition: color 0.15s;
      line-height: 1;
    }

    .remove-btn:hover {
      color: #dc2626;
    }

    .cart-total-row {
      display: flex;
      justify-content: space-between;
      align-items: center;
      border-top: 2px solid #eef2f6;
      padding-top: 1rem;
      margin-top: 0.5rem;
      font-weight: 700;
      font-size: 1.2rem;
      color: #0f172a;
    }

    .cart-total-row span:first-child {
      font-weight: 500;
      font-size: 1rem;
      color: #475569;
    }

    .checkout-btn {
      background: #ffc857;
      border: none;
      border-radius: 50px;
      padding: 0.9rem 1.5rem;
      width: 100%;
      font-weight: 700;
      font-size: 1rem;
      color: #0f172a;
      cursor: pointer;
      transition: all 0.2s;
      margin-top: 1.2rem;
      letter-spacing: 0.3px;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      box-shadow: 0 6px 14px rgba(255, 200, 87, 0.4);
    }

    .checkout-btn:hover {
      background: #f5b73d;
      box-shadow: 0 10px 20px rgba(255, 200, 87, 0.5);
    }

    .checkout-btn:active {
      transform: scale(0.98);
    }

    .empty-cart {
      text-align: center;
      padding: 2rem 0 1.2rem;
      color: #94a3b8;
      font-size: 0.95rem;
      display: flex;
      flex-direction: column;
      align-items: center;
      gap: 8px;
    }

    .empty-cart i {
      font-size: 2.5rem;
      color: #cbd5e1;
      margin-bottom: 0.2rem;
    }

    /* ---------- FOOTER ---------- */
    .footer {
      text-align: center;
      padding: 1.5rem 1rem;
      color: #94a3b8;
      font-size: 0.85rem;
      border-top: 1px solid #e2e8f0;
      background: white;
      margin-top: 2rem;
    }

    .footer i {
      color: #3b82f6;
      margin-right: 4px;
    }

    /* ---------- RESPONSIVE ---------- */
    @media (max-width: 900px) {
      .store-layout {
        flex-direction: column;
        padding: 1.5rem 1rem;
        gap: 1.5rem;
      }

      .cart-sidebar {
        max-width: 100%;
        position: static;
      }

      .header {
        padding: 0.7rem 1rem;
      }

      .search-wrapper {
        max-width: 100%;
      }
    }

    @media (max-width: 550px) {
      .product-grid {
        grid-template-columns: repeat(auto-fill, minmax(150px, 1fr));
        gap: 1rem;
      }

      .product-icon {
        width: 70px;
        height: 70px;
        font-size: 2rem;
      }

      .product-name {
        font-size: 0.95rem;
      }

      .product-price {
        font-size: 1.2rem;
      }

      .category-bar {
        padding: 0.7rem 1rem;
      }

      .header {
        flex-direction: column;
        align-items: stretch;
      }

      .brand {
        justify-content: center;
      }

      .cart-trigger {
        justify-content: center;
      }
    }
  </style>
</head>
<body>

  <!-- ========== HEADER ========== -->
  <header class="header">
    <div class="brand">
      <i class="fas fa-bag-shopping"></i> Urban<span>Cart</span>
    </div>

    <div class="search-wrapper">
      <i class="fas fa-search"></i>
      <input type="text" id="searchInput" placeholder="Search products, brands, categories...">
      <button class="search-btn" id="searchBtn">
        <i class="fas fa-arrow-right"></i> Search
      </button>
    </div>

    <div class="cart-trigger" id="cartTrigger">
      <i class="fas fa-shopping-cart"></i>
      <span>Cart</span>
      <span class="cart-badge" id="cartBadge">0</span>
    </div>
  </header>

  <!-- ========== CATEGORY FILTER CHIPS ========== -->
  <nav class="category-bar" id="categoryBar">
    <button class="cat-chip active" data-category="all"><i class="fas fa-th-large"></i> All</button>
    <button class="cat-chip" data-category="electronics"><i class="fas fa-plug"></i> Electronics</button>
    <button class="cat-chip" data-category="clothing"><i class="fas fa-tshirt"></i> Clothing</button>
    <button class="cat-chip" data-category="home"><i class="fas fa-home"></i> Home</button>
    <button class="cat-chip" data-category="accessories"><i class="fas fa-tag"></i> Accessories</button>
  </nav>

  <!-- ========== MAIN STORE LAYOUT ========== -->
  <div class="store-layout">
    <!-- PRODUCTS AREA -->
    <section class="products-area">
      <div class="products-header">
        <h2>
          <i class="fas fa-box-open" style="color:#3b82f6; margin-right:6px;"></i>
          Products
          <span id="productCount"></span>
        </h2>
      </div>
      <div class="product-grid" id="productGrid"></div>
    </section>

    <!-- CART SIDEBAR -->
    <aside class="cart-sidebar" id="cartSidebar">
      <h3><i class="fas fa-basket-shopping"></i> Your cart</h3>
      <div class="cart-subhead">
        <span id="cartItemCountText">0 items</span>
        <button class="clear-cart-link" id="clearCartBtn">
          <i class="fas fa-trash-alt"></i> Clear all
        </button>
      </div>

      <ul class="cart-items-list" id="cartItemsList"></ul>

      <div class="cart-total-row">
        <span>Total</span>
        <span id="cartTotalAmount">$0.00</span>
      </div>

      <button class="checkout-btn" id="checkoutBtn">
        <i class="fas fa-credit-card"></i> Checkout
      </button>
    </aside>
  </div>

  <!-- ========== FOOTER ========== -->
  <footer class="footer">
    <i class="fas fa-lock"></i> Secure demo · all data stays in your browser
  </footer>

  <script>
    (function() {
      // -------------------- PRODUCT DATA --------------------
      const products = [
        { id: 1, name: 'Wireless Headphones', price: 89.99, category: 'electronics', icon: 'fa-headphones' },
        { id: 2, name: 'Smart Watch', price: 149.99, category: 'electronics', icon: 'fa-clock' },
        { id: 3, name: 'Bluetooth Speaker', price: 59.99, category: 'electronics', icon: 'fa-volume-up' },
        { id: 4, name: 'Cotton T-Shirt', price: 19.99, category: 'clothing', icon: 'fa-tshirt' },
        { id: 5, name: 'Denim Jeans', price: 49.99, category: 'clothing', icon: 'fa-user' },
        { id: 6, name: 'Winter Hoodie', price: 44.99, category: 'clothing', icon: 'fa-thermometer-half' },
        { id: 7, name: 'Table Lamp', price: 34.50, category: 'home', icon: 'fa-lightbulb' },
        { id: 8, name: 'Ceramic Mug', price: 14.99, category: 'home', icon: 'fa-mug-hot' },
        { id: 9, name: 'Leather Wallet', price: 29.99, category: 'accessories', icon: 'fa-wallet' },
        { id: 10, name: 'Sunglasses', price: 24.99, category: 'accessories', icon: 'fa-sun' },
        { id: 11, name: 'Backpack', price: 54.99, category: 'accessories', icon: 'fa-bag-shopping' },
        { id: 12, name: 'E‑Reader', price: 119.00, category: 'electronics', icon: 'fa-tablet-alt' }
      ];

      // -------------------- STATE --------------------
      let currentCategory = 'all';
      let searchQuery = '';
      let cart = [];  // { id, name, price, quantity }

      // -------------------- DOM REFS --------------------
      const productGrid = document.getElementById('productGrid');
      const productCountSpan = document.getElementById('productCount');
      const categoryBar = document.getElementById('categoryBar');
      const searchInput = document.getElementById('searchInput');
      const searchBtn = document.getElementById('searchBtn');
      const cartBadge = document.getElementById('cartBadge');
      const cartItemCountText = document.getElementById('cartItemCountText');
      const cartItemsList = document.getElementById('cartItemsList');
      const cartTotalAmount = document.getElementById('cartTotalAmount');
      const clearCartBtn = document.getElementById('clearCartBtn');
      const checkoutBtn = document.getElementById('checkoutBtn');
      const cartTrigger = document.getElementById('cartTrigger');

      // -------------------- UTILS --------------------
      const formatPrice = (price) => `$${price.toFixed(2)}`;

      // -------------------- RENDER PRODUCTS --------------------
      function renderProducts() {
        const filtered = products.filter(product => {
          const categoryMatch = currentCategory === 'all' || product.category === currentCategory;
          const searchMatch = product.name.toLowerCase().includes(searchQuery.toLowerCase());
          return categoryMatch && searchMatch;
        });

        // Update count text
        productCountSpan.textContent = `(${filtered.length} item${filtered.length !== 1 ? 's' : ''})`;

        if (filtered.length === 0) {
          productGrid.innerHTML = `
            <div style="grid-column:1/-1; text-align:center; padding:3rem 1rem; color:#94a3b8;">
              <i class="fas fa-search" style="font-size:2.5rem; margin-bottom:1rem; opacity:0.4;"></i>
              <p style="font-size:1.1rem; font-weight:500;">No products match your filter.</p>
              <p style="font-size:0.9rem;">Try a different search or category.</p>
            </div>
          `;
          return;
        }

        let html = '';
        filtered.forEach(product => {
          html += `
            <div class="product-card">
              <div class="product-icon">
                <i class="fas ${product.icon}"></i>
              </div>
              <div class="product-name">${product.name}</div>
              <div class="product-cat">${product.category}</div>
              <div class="product-price">${formatPrice(product.price)}</div>
              <button class="add-btn" data-id="${product.id}" data-name="${product.name}" data-price="${product.price}">
                <i class="fas fa-plus-circle"></i> Add to cart
              </button>
            </div>
          `;
        });
        productGrid.innerHTML = html;

        // Add event listeners to "Add to cart" buttons
        document.querySelectorAll('.add-btn').forEach(btn => {
          btn.addEventListener('click', (e) => {
            e.stopPropagation();
            const id = Number(btn.dataset.id);
            const name = btn.dataset.name;
            const price = parseFloat(btn.dataset.price);
            addToCart(id, name, price);
          });
        });
      }

      // -------------------- CART LOGIC --------------------
      function addToCart(id, name, price) {
        const existing = cart.find(item => item.id === id);
        if (existing) {
          existing.quantity += 1;
        } else {
          cart.push({ id, name, price, quantity: 1 });
        }
        updateCartUI();
      }

      function removeFromCart(id) {
        cart = cart.filter(item => item.id !== id);
        updateCartUI();
      }

      function changeQuantity(id, delta) {
        const item = cart.find(item => item.id === id);
        if (!item) return;
        const newQty = item.quantity + delta;
        if (newQty <= 0) {
          removeFromCart(id);
        } else {
          item.quantity = newQty;
          updateCartUI();
        }
      }

      function clearCart() {
        cart = [];
        updateCartUI();
      }

      // -------------------- RENDER CART UI --------------------
      function updateCartUI() {
        const totalItems = cart.reduce((sum, item) => sum + item.quantity, 0);
        cartBadge.textContent = totalItems;
        cartItemCountText.textContent = `${totalItems} item${totalItems !== 1 ? 's' : ''}`;

        if (cart.length === 0) {
          cartItemsList.innerHTML = `
            <li class="empty-cart">
              <i class="fas fa-shopping-basket"></i>
              <span>Your cart is empty</span>
              <span style="font-size:0.8rem;">Add something you like!</span>
            </li>
          `;
          cartTotalAmount.textContent = '$0.00';
          return;
        }

        let itemsHtml = '';
        let total = 0;

        cart.forEach(item => {
          const subtotal = item.price * item.quantity;
          total += subtotal;
          itemsHtml += `
            <li class="cart-item">
              <div class="cart-item-info">
                <span class="cart-item-name">${item.name}</span>
                <div class="cart-item-meta">
                  <span>${formatPrice(item.price)} each</span>
                </div>
              </div>
              <div class="cart-item-actions">
                <button class="qty-btn" data-id="${item.id}" data-delta="-1">−</button>
                <span class="item-qty-display">${item.quantity}</span>
                <button class="qty-btn" data-id="${item.id}" data-delta="1">+</button>
                <button class="remove-btn" data-id="${item.id}" title="Remove item">
                  <i class="fas fa-times-circle"></i>
                </button>
              </div>
              <div class="cart-item-price">${formatPrice(subtotal)}</div>
            </li>
          `;
        });

        cartItemsList.innerHTML = itemsHtml;
        cartTotalAmount.textContent = formatPrice(total);

        // Attach event listeners for quantity and remove buttons
        document.querySelectorAll('.qty-btn').forEach(btn => {
          btn.addEventListener('click', (e) => {
            e.stopPropagation();
            const id = Number(btn.dataset.id);
            const delta = Number(btn.dataset.delta);
            changeQuantity(id, delta);
          });
        });

        document.querySelectorAll('.remove-btn').forEach(btn => {
          btn.addEventListener('click', (e) => {
            e.stopPropagation();
            const id = Number(btn.dataset.id);
            removeFromCart(id);
          });
        });
      }

      // -------------------- CATEGORY FILTER --------------------
      categoryBar.addEventListener('click', (e) => {
        const chip = e.target.closest('.cat-chip');
        if (!chip) return;

        // update active class
        document.querySelectorAll('.cat-chip').forEach(c => c.classList.remove('active'));
        chip.classList.add('active');

        currentCategory = chip.dataset.category;
        renderProducts();
      });

      // -------------------- SEARCH --------------------
      function performSearch() {
        searchQuery = searchInput.value.trim();
        renderProducts();
      }

      searchBtn.addEventListener('click', performSearch);
      searchInput.addEventListener('keyup', (e) => {
        if (e.key === 'Enter') performSearch();
      });

      // -------------------- CART TRIGGER (scroll to sidebar) --------------------
      cartTrigger.addEventListener('click', () => {
        document.getElementById('cartSidebar').scrollIntoView({ behavior: 'smooth', block: 'center' });
      });

      // -------------------- CLEAR CART --------------------
      clearCartBtn.addEventListener('click', () => {
        if (cart.length > 0) clearCart();
      });

      // -------------------- CHECKOUT --------------------
      checkoutBtn.addEventListener('click', () => {
        if (cart.length === 0) {
          alert('🛒 Your cart is empty. Add some products first!');
          return;
        }
        const total = cart.reduce((sum, item) => sum + item.price * item.quantity, 0);
        const itemCount = cart.reduce((s, i) => s + i.quantity, 0);
        alert(`✅ Demo checkout\n\nItems: ${itemCount}\nTotal: ${formatPrice(total)}\n\nThank you for shopping with UrbanCart!`);
        // In a real app you would redirect to payment.
      });

      // -------------------- INITIAL RENDER --------------------
      renderProducts();
      updateCartUI();
    })();
  </script>
</body>
</html>
