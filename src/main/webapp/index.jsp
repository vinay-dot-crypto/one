<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>SunnyShop · friendly storefront</title>
  <!-- Font Awesome 6 -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
  <style>
    /* ========== GLOBAL RESET & TYPOGRAPHY ========== */
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Inter', 'Segoe UI', Roboto, system-ui, sans-serif;
      background: #fef9f0;          /* soft warm cream */
      color: #2d3a4b;
      line-height: 1.5;
      display: flex;
      flex-direction: column;
      min-height: 100vh;
    }

    /* nice scrollbar */
    ::-webkit-scrollbar {
      width: 8px;
      height: 8px;
    }
    ::-webkit-scrollbar-track {
      background: #f5ede4;
    }
    ::-webkit-scrollbar-thumb {
      background: #e6c9a8;
      border-radius: 20px;
    }
    ::-webkit-scrollbar-thumb:hover {
      background: #d4b48c;
    }

    /* ========== HEADER ========== */
    .app-header {
      background: #ffffff;
      box-shadow: 0 6px 18px rgba(230, 180, 140, 0.12);
      padding: 0.8rem 2rem;
      display: flex;
      align-items: center;
      justify-content: space-between;
      flex-wrap: wrap;
      gap: 1rem;
      position: sticky;
      top: 0;
      z-index: 50;
      border-bottom: 2px solid #ffe6d5;
    }

    .brand {
      display: flex;
      align-items: center;
      gap: 10px;
      font-size: 1.6rem;
      font-weight: 800;
      letter-spacing: -0.5px;
      color: #2d3a4b;
    }

    .brand i {
      background: #ff8a5c;
      color: white;
      padding: 10px;
      border-radius: 16px;
      font-size: 1.2rem;
      box-shadow: 0 6px 12px rgba(255, 138, 92, 0.25);
    }

    .brand span {
      color: #ff8a5c;
    }

    /* ========== SEARCH (rounded, friendly) ========== */
    .search-box {
      display: flex;
      align-items: center;
      background: #fff6ed;
      border-radius: 60px;
      padding: 0.2rem 0.2rem 0.2rem 1.2rem;
      flex: 1 1 300px;
      max-width: 460px;
      border: 2px solid transparent;
      transition: all 0.2s;
    }

    .search-box:focus-within {
      border-color: #ff8a5c;
      background: white;
      box-shadow: 0 0 0 4px rgba(255, 138, 92, 0.12);
    }

    .search-box i {
      color: #b88a6a;
      font-size: 1rem;
    }

    .search-box input {
      border: none;
      background: transparent;
      padding: 0.7rem 0.8rem;
      font-size: 0.95rem;
      width: 100%;
      outline: none;
      color: #2d3a4b;
    }

    .search-box input::placeholder {
      color: #c4a68a;
      font-weight: 400;
    }

    .search-go {
      background: #ff8a5c;
      border: none;
      border-radius: 60px;
      padding: 0.55rem 1.3rem;
      color: white;
      font-weight: 700;
      font-size: 0.85rem;
      cursor: pointer;
      transition: all 0.15s;
      display: flex;
      align-items: center;
      gap: 6px;
      white-space: nowrap;
      box-shadow: 0 4px 10px rgba(255, 138, 92, 0.3);
    }

    .search-go:hover {
      background: #e67a4a;
      transform: translateY(-1px);
    }

    .search-go:active {
      transform: scale(0.96);
    }

    /* ========== CART BUTTON ========== */
    .cart-btn {
      display: flex;
      align-items: center;
      gap: 10px;
      background: #ffffff;
      border: 2px solid #ffe6d5;
      padding: 0.5rem 1.1rem 0.5rem 0.9rem;
      border-radius: 60px;
      font-weight: 700;
      font-size: 0.95rem;
      cursor: pointer;
      transition: all 0.2s;
      color: #2d3a4b;
    }

    .cart-btn i {
      font-size: 1.2rem;
      color: #ff8a5c;
    }

    .cart-btn:hover {
      background: #fff6ed;
      border-color: #ffb89c;
    }

    .cart-badge {
      background: #ff8a5c;
      color: white;
      border-radius: 40px;
      padding: 0.1rem 0.6rem;
      font-size: 0.75rem;
      font-weight: 800;
      line-height: 1.5;
      min-width: 24px;
      text-align: center;
      box-shadow: 0 2px 6px rgba(255, 138, 92, 0.4);
    }

    /* ========== CATEGORY CHIPS ========== */
    .category-bar {
      background: #ffffff;
      padding: 0.9rem 2rem;
      display: flex;
      flex-wrap: wrap;
      gap: 0.6rem;
      border-bottom: 2px solid #ffe6d5;
    }

    .cat-chip {
      background: #fff6ed;
      border: 1.5px solid #ffe6d5;
      padding: 0.5rem 1.3rem;
      border-radius: 40px;
      font-size: 0.9rem;
      font-weight: 600;
      color: #5f4b3a;
      cursor: pointer;
      transition: all 0.15s;
      display: flex;
      align-items: center;
      gap: 7px;
    }

    .cat-chip i {
      font-size: 0.8rem;
      color: #ff8a5c;
    }

    .cat-chip:hover {
      background: #ffe6d5;
      border-color: #ffb89c;
    }

    .cat-chip.active {
      background: #ff8a5c;
      border-color: #ff8a5c;
      color: white;
      box-shadow: 0 6px 12px rgba(255, 138, 92, 0.3);
    }

    .cat-chip.active i {
      color: white;
    }

    /* ========== STORE LAYOUT (app-like) ========== */
    .store-wrap {
      display: flex;
      flex-wrap: wrap;
      max-width: 1400px;
      margin: 0 auto;
      padding: 1.8rem 1.8rem 2.5rem;
      gap: 2rem;
      flex: 1;
    }

    .products-panel {
      flex: 3 1 600px;
    }

    .panel-head {
      display: flex;
      align-items: center;
      justify-content: space-between;
      margin-bottom: 1.4rem;
      flex-wrap: wrap;
      gap: 0.6rem;
    }

    .panel-head h2 {
      font-size: 1.6rem;
      font-weight: 800;
      color: #2d3a4b;
      display: flex;
      align-items: center;
      gap: 10px;
    }

    .panel-head h2 i {
      color: #ff8a5c;
      font-size: 1.5rem;
    }

    .product-count {
      font-size: 0.9rem;
      color: #a5866a;
      font-weight: 500;
      background: #fff6ed;
      padding: 0.3rem 0.9rem;
      border-radius: 40px;
      border: 1px solid #ffe6d5;
    }

    /* ========== PRODUCT GRID ========== */
    .product-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(210px, 1fr));
      gap: 1.4rem;
    }

    .product-card {
      background: white;
      border-radius: 28px;
      padding: 1.4rem 1rem 1.2rem;
      box-shadow: 0 8px 20px rgba(230, 180, 140, 0.1), 0 2px 6px rgba(230, 180, 140, 0.06);
      transition: all 0.25s ease;
      display: flex;
      flex-direction: column;
      align-items: center;
      text-align: center;
      border: 1.5px solid #fff1e6;
      position: relative;
    }

    .product-card:hover {
      transform: translateY(-5px);
      box-shadow: 0 20px 30px -12px rgba(255, 138, 92, 0.25);
      border-color: #ffdac8;
    }

    .product-icon {
      background: #fff1e6;
      width: 88px;
      height: 88px;
      border-radius: 28px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 2.6rem;
      color: #ff8a5c;
      margin-bottom: 1rem;
      transition: all 0.2s;
    }

    .product-card:hover .product-icon {
      background: #ffe3d5;
      transform: scale(1.03);
    }

    .product-name {
      font-size: 1.05rem;
      font-weight: 700;
      color: #2d3a4b;
      margin-bottom: 0.2rem;
      line-height: 1.3;
    }

    .product-cat {
      font-size: 0.7rem;
      text-transform: uppercase;
      letter-spacing: 0.5px;
      color: #b88a6a;
      margin-bottom: 0.7rem;
      font-weight: 600;
    }

    .product-price {
      font-size: 1.35rem;
      font-weight: 800;
      color: #2d3a4b;
      margin: 0.2rem 0 0.9rem;
    }

    .add-btn {
      background: #ff8a5c;
      color: white;
      border: none;
      border-radius: 50px;
      padding: 0.75rem 1.2rem;
      width: 100%;
      font-weight: 700;
      font-size: 0.9rem;
      cursor: pointer;
      transition: all 0.15s;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      margin-top: auto;
      box-shadow: 0 6px 12px rgba(255, 138, 92, 0.3);
    }

    .add-btn:hover {
      background: #e67a4a;
      box-shadow: 0 10px 18px rgba(255, 138, 92, 0.4);
      transform: translateY(-1px);
    }

    .add-btn:active {
      transform: scale(0.96);
    }

    /* ========== CART SIDEBAR ========== */
    .cart-panel {
      flex: 1 1 320px;
      max-width: 370px;
      background: white;
      border-radius: 32px;
      box-shadow: 0 12px 30px rgba(230, 180, 140, 0.15);
      padding: 1.6rem 1.4rem 1.5rem;
      height: fit-content;
      position: sticky;
      top: 90px;
      border: 2px solid #fff1e6;
    }

    .cart-panel h3 {
      display: flex;
      align-items: center;
      gap: 10px;
      font-size: 1.3rem;
      font-weight: 800;
      color: #2d3a4b;
      margin-bottom: 0.2rem;
    }

    .cart-panel h3 i {
      color: #ff8a5c;
      font-size: 1.4rem;
    }

    .cart-info-row {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 1rem;
      color: #a5866a;
      font-size: 0.85rem;
      border-bottom: 2px dashed #ffe6d5;
      padding-bottom: 0.8rem;
    }

    .clear-link {
      background: transparent;
      border: none;
      color: #c4a68a;
      font-size: 0.8rem;
      cursor: pointer;
      transition: color 0.15s;
      display: flex;
      align-items: center;
      gap: 5px;
      padding: 0.2rem 0.5rem;
      border-radius: 20px;
    }

    .clear-link:hover {
      color: #dc2626;
      background: #fef2f2;
    }

    .cart-list {
      list-style: none;
      max-height: 300px;
      overflow-y: auto;
      padding-right: 4px;
      margin-bottom: 1.2rem;
    }

    .cart-item {
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 0.9rem 0;
      border-bottom: 1px solid #fff1e6;
      gap: 0.5rem;
    }

    .cart-item:last-child {
      border-bottom: none;
    }

    .cart-item-info {
      flex: 1;
    }

    .cart-item-name {
      font-weight: 700;
      color: #2d3a4b;
      font-size: 0.95rem;
      display: block;
    }

    .cart-item-meta {
      font-size: 0.8rem;
      color: #b88a6a;
      margin-top: 2px;
    }

    .cart-item-price {
      font-weight: 800;
      color: #2d3a4b;
      font-size: 0.95rem;
      white-space: nowrap;
    }

    .cart-item-actions {
      display: flex;
      align-items: center;
      gap: 5px;
    }

    .qty-btn {
      background: #fff6ed;
      border: 1.5px solid #ffe6d5;
      width: 26px;
      height: 26px;
      border-radius: 10px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 0.8rem;
      color: #5f4b3a;
      cursor: pointer;
      transition: all 0.1s;
      font-weight: 700;
    }

    .qty-btn:hover {
      background: #ffe6d5;
      border-color: #ffb89c;
    }

    .item-qty {
      font-size: 0.9rem;
      font-weight: 700;
      min-width: 22px;
      text-align: center;
      color: #2d3a4b;
    }

    .remove-btn {
      background: transparent;
      border: none;
      color: #d4b48c;
      cursor: pointer;
      font-size: 1.1rem;
      padding: 0 0.2rem;
      transition: color 0.15s;
    }

    .remove-btn:hover {
      color: #dc2626;
    }

    .cart-total-row {
      display: flex;
      justify-content: space-between;
      align-items: center;
      border-top: 2px solid #ffe6d5;
      padding-top: 1rem;
      margin-top: 0.3rem;
      font-weight: 800;
      font-size: 1.25rem;
      color: #2d3a4b;
    }

    .cart-total-row span:first-child {
      font-weight: 600;
      font-size: 1rem;
      color: #5f4b3a;
    }

    .checkout-btn {
      background: #ffc857;
      border: none;
      border-radius: 50px;
      padding: 1rem 1.5rem;
      width: 100%;
      font-weight: 800;
      font-size: 1rem;
      color: #2d3a4b;
      cursor: pointer;
      transition: all 0.2s;
      margin-top: 1.2rem;
      letter-spacing: 0.3px;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      box-shadow: 0 6px 14px rgba(255, 200, 87, 0.45);
    }

    .checkout-btn:hover {
      background: #f5b73d;
      box-shadow: 0 10px 22px rgba(255, 200, 87, 0.55);
      transform: translateY(-1px);
    }

    .checkout-btn:active {
      transform: scale(0.97);
    }

    .empty-cart {
      text-align: center;
      padding: 2.5rem 0 1.5rem;
      color: #c4a68a;
      font-size: 0.95rem;
      display: flex;
      flex-direction: column;
      align-items: center;
      gap: 6px;
    }

    .empty-cart i {
      font-size: 2.8rem;
      color: #ffe6d5;
      margin-bottom: 0.2rem;
    }

    /* ========== FOOTER ========== */
    .footer {
      text-align: center;
      padding: 1.5rem 1rem;
      color: #b88a6a;
      font-size: 0.85rem;
      border-top: 2px solid #ffe6d5;
      background: white;
      margin-top: 1.5rem;
    }

    .footer i {
      color: #ff8a5c;
      margin-right: 5px;
    }

    /* ========== RESPONSIVE ========== */
    @media (max-width: 900px) {
      .store-wrap {
        flex-direction: column;
        padding: 1.5rem 1rem;
        gap: 1.5rem;
      }

      .cart-panel {
        max-width: 100%;
        position: static;
      }

      .app-header {
        padding: 0.7rem 1rem;
      }

      .search-box {
        max-width: 100%;
      }
    }

    @media (max-width: 550px) {
      .product-grid {
        grid-template-columns: repeat(auto-fill, minmax(150px, 1fr));
        gap: 1rem;
      }

      .product-icon {
        width: 68px;
        height: 68px;
        font-size: 2rem;
        border-radius: 22px;
      }

      .product-name {
        font-size: 0.9rem;
      }

      .product-price {
        font-size: 1.15rem;
      }

      .category-bar {
        padding: 0.7rem 1rem;
      }

      .app-header {
        flex-direction: column;
        align-items: stretch;
      }

      .brand {
        justify-content: center;
      }

      .cart-btn {
        justify-content: center;
      }
    }
  </style>
