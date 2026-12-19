<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>SunnyShop · friendly storefront</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
  <style>
    /* ========== DESIGN TOKENS ========== */
    :root {
      --cream: #fef9f0;
      --surface: #ffffff;
      --surface-soft: #fff6ed;
      --border: #ffe6d5;
      --border-strong: #ffdac8;
      --text: #2d3a4b;
      --text-muted: #7a6552;
      --text-faint: #b88a6a;
      --accent: #ff8a5c;
      --accent-dark: #e67a4a;
      --accent-soft: #ffe3d5;
      --gold: #ffc857;
      --gold-dark: #f5b73d;
      --danger: #dc2626;
      --radius-sm: 12px;
      --radius-md: 20px;
      --radius-lg: 28px;
      --radius-pill: 999px;
      --shadow-sm: 0 2px 8px rgba(230, 180, 140, 0.12);
      --shadow-md: 0 8px 20px rgba(230, 180, 140, 0.14);
      --shadow-lg: 0 20px 40px -16px rgba(255, 138, 92, 0.3);
      --focus-ring: 0 0 0 4px rgba(255, 138, 92, 0.25);
      --transition: 0.2s ease;
    }

    /* ========== RESET & BASE ========== */
    * { margin: 0; padding: 0; box-sizing: border-box; }

    html { scroll-behavior: smooth; }

    body {
      font-family: 'Inter', 'Segoe UI', Roboto, system-ui, sans-serif;
      background: var(--cream);
      color: var(--text);
      line-height: 1.55;
      display: flex;
      flex-direction: column;
      min-height: 100vh;
      -webkit-font-smoothing: antialiased;
    }

    /* Visible focus for keyboard users */
    :focus-visible {
      outline: none;
      box-shadow: var(--focus-ring);
      border-radius: var(--radius-sm);
    }

    /* Respect reduced motion */
    @media (prefers-reduced-motion: reduce) {
      *, *::before, *::after {
        animation-duration: 0.01ms !important;
        transition-duration: 0.01ms !important;
        scroll-behavior: auto !important;
      }
    }

    ::-webkit-scrollbar { width: 8px; height: 8px; }
    ::-webkit-scrollbar-track { background: #f5ede4; }
    ::-webkit-scrollbar-thumb { background: #e6c9a8; border-radius: 20px; }
    ::-webkit-scrollbar-thumb:hover { background: #d4b48c; }

    /* ========== HEADER ========== */
    .app-header {
      background: var(--surface);
      box-shadow: 0 4px 16px rgba(230, 180, 140, 0.1);
      padding: 0.85rem 1.5rem;
      display: flex;
      align-items: center;
      justify-content: space-between;
      flex-wrap: wrap;
      gap: 0.8rem;
      position: sticky;
      top: 0;
      z-index: 50;
      border-bottom: 2px solid var(--border);
    }

    .brand {
      display: flex;
      align-items: center;
      gap: 10px;
      font-size: 1.5rem;
      font-weight: 800;
      letter-spacing: -0.5px;
      color: var(--text);
      text-decoration: none;
    }

    .brand i {
      background: var(--accent);
      color: white;
      padding: 10px;
      border-radius: 16px;
      font-size: 1.15rem;
      box-shadow: 0 6px 12px rgba(255, 138, 92, 0.25);
      display: grid;
      place-items: center;
    }

    .brand span { color: var(--accent); }

    /* ========== SEARCH ========== */
    .search-box {
      display: flex;
      align-items: center;
      background: var(--surface-soft);
      border-radius: var(--radius-pill);
      padding: 0.25rem 0.25rem 0.25rem 1rem;
      flex: 1 1 280px;
      max-width: 480px;
      border: 2px solid transparent;
      transition: border-color var(--transition), background var(--transition), box-shadow var(--transition);
    }

    .search-box:focus-within {
      border-color: var(--accent);
      background: white;
      box-shadow: var(--focus-ring);
    }

    .search-box > i {
      color: var(--text-faint);
      font-size: 0.95rem;
      flex-shrink: 0;
    }

    .search-box input {
      border: none;
      background: transparent;
      padding: 0.65rem 0.7rem;
      font-size: 0.95rem;
      width: 100%;
      outline: none;
      color: var(--text);
      min-width: 0;
    }

    .search-box input::placeholder {
      color: var(--text-faint);
      font-weight: 400;
    }

    .search-go {
      background: var(--accent);
      border: none;
      border-radius: var(--radius-pill);
      padding: 0.6rem 1.2rem;
      color: white;
      font-weight: 700;
      font-size: 0.85rem;
      cursor: pointer;
      transition: background var(--transition), transform var(--transition);
      display: flex;
      align-items: center;
      gap: 6px;
      white-space: nowrap;
      flex-shrink: 0;
      box-shadow: 0 4px 10px rgba(255, 138, 92, 0.3);
    }

    .search-go:hover { background: var(--accent-dark); }
    .search-go:active { transform: scale(0.96); }

    /* ========== CART TRIGGER ========== */
    .cart-btn {
      display: flex;
      align-items: center;
      gap: 10px;
      background: var(--surface);
      border: 2px solid var(--border);
      padding: 0.55rem 1rem;
      border-radius: var(--radius-pill);
      font-weight: 700;
      font-size: 0.95rem;
      cursor: pointer;
      transition: background var(--transition), border-color var(--transition);
      color: var(--text);
      min-height: 44px;
    }

    .cart-btn i { font-size: 1.15rem; color: var(--accent); }
    .cart-btn:hover { background: var(--surface-soft); border-color: var(--border-strong); }

    .cart-badge {
      background: var(--accent);
      color: white;
      border-radius: var(--radius-pill);
      padding: 0.1rem 0.55rem;
      font-size: 0.75rem;
      font-weight: 800;
      line-height: 1.6;
      min-width: 24px;
      text-align: center;
      box-shadow: 0 2px 6px rgba(255, 138, 92, 0.4);
    }

    /* ========== CATEGORY CHIPS ========== */
    .category-bar {
      background: var(--surface);
      padding: 0.75rem 1.5rem;
      display: flex;
      gap: 0.6rem;
      border-bottom: 2px solid var(--border);
      overflow-x: auto;
      scrollbar-width: none;
      -webkit-overflow-scrolling: touch;
    }

    .category-bar::-webkit-scrollbar { display: none; }

    .cat-chip {
      background: var(--surface-soft);
      border: 1.5px solid var(--border);
      padding: 0.55rem 1.15rem;
      border-radius: var(--radius-pill);
      font-size: 0.9rem;
      font-weight: 600;
      color: var(--text-muted);
      cursor: pointer;
      transition: background var(--transition), border-color var(--transition), color var(--transition);
      display: flex;
      align-items: center;
      gap: 7px;
      white-space: nowrap;
      flex-shrink: 0;
      min-height: 40px;
    }

    .cat-chip i { font-size: 0.8rem; color: var(--accent); }
    .cat-chip:hover { background: var(--accent-soft); border-color: var(--border-strong); }

    .cat-chip.active {
      background: var(--accent);
      border-color: var(--accent);
      color: white;
      box-shadow: 0 6px 12px rgba(255, 138, 92, 0.3);
    }

    .cat-chip.active i { color: white; }

    /* ========== STORE LAYOUT ========== */
    .store-wrap {
      display: flex;
      flex-wrap: wrap;
      max-width: 1400px;
      margin: 0 auto;
      padding: 1.6rem 1.5rem 2.5rem;
      gap: 2rem;
      flex: 1;
      width: 100%;
    }

    .products-panel { flex: 3 1 600px; min-width: 0; }

    .panel-head {
      display: flex;
      align-items: center;
      justify-content: space-between;
      margin-bottom: 1.2rem;
      flex-wrap: wrap;
      gap: 0.6rem;
    }

    .panel-head h2 {
      font-size: 1.5rem;
      font-weight: 800;
      color: var(--text);
      display: flex;
      align-items: center;
      gap: 10px;
    }

    .panel-head h2 i { color: var(--accent); font-size: 1.35rem; }

    .product-count {
      font-size: 0.85rem;
      color: var(--text-muted);
      font-weight: 600;
      background: var(--surface-soft);
      padding: 0.35rem 0.9rem;
      border-radius: var(--radius-pill);
      border: 1px solid var(--border);
    }

    /* ========== PRODUCT GRID ========== */
    .product-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(210px, 1fr));
      gap: 1.2rem;
    }

    .product-card {
      background: var(--surface);
      border-radius: var(--radius-lg);
      padding: 1.4rem 1rem 1.2rem;
      box-shadow: var(--shadow-sm);
      transition: transform var(--transition), box-shadow var(--transition), border-color var(--transition);
      display: flex;
      flex-direction: column;
      align-items: center;
      text-align: center;
      border: 1.5px solid #fff1e6;
      position: relative;
      min-height: 100%;
    }

    .product-card:hover {
      transform: translateY(-4px);
      box-shadow: var(--shadow-lg);
      border-color: var(--border-strong);
    }

    .product-icon {
      background: var(--surface-soft);
      width: 84px;
      height: 84px;
      border-radius: 26px;
      display: grid;
      place-items: center;
      font-size: 2.4rem;
      color: var(--accent);
      margin-bottom: 0.9rem;
      transition: background var(--transition), transform var(--transition);
    }

    .product-card:hover .product-icon {
      background: var(--accent-soft);
      transform: scale(1.04);
    }

    .product-name {
      font-size: 1rem;
      font-weight: 700;
      color: var(--text);
      margin-bottom: 0.15rem;
      line-height: 1.35;
    }

    .product-cat {
      font-size: 0.68rem;
      text-transform: uppercase;
      letter-spacing: 0.6px;
      color: var(--text-faint);
      margin-bottom: 0.6rem;
      font-weight: 600;
    }

    .product-price {
      font-size: 1.3rem;
      font-weight: 800;
      color: var(--text);
      margin: 0.1rem 0 0.9rem;
    }

    .add-btn {
      background: var(--accent);
      color: white;
      border: none;
      border-radius: var(--radius-pill);
      padding: 0.8rem 1.2rem;
      width: 100%;
      font-weight: 700;
      font-size: 0.9rem;
      cursor: pointer;
      transition: background var(--transition), transform var(--transition), box-shadow var(--transition);
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      margin-top: auto;
      box-shadow: 0 6px 12px rgba(255, 138, 92, 0.3);
      min-height: 44px;
    }

    .add-btn:hover {
      background: var(--accent-dark);
      box-shadow: 0 10px 18px rgba(255, 138, 92, 0.4);
    }

    .add-btn:active { transform: scale(0.97); }

    /* ========== CART PANEL ========== */
    .cart-panel {
      flex: 1 1 320px;
      max-width: 380px;
      background: var(--surface);
      border-radius: var(--radius-lg);
      box-shadow: var(--shadow-md);
      padding: 1.5rem 1.35rem 1.4rem;
      height: fit-content;
      position: sticky;
      top: 86px;
      border: 2px solid #fff1e6;
    }

    .cart-panel h3 {
      display: flex;
      align-items: center;
      gap: 10px;
      font-size: 1.25rem;
      font-weight: 800;
      color: var(--text);
      margin-bottom: 0.2rem;
    }

    .cart-panel h3 i { color: var(--accent); font-size: 1.3rem; }

    .cart-info-row {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 0.9rem;
      color: var(--text-muted);
      font-size: 0.85rem;
      border-bottom: 2px dashed var(--border);
      padding-bottom: 0.75rem;
    }

    .clear-link {
      background: transparent;
      border: none;
      color: var(--text-faint);
      font-size: 0.8rem;
      cursor: pointer;
      transition: color var(--transition), background var(--transition);
      display: flex;
      align-items: center;
      gap: 5px;
      padding: 0.35rem 0.6rem;
      border-radius: var(--radius-pill);
      min-height: 36px;
    }

    .clear-link:hover { color: var(--danger); background: #fef2f2; }

    .cart-list {
      list-style: none;
      max-height: 320px;
      overflow-y: auto;
      padding-right: 4px;
      margin-bottom: 1rem;
    }

    .cart-item {
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 0.85rem 0;
      border-bottom: 1px solid #fff1e6;
      gap: 0.6rem;
    }

    .cart-item:last-child { border-bottom: none; }

    .cart-item-info { flex: 1; min-width: 0; }

    .cart-item-name {
      font-weight: 700;
      color: var(--text);
      font-size: 0.92rem;
      display: block;
      overflow: hidden;
      text-overflow: ellipsis;
      white-space: nowrap;
    }

    .cart-item-meta {
      font-size: 0.78rem;
      color: var(--text-faint);
      margin-top: 2px;
    }

    .cart-item-price {
      font-weight: 800;
      color: var(--text);
      font-size: 0.92rem;
      white-space: nowrap;
      min-width: 62px;
      text-align: right;
    }

    .cart-item-actions {
      display: flex;
      align-items: center;
      gap: 4px;
    }

    .qty-btn {
      background: var(--surface-soft);
      border: 1.5px solid var(--border);
      width: 32px;
      height: 32px;
      border-radius: 10px;
      display: grid;
      place-items: center;
      font-size: 0.85rem;
      color: var(--text-muted);
      cursor: pointer;
      transition: background var(--transition), border-color var(--transition);
      font-weight: 700;
    }

    .qty-btn:hover { background: var(--accent-soft); border-color: var(--border-strong); }

    .item-qty {
      font-size: 0.9rem;
      font-weight: 700;
      min-width: 24px;
      text-align: center;
      color: var(--text);
    }

    .remove-btn {
      background: transparent;
      border: none;
      color: var(--text-faint);
      cursor: pointer;
      font-size: 1.05rem;
      padding: 0.25rem;
      transition: color var(--transition);
      min-width: 32px;
      min-height: 32px;
      border-radius: 8px;
    }

    .remove-btn:hover { color: var(--danger); }

    .cart-total-row {
      display: flex;
      justify-content: space-between;
      align-items: center;
      border-top: 2px solid var(--border);
      padding-top: 0.9rem;
      margin-top: 0.2rem;
      font-weight: 800;
      font-size: 1.25rem;
      color: var(--text);
    }

    .cart-total-row span:first-child {
      font-weight: 600;
      font-size: 1rem;
      color: var(--text-muted);
    }

    .checkout-btn {
      background: var(--gold);
      border: none;
      border-radius: var(--radius-pill);
      padding: 1rem 1.5rem;
      width: 100%;
      font-weight: 800;
      font-size: 1rem;
      color: var(--text);
      cursor: pointer;
      transition: background var(--transition), transform var(--transition), box-shadow var(--transition);
      margin-top: 1rem;
      letter-spacing: 0.3px;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      box-shadow: 0 6px 14px rgba(255, 200, 87, 0.45);
      min-height: 52px;
    }

    .checkout-btn:hover {
      background: var(--gold-dark);
      box-shadow: 0 10px 22px rgba(255, 200, 87, 0.55);
    }

    .checkout-btn:active { transform: scale(0.97); }

    .empty-cart {
      text-align: center;
      padding: 2.2rem 0 1.5rem;
      color: var(--text-faint);
      font-size: 0.95rem;
      display: flex;
      flex-direction: column;
      align-items: center;
      gap: 4px;
    }

    .empty-cart i {
      font-size: 2.6rem;
      color: var(--border);
      margin-bottom: 0.2rem;
    }

    /* ========== FOOTER ========== */
    .footer {
      text-align: center;
      padding: 1.5rem 1rem;
      color: var(--text-faint);
      font-size: 0.85rem;
      border-top: 2px solid var(--border);
      background: var(--surface);
      margin-top: auto;
    }

    .footer i { color: var(--accent); margin-right: 5px; }

    /* ========== MOBILE STICKY CART BAR ========== */
    .mobile-cart-bar {
      display: none;
      position: fixed;
      bottom: 0;
      left: 0;
      right: 0;
      background: var(--surface);
      border-top: 2px solid var(--border);
      padding: 0.7rem 1rem;
      align-items: center;
      justify-content: space-between;
      gap: 1rem;
      z-index: 60;
      box-shadow: 0 -6px 20px rgba(230, 180, 140, 0.18);
    }

    .mobile-cart-info {
      display: flex;
      flex-direction: column;
      line-height: 1.3;
    }

    .mobile-cart-info strong { font-size: 0.95rem; }
    .mobile-cart-info span { font-size: 0.78rem; color: var(--text-muted); }

    .mobile-checkout-btn {
      background: var(--gold);
      border: none;
      border-radius: var(--radius-pill);
      padding: 0.75rem 1.3rem;
      font-weight: 800;
      font-size: 0.9rem;
      color: var(--text);
      cursor: pointer;
      box-shadow: 0 4px 10px rgba(255, 200, 87, 0.4);
      min-height: 44px;
      white-space: nowrap;
    }

    .mobile-checkout-btn:hover { background: var(--gold-dark); }

    /* ========== RESPONSIVE ========== */
    @media (max-width: 900px) {
      .store-wrap {
        flex-direction: column;
        padding: 1.4rem 1rem 2rem;
        gap: 1.4rem;
      }

      .cart-panel {
        max-width: 100%;
        position: static;
      }

      .app-header { padding: 0.75rem 1rem; }
      .search-box { max-width: 100%; }
    }

    @media (max-width: 680px) {
      .mobile-cart-bar { display: flex; }
      body { padding-bottom: 76px; }
      .cart-panel { display: none; }
    }

    @media (max-width: 550px) {
      .product-grid {
        grid-template-columns: repeat(auto-fill, minmax(150px, 1fr));
        gap: 0.9rem;
      }

      .product-icon {
        width: 66px;
        height: 66px;
        font-size: 1.9rem;
        border-radius: 20px;
      }

      .product-name { font-size: 0.9rem; }
      .product-price { font-size: 1.1rem; }
      .category-bar { padding: 0.65rem 1rem; }

      .app-header {
        flex-direction: column;
        align-items: stretch;
      }

      .brand { justify-content: center; }
      .cart-btn { justify-content: center; }
      .search-go span { display: none; }
      .search-go { padding: 0.6rem 0.9rem; }
    }
  </style>
</head>
<body>

  <!-- ========== HEADER ========== -->
  <header class="app-header">
    <div class="brand">
      <i class="fas fa-sun" aria-hidden="true"></i> Sunny<span>Shop</span>
    </div>

    <div class="search-box">
      <i class="fas fa-search" aria-hidden="true"></i>
      <input type="text" id="searchInput" placeholder="Search for products..." aria-label="Search products">
      <button class="search-go" id="searchBtn" aria-label="Search">
        <i class="fas fa-arrow-right" aria-hidden="true"></i> <span>Go</span>
      </button>
    </div>

    <button class="cart-btn" id="cartTrigger" aria-label="View cart">
      <i class="fas fa-shopping-bag" aria-hidden="true"></i>
      <span>Cart</span>
      <span class="cart-badge" id="cartBadge">0</span>
    </button>
  </header>

  <!-- ========== CATEGORY CHIPS ========== -->
  <nav class="category-bar" id="categoryBar" aria-label="Product categories">
    <button class="cat-chip active" data-category="all"><i class="fas fa-th-large" aria-hidden="true"></i> All</button>
    <button class="cat-chip" data-category="electronics"><i class="fas fa-plug" aria-hidden="true"></i> Electronics</button>
    <button class="cat-chip" data-category="clothing"><i class="fas fa-tshirt" aria-hidden="true"></i> Clothing</button>
    <button class="cat-chip" data-category="home"><i class="fas fa-home" aria-hidden="true"></i> Home</button>
    <button class="cat-chip" data-category="accessories"><i class="fas fa-tag" aria-hidden="true"></i> Accessories</button>
  </nav>

  <!-- ========== STORE LAYOUT ========== -->
  <div class="store-wrap">
    <!-- PRODUCTS -->
    <section class="products-panel" aria-label="Products">
      <div class="panel-head">
        <h2><i class="fas fa-gem" aria-hidden="true"></i> Products</h2>
        <span class="product-count" id="productCount">0 items</span>
      </div>
      <div class="product-grid" id="productGrid"></div>
    </section>

    <!-- CART SIDEBAR -->
    <aside class="cart-panel" id="cartPanel" aria-label="Shopping cart">
      <h3><i class="fas fa-basket-shopping" aria-hidden="true"></i> My Cart</h3>
      <div class="cart-info-row">
        <span id="cartItemCountText">0 items</span>
        <button class="clear-link" id="clearCartBtn">
          <i class="fas fa-trash-alt" aria-hidden="true"></i> Clear
        </button>
      </div>

      <ul class="cart-list" id="cartList"></ul>

      <div class="cart-total-row">
        <span>Total</span>
        <span id="cartTotal">$0.00</span>
      </div>

      <button class="checkout-btn" id="checkoutBtn">
        <i class="fas fa-credit-card" aria-hidden="true"></i> Checkout
      </button>
    </aside>
  </div>

  <!-- ========== MOBILE STICKY CART BAR ========== -->
  <div class="mobile-cart-bar" id="mobileCartBar" aria-live="polite">
    <div class="mobile-cart-info">
      <strong id="mobileTotal">$0.00</strong>
      <span id="mobileCount">0 items</span>
    </div>
    <button class="mobile-checkout-btn" id="mobileCheckoutBtn">
      <i class="fas fa-credit-card" aria-hidden="true"></i> Checkout
    </button>
  </div>

  <!-- ========== FOOTER ========== -->
  <footer class="footer">
    <i class="fas fa-heart" aria-hidden="true"></i> SunnyShop · friendly demo · data stays in your browser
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
      const mobileCartBar = document.getElementById('mobileCartBar');
      const mobileTotal = document.getElementById('mobileTotal');
      const mobileCount = document.getElementById('mobileCount');
      const mobileCheckoutBtn = document.getElementById('mobileCheckoutBtn');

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
            <div style="grid-column:1/-1; text-align:center; padding:3rem 1rem; color:var(--text-faint);">
              <i class="fas fa-search" style="font-size:2.4rem; margin-bottom:0.9rem; opacity:0.4;" aria-hidden="true"></i>
              <p style="font-size:1.05rem; font-weight:600;">No products found</p>
              <p style="font-size:0.9rem;">Try a different search or category</p>
            </div>
          `;
          return;
        }

        let html = '';
        filtered.forEach(p => {
          html += `
            <div class="product-card">
              <div class="product-icon"><i class="fas ${p.icon}" aria-hidden="true"></i></div>
              <div class="product-name">${p.name}</div>
              <div class="product-cat">${p.category}</div>
              <div class="product-price">${fmt(p.price)}</div>
              <button class="add-btn" data-id="${p.id}" data-name="${p.name}" data-price="${p.price}" aria-label="Add ${p.name} to cart">
                <i class="fas fa-plus-circle" aria-hidden="true"></i> Add to cart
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
        const totalPrice = cart.reduce((s, i) => s + i.price * i.quantity, 0);

        cartBadge.textContent = totalItems;
        cartItemCountText.textContent = `${totalItems} item${totalItems !== 1 ? 's' : ''}`;

        // Mobile bar
        mobileTotal.textContent = fmt(totalPrice);
        mobileCount.textContent = `${totalItems} item${totalItems !== 1 ? 's' : ''}`;

        if (cart.length === 0) {
          cartList.innerHTML = `
            <li class="empty-cart">
              <i class="fas fa-shopping-basket" aria-hidden="true"></i>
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
                <button class="qty-btn" data-id="${item.id}" data-delta="-1" aria-label="Decrease quantity of ${item.name}">−</button>
                <span class="item-qty"