</head>
<body>

  <!-- ========== HEADER ========== -->
  <header class="app-header">
    <div class="brand">
      <i class="fas fa-sun"></i> Sunny<span>Shop</span>
    </div>

    <div class="search-box">
      <i class="fas fa-search"></i>
      <input type="text" id="searchInput" placeholder="Search for products...">
      <button class="search-go" id="searchBtn">
        <i class="fas fa-arrow-right"></i> Go
      </button>
    </div>

    <div class="cart-btn" id="cartTrigger">
      <i class="fas fa-shopping-bag"></i>
      <span>Cart</span>
      <span class="cart-badge" id="cartBadge">0</span>
    </div>
  </header>

  <!-- ========== CATEGORY CHIPS ========== -->
  <nav class="category-bar" id="categoryBar">
    <button class="cat-chip active" data-category="all"><i class="fas fa-th-large"></i> All</button>
    <button class="cat-chip" data-category="electronics"><i class="fas fa-plug"></i> Electronics</button>
    <button class="cat-chip" data-category="clothing"><i class="fas fa-tshirt"></i> Clothing</button>
    <button class="cat-chip" data-category="home"><i class="fas fa-home"></i> Home</button>
    <button class="cat-chip" data-category="accessories"><i class="fas fa-tag"></i> Accessories</button>
  </nav>

  <!-- ========== STORE LAYOUT ========== -->
  <div class="store-wrap">
    <!-- PRODUCTS -->
    <section class="products-panel">
      <div class="panel-head">
        <h2><i class="fas fa-gem"></i> Products</h2>
        <span class="product-count" id="productCount">0 items</span>
      </div>
      <div class="product-grid" id="productGrid"></div>
    </section>

    <!-- CART SIDEBAR -->
    <aside class="cart-panel" id="cartPanel">
      <h3><i class="fas fa-basket-shopping"></i> My Cart</h3>
      <div class="cart-info-row">
        <span id="cartItemCountText">0 items</span>
        <button class="clear-link" id="clearCartBtn">
          <i class="fas fa-trash-alt"></i> Clear
        </button>
      </div>

      <ul class="cart-list" id="cartList"></ul>

      <div class="cart-total-row">
        <span>Total</span>
        <span id="cartTotal">$0.00</span>
      </div>

      <button class="checkout-btn" id="checkoutBtn">
        <i class="fas fa-credit-card"></i> Checkout
      </button>
    </aside>
  </div>

  <!-- ========== FOOTER ========== -->
  <footer class="footer">
    <i class="fas fa-heart"></i> SunnyShop · friendly demo · data stays in your browser
  </footer>

  <script>
    (function() {
      // -------------------- PRODUCTS --------------------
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
      let cart = [];

      // -------------------- DOM --------------------
      const productGrid = document.getElementById('productGrid');
      const productCount = document.getElementById('productCount');
      const categoryBar = document.getElementById('categoryBar');
      const searchInput = document.getElementById('searchInput');
      const searchBtn = document.getElementById('searchBtn');
      const cartBadge = document.getElementById('cartBadge');
      const cartItemCountText = document.getElementById('cartItemCountText');
      const cartList = document.getElementById('cartList');
      const cartTotal = document.getElementById('cartTotal');
      const clearCartBtn = document.getElementById('clearCartBtn');
      const checkoutBtn = document.getElementById('checkoutBtn');
      const cartTrigger = document.getElementById('cartTrigger');

      const fmt = (p) => `$${p.toFixed(2)}`;

      // -------------------- RENDER PRODUCTS --------------------
      function renderProducts() {
        const filtered = products.filter(p => {
          const catOk = currentCategory === 'all' || p.category === currentCategory;
          const searchOk = p.name.toLowerCase().includes(searchQuery.toLowerCase());
          return catOk && searchOk;
        });

        productCount.textContent = `${filtered.length} item${filtered.length !== 1 ? 's' : ''}`;

        if (filtered.length === 0) {
          productGrid.innerHTML = `
            <div style="grid-column:1/-1; text-align:center; padding:3rem 1rem; color:#c4a68a;">
              <i class="fas fa-search" style="font-size:2.5rem; margin-bottom:1rem; opacity:0.4;"></i>
              <p style="font-size:1.1rem; font-weight:600;">No products found</p>
              <p style="font-size:0.9rem;">Try a different search or category</p>
            </div>
          `;
          return;
        }

        let html = '';
        filtered.forEach(p => {
          html += `
            <div class="product-card">
              <div class="product-icon"><i class="fas ${p.icon}"></i></div>
              <div class="product-name">${p.name}</div>
              <div class="product-cat">${p.category}</div>
              <div class="product-price">${fmt(p.price)}</div>
              <button class="add-btn" data-id="${p.id}" data-name="${p.name}" data-price="${p.price}">
                <i class="fas fa-plus-circle"></i> Add to cart
              </button>
            </div>
          `;
        });
        productGrid.innerHTML = html;

        document.querySelectorAll('.add-btn').forEach(btn => {
          btn.addEventListener('click', (e) => {
            e.stopPropagation();
            addToCart(Number(btn.dataset.id), btn.dataset.name, parseFloat(btn.dataset.price));
          });
        });
      }

      // -------------------- CART LOGIC --------------------
      function addToCart(id, name, price) {
        const existing = cart.find(i => i.id === id);
        if (existing) existing.quantity += 1;
        else cart.push({ id, name, price, quantity: 1 });
        updateCartUI();
      }

      function removeFromCart(id) {
        cart = cart.filter(i => i.id !== id);
        updateCartUI();
      }

      function changeQty(id, delta) {
        const item = cart.find(i => i.id === id);
        if (!item) return;
        const newQty = item.quantity + delta;
        if (newQty <= 0) removeFromCart(id);
        else { item.quantity = newQty; updateCartUI(); }
      }

      function clearCart() {
        cart = [];
        updateCartUI();
      }

      // -------------------- RENDER CART --------------------
      function updateCartUI() {
        const totalItems = cart.reduce((s, i) => s + i.quantity, 0);
        cartBadge.textContent = totalItems;
        cartItemCountText.textContent = `${totalItems} item${totalItems !== 1 ? 's' : ''}`;

        if (cart.length === 0) {
          cartList.innerHTML = `
            <li class="empty-cart">
              <i class="fas fa-shopping-basket"></i>
              <span>Your cart is empty</span>
              <span style="font-size:0.8rem;">Add something you like!</span>
            </li>
          `;
          cartTotal.textContent = '$0.00';
          return;
        }

        let html = '';
        let total = 0;

        cart.forEach(item => {
          const subtotal = item.price * item.quantity;
          total += subtotal;
          html += `
            <li class="cart-item">
              <div class="cart-item-info">
                <span class="cart-item-name">${item.name}</span>
                <div class="cart-item-meta">${fmt(item.price)} each</div>
              </div>
              <div class="cart-item-actions">
                <button class="qty-btn" data-id="${item.id}" data-delta="-1">−</button>
                <span class="item-qty">${item.quantity}</span>
                <button class="qty-btn" data-id="${item.id}" data-delta="1">+</button>
                <button class="remove-btn" data-id="${item.id}" title="Remove">
                  <i class="fas fa-times-circle"></i>
                </button>
              </div>
              <div class="cart-item-price">${fmt(subtotal)}</div>
            </li>
          `;
        });

        cartList.innerHTML = html;
        cartTotal.textContent = fmt(total);

        document.querySelectorAll('.qty-btn').forEach(btn => {
          btn.addEventListener('click', (e) => {
            e.stopPropagation();
            changeQty(Number(btn.dataset.id), Number(btn.dataset.delta));
          });
        });

        document.querySelectorAll('.remove-btn').forEach(btn => {
          btn.addEventListener('click', (e) => {
            e.stopPropagation();
            removeFromCart(Number(btn.dataset.id));
          });
        });
      }

      // -------------------- EVENTS --------------------
      categoryBar.addEventListener('click', (e) => {
        const chip = e.target.closest('.cat-chip');
        if (!chip) return;
        document.querySelectorAll('.cat-chip').forEach(c => c.classList.remove('active'));
        chip.classList.add('active');
        currentCategory = chip.dataset.category;
        renderProducts();
      });

      function doSearch() {
        searchQuery = searchInput.value.trim();
        renderProducts();
      }

      searchBtn.addEventListener('click', doSearch);
      searchInput.addEventListener('keyup', (e) => {
        if (e.key === 'Enter') doSearch();
      });

      cartTrigger.addEventListener('click', () => {
        document.getElementById('cartPanel').scrollIntoView({ behavior: 'smooth', block: 'center' });
      });

      clearCartBtn.addEventListener('click', () => {
        if (cart.length) clearCart();
      });

      checkoutBtn.addEventListener('click', () => {
        if (!cart.length) {
          alert('🛒 Your cart is empty. Add some products first!');
          return;
        }
        const total = cart.reduce((s, i) => s + i.price * i.quantity, 0);
        const count = cart.reduce((s, i) => s + i.quantity, 0);
        alert(`✅ Order summary\n\nItems: ${count}\nTotal: ${fmt(total)}\n\nThanks for shopping with SunnyShop!`);
      });

      // -------------------- INIT --------------------
      renderProducts();
      updateCartUI();
    })();
  </script>
</body>
</html>
