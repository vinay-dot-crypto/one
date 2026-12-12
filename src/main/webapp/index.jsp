<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>NexusShop — friendly essentials</title>
  <!-- Fonts & Icons -->
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,400;14..32,500;14..32,600;14..32,700&family=Playfair+Display:wght@600;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    :root {
      --bg: #fefcf9;
      --surface: #ffffff;
      --surface-alt: #f7f5f2;
      --ink: #1c1b1f;
      --ink-soft: #4a4a55;
      --accent: #c44536;
      --accent-soft: #f9e3df;
      --accent-hover: #a33327;
      --border-light: #e9e5e0;
      --radius-card: 20px;
      --radius-button: 40px;
      --shadow-sm: 0 4px 12px rgba(0, 0, 0, 0.02), 0 1px 2px rgba(0, 0, 0, 0.03);
      --shadow-hover: 0 12px 24px -8px rgba(0, 0, 0, 0.08), 0 4px 8px rgba(0, 0, 0, 0.02);
      --font-sans: 'Inter', system-ui, -apple-system, sans-serif;
      --font-serif: 'Playfair Display', Georgia, serif;
      --transition: all 0.2s ease;
    }

    body {
      background-color: var(--bg);
      color: var(--ink);
      font-family: var(--font-sans);
      line-height: 1.5;
      -webkit-font-smoothing: antialiased;
      padding: 1.5rem 1.25rem;
    }

    /* container */
    .app {
      max-width: 1360px;
      margin: 0 auto;
      display: flex;
      flex-direction: column;
      gap: 2rem;
    }

    /* ===== HEADER ===== */
    .header {
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      justify-content: space-between;
      gap: 1.5rem;
      background: var(--surface);
      padding: 0.85rem 1.75rem;
      border-radius: 60px;
      box-shadow: var(--shadow-sm);
      border: 1px solid var(--border-light);
    }

    .logo {
      font-family: var(--font-serif);
      font-size: 1.8rem;
      font-weight: 700;
      letter-spacing: -0.02em;
      color: var(--ink);
      line-height: 1.2;
      display: flex;
      align-items: center;
      gap: 0.3rem;
    }

    .logo i {
      color: var(--accent);
      font-size: 1.9rem;
      margin-right: 0.2rem;
    }

    .nav-links {
      display: flex;
      gap: 2rem;
      font-weight: 500;
      color: var(--ink-soft);
    }

    .nav-links a {
      text-decoration: none;
      color: inherit;
      font-size: 0.95rem;
      padding: 0.4rem 0;
      border-bottom: 2px solid transparent;
      transition: var(--transition);
    }

    .nav-links a:hover,
    .nav-links a.active {
      color: var(--ink);
      border-bottom-color: var(--accent);
    }

    .header-actions {
      display: flex;
      align-items: center;
      gap: 1.1rem;
    }

    .icon-btn {
      background: transparent;
      border: none;
      font-size: 1.3rem;
      color: var(--ink-soft);
      cursor: pointer;
      padding: 0.5rem;
      border-radius: 50%;
      transition: var(--transition);
      display: inline-flex;
      align-items: center;
      justify-content: center;
    }

    .icon-btn:hover {
      background: var(--surface-alt);
      color: var(--ink);
    }

    .cart-wrapper {
      position: relative;
    }

    .cart-badge {
      position: absolute;
      top: -2px;
      right: -5px;
      background: var(--accent);
      color: white;
      font-size: 0.68rem;
      font-weight: 700;
      width: 18px;
      height: 18px;
      border-radius: 30px;
      display: flex;
      align-items: center;
      justify-content: center;
      line-height: 1;
    }

    /* ===== HERO — friendly, spacious ===== */
    .hero {
      background: linear-gradient(135deg, #fff6f2 0%, #fffbf8 100%);
      border-radius: 40px;
      padding: 2.5rem 3rem;
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      justify-content: space-between;
      gap: 2rem;
      border: 1px solid #f0e6df;
    }

    .hero-content {
      max-width: 550px;
    }

    .hero-tag {
      display: inline-block;
      background: var(--accent-soft);
      color: var(--accent);
      font-weight: 600;
      font-size: 0.85rem;
      letter-spacing: 0.3px;
      padding: 0.3rem 1rem;
      border-radius: 30px;
      margin-bottom: 1.2rem;
    }

    .hero h1 {
      font-family: var(--font-serif);
      font-size: 3rem;
      font-weight: 700;
      line-height: 1.2;
      letter-spacing: -0.02em;
      margin-bottom: 1rem;
      color: var(--ink);
    }

    .hero h1 span {
      color: var(--accent);
      display: inline-block;
    }

    .hero p {
      font-size: 1.1rem;
      color: var(--ink-soft);
      margin-bottom: 2rem;
      max-width: 420px;
    }

    .btn-primary {
      background: var(--ink);
      color: white;
      border: none;
      border-radius: var(--radius-button);
      padding: 0.9rem 2.4rem;
      font-weight: 600;
      font-size: 1rem;
      font-family: var(--font-sans);
      cursor: pointer;
      transition: var(--transition);
      display: inline-flex;
      align-items: center;
      gap: 0.6rem;
      box-shadow: 0 6px 12px -6px rgba(0, 0, 0, 0.2);
    }

    .btn-primary i {
      font-size: 1rem;
      transition: var(--transition);
    }

    .btn-primary:hover {
      background: var(--accent);
      transform: translateY(-2px);
      box-shadow: 0 12px 18px -8px rgba(196, 69, 54, 0.3);
    }

    .btn-primary:hover i {
      transform: translateX(3px);
    }

    .hero-visual {
      background: #ffffff;
      border-radius: 28px;
      padding: 1.2rem;
      box-shadow: var(--shadow-sm);
      border: 1px solid #f0e6df;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 1.2rem;
    }

    .hero-visual i {
      font-size: 3.2rem;
      color: var(--accent);
      opacity: 0.85;
    }

    .hero-visual .stat {
      text-align: left;
    }

    .stat-number {
      font-weight: 800;
      font-size: 1.7rem;
      color: var(--ink);
      line-height: 1.2;
    }

    .stat-label {
      font-size: 0.85rem;
      color: var(--ink-soft);
      font-weight: 500;
    }

    /* ===== FILTER BAR / CONTROLS ===== */
    .browse-header {
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      justify-content: space-between;
      gap: 1.5rem;
      margin-bottom: 0.5rem;
    }

    .browse-header h2 {
      font-size: 1.8rem;
      font-weight: 700;
      letter-spacing: -0.01em;
      color: var(--ink);
      font-family: var(--font-serif);
    }

    .search-sort {
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      gap: 1rem;
    }

    .search-box {
      display: flex;
      align-items: center;
      background: var(--surface);
      border: 1px solid var(--border-light);
      border-radius: 40px;
      padding: 0.2rem 0.2rem 0.2rem 1.2rem;
      box-shadow: var(--shadow-sm);
    }

    .search-box i {
      color: var(--ink-soft);
      opacity: 0.7;
      font-size: 0.9rem;
    }

    .search-box input {
      border: none;
      background: transparent;
      padding: 0.7rem 0.8rem;
      font-size: 0.95rem;
      font-family: var(--font-sans);
      outline: none;
      width: 200px;
      color: var(--ink);
    }

    .search-box input::placeholder {
      color: #9f9aa6;
    }

    .search-box button {
      background: var(--accent);
      border: none;
      border-radius: 40px;
      color: white;
      padding: 0.6rem 1.2rem;
      font-weight: 600;
      font-size: 0.9rem;
      cursor: pointer;
      transition: var(--transition);
      font-family: var(--font-sans);
    }

    .search-box button:hover {
      background: var(--accent-hover);
    }

    .sort-select {
      background: var(--surface);
      border: 1px solid var(--border-light);
      border-radius: 40px;
      padding: 0.7rem 1.5rem 0.7rem 1.2rem;
      font-family: var(--font-sans);
      font-size: 0.9rem;
      font-weight: 500;
      color: var(--ink);
      cursor: pointer;
      outline: none;
      box-shadow: var(--shadow-sm);
      appearance: none;
      background-image: url('data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="%234a4a55" stroke-width="2"><polyline points="6 9 12 15 18 9"/></svg>');
      background-repeat: no-repeat;
      background-position: right 1rem center;
      background-size: 14px;
    }

    .sort-select:hover {
      border-color: #cac4be;
    }

    /* ===== PRODUCT GRID ===== */
    .product-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
      gap: 1.8rem;
      margin: 1rem 0 2rem;
    }

    /* product card – friendly & clean */
    .product-card {
      background: var(--surface);
      border-radius: var(--radius-card);
      padding: 1.25rem 1.25rem 1.5rem;
      box-shadow: var(--shadow-sm);
      border: 1px solid var(--border-light);
      transition: var(--transition);
      display: flex;
      flex-direction: column;
      cursor: pointer;
    }

    .product-card:hover {
      transform: translateY(-4px);
      box-shadow: var(--shadow-hover);
      border-color: #d9d2cc;
    }

    .product-thumb {
      background: var(--surface-alt);
      border-radius: 16px;
      height: 180px;
      display: flex;
      align-items: center;
      justify-content: center;
      margin-bottom: 1.2rem;
      transition: var(--transition);
      color: var(--accent);
      font-size: 3.4rem;
      opacity: 0.8;
    }

    .product-card:hover .product-thumb {
      opacity: 1;
      background: #f2ede9;
    }

    .product-tag {
      font-size: 0.7rem;
      font-weight: 700;
      letter-spacing: 0.5px;
      text-transform: uppercase;
      color: var(--accent);
      background: var(--accent-soft);
      padding: 0.2rem 0.7rem;
      border-radius: 30px;
      align-self: flex-start;
      margin-bottom: 0.6rem;
    }

    .product-title {
      font-weight: 600;
      font-size: 1.1rem;
      color: var(--ink);
      margin-bottom: 0.3rem;
      line-height: 1.3;
    }

    .product-desc {
      font-size: 0.85rem;
      color: var(--ink-soft);
      margin-bottom: 1rem;
      line-height: 1.4;
      flex: 1;
      display: -webkit-box;
      -webkit-line-clamp: 2;
      -webkit-box-orient: vertical;
      overflow: hidden;
    }

    .product-meta {
      display: flex;
      align-items: center;
      justify-content: space-between;
      margin-top: auto;
    }

    .price {
      font-weight: 700;
      font-size: 1.3rem;
      color: var(--ink);
    }

    .add-btn {
      background: transparent;
      border: 1.5px solid var(--border-light);
      border-radius: 50%;
      width: 40px;
      height: 40px;
      display: flex;
      align-items: center;
      justify-content: center;
      cursor: pointer;
      color: var(--ink);
      font-size: 1rem;
      transition: var(--transition);
    }

    .add-btn:hover {
      background: var(--accent);
      border-color: var(--accent);
      color: white;
      transform: scale(1.05);
    }

    /* ===== BOTTOM INFO / FOOTER-ish ===== */
    .trust-bar {
      display: flex;
      flex-wrap: wrap;
      justify-content: space-between;
      gap: 1.5rem;
      background: var(--surface);
      border-radius: 30px;
      padding: 1.8rem 2.5rem;
      border: 1px solid var(--border-light);
      margin-top: 1.5rem;
    }

    .trust-item {
      display: flex;
      align-items: center;
      gap: 0.9rem;
    }

    .trust-item i {
      font-size: 1.6rem;
      color: var(--accent);
      background: var(--accent-soft);
      width: 48px;
      height: 48px;
      display: flex;
      align-items: center;
      justify-content: center;
      border-radius: 60px;
    }

    .trust-text h4 {
      font-weight: 600;
      font-size: 1rem;
      margin-bottom: 0.1rem;
    }

    .trust-text p {
      font-size: 0.85rem;
      color: var(--ink-soft);
    }

    /* ===== RESPONSIVE ===== */
    @media (max-width: 800px) {
      body { padding: 1rem; }
      .header { border-radius: 40px; padding: 0.8rem 1.2rem; }
      .logo { font-size: 1.5rem; }
      .nav-links { display: none; }
      .hero { padding: 2rem 1.5rem; }
      .hero h1 { font-size: 2.4rem; }
      .hero-visual { width: 100%; justify-content: space-around; }
      .browse-header { flex-direction: column; align-items: flex-start; }
      .search-box input { width: 140px; }
      .product-grid { grid-template-columns: repeat(auto-fill, minmax(180px, 1fr)); }
    }

    @media (max-width: 480px) {
      .header { flex-wrap: wrap; justify-content: center; }
      .header-actions { margin-left: auto; }
      .hero { padding: 1.5rem; }
      .hero h1 { font-size: 2rem; }
      .btn-primary { padding: 0.8rem 1.6rem; }
      .search-sort { width: 100%; flex-direction: column; align-items: stretch; }
      .search-box { width: 100%; }
      .search-box input { width: 100%; }
      .trust-bar { flex-direction: column; }
    }
  </style>
</head>
<body>
  <div class="app">
    <!-- HEADER — simple, warm, visible navigation -->
    <header class="header">
      <div class="logo">
        <i class="fas fa-leaf"></i> NexusShop
      </div>
      <nav class="nav-links">
        <a href="#" class="active">Shop</a>
        <a href="#">Collections</a>
        <a href="#">Journal</a>
        <a href="#">About</a>
      </nav>
      <div class="header-actions">
        <button class="icon-btn" aria-label="Search"><i class="fas fa-search"></i></button>
        <button class="icon-btn" aria-label="Account"><i class="far fa-user"></i></button>
        <div class="cart-wrapper">
          <button class="icon-btn" aria-label="Cart"><i class="fas fa-shopping-bag"></i></button>
          <span class="cart-badge">3</span>
        </div>
      </div>
    </header>

    <!-- HERO — welcoming, benefits-focused -->
    <section class="hero">
      <div class="hero-content">
        <span class="hero-tag"><i class="fas fa-sparkles" style="margin-right: 6px;"></i> New season, same comfort</span>
        <h1>Everyday essentials, <span>made friendly.</span></h1>
        <p>Thoughtfully designed products that fit your life — no fuss, just good things.</p>
        <button class="btn-primary">Browse collection <i class="fas fa-arrow-right"></i></button>
      </div>
      <div class="hero-visual">
        <i class="fas fa-box-open"></i>
        <div class="stat">
          <div class="stat-number">2.4k+</div>
          <div class="stat-label">happy customers</div>
        </div>
        <div style="width:1px; height:40px; background:var(--border-light);"></div>
        <i class="fas fa-star" style="font-size:2.2rem;"></i>
        <div class="stat">
          <div class="stat-number">4.9</div>
          <div class="stat-label">average rating</div>
        </div>
      </div>
    </section>

    <!-- BROWSE / FILTER HEADER — clarity & easy scanning -->
    <div class="browse-header">
      <h2>Popular right now</h2>
      <div class="search-sort">
        <div class="search-box">
          <i class="fas fa-search"></i>
          <input type="text" placeholder="Search products...">
          <button>Find</button>
        </div>
        <select class="sort-select">
          <option>Sort by: Featured</option>
          <option>Price: Low to High</option>
          <option>Price: High to Low</option>
          <option>Newest</option>
          <option>Top Rated</option>
        </select>
      </div>
    </div>

    <!-- PRODUCT GRID — friendly cards, easy to scan -->
    <div class="product-grid">
      <!-- card 1 -->
      <div class="product-card">
        <div class="product-thumb"><i class="fas fa-mug-hot"></i></div>
        <span class="product-tag">Bestseller</span>
        <div class="product-title">Stoneware Mug Set</div>
        <div class="product-desc">Hand-glazed, microwave safe — set of 2.</div>
        <div class="product-meta">
          <span class="price">$28</span>
          <button class="add-btn" aria-label="Add to cart"><i class="fas fa-plus"></i></button>
        </div>
      </div>
      <!-- card 2 -->
      <div class="product-card">
        <div class="product-thumb"><i class="fas fa-chair"></i></div>
        <span class="product-tag">New</span>
        <div class="product-title">Linen Lounge Chair</div>
        <div class="product-desc">Soft linen upholstery with solid oak legs.</div>
        <div class="product-meta">
          <span class="price">$249</span>
          <button class="add-btn" aria-label="Add to cart"><i class="fas fa-plus"></i></button>
        </div>
      </div>
      <!-- card 3 -->
      <div class="product-card">
        <div class="product-thumb"><i class="fas fa-headphones"></i></div>
        <span class="product-tag">Limited</span>
        <div class="product-title">Studio Wireless</div>
        <div class="product-desc">Immersive sound, 30h battery, ultra-comfy.</div>
        <div class="product-meta">
          <span class="price">$89</span>
          <button class="add-btn" aria-label="Add to cart"><i class="fas fa-plus"></i></button>
        </div>
      </div>
      <!-- card 4 -->
      <div class="product-card">
        <div class="product-thumb"><i class="fas fa-book-open"></i></div>
        <span class="product-tag">Eco</span>
        <div class="product-title">Recycled Notebook</div>
        <div class="product-desc">A5 dotted pages, vegan leather cover.</div>
        <div class="product-meta">
          <span class="price">$16</span>
          <button class="add-btn" aria-label="Add to cart"><i class="fas fa-plus"></i></button>
        </div>
      </div>
      <!-- card 5 -->
      <div class="product-card">
        <div class="product-thumb"><i class="fas fa-wine-bottle"></i></div>
        <span class="product-tag">Handmade</span>
        <div class="product-title">Ceramic Carafe</div>
        <div class="product-desc">Matte glaze, 1L — perfect for water or wine.</div>
        <div class="product-meta">
          <span class="price">$42</span>
          <button class="add-btn" aria-label="Add to cart"><i class="fas fa-plus"></i></button>
        </div>
      </div>
      <!-- card 6 -->
      <div class="product-card">
        <div class="product-thumb"><i class="fas fa-couch"></i></div>
        <span class="product-tag">Bestseller</span>
        <div class="product-title">Wool Throw Blanket</div>
        <div class="product-desc">Soft merino blend, 130x170 cm.</div>
        <div class="product-meta">
          <span class="price">$79</span>
          <button class="add-btn" aria-label="Add to cart"><i class="fas fa-plus"></i></button>
        </div>
      </div>
    </div>

    <!-- TRUST BAR — reassuring, easy to understand -->
    <div class="trust-bar">
      <div class="trust-item">
        <i class="fas fa-truck-fast"></i>
        <div class="trust-text">
          <h4>Free shipping</h4>
          <p>On orders over $50</p>
        </div>
      </div>
      <div class="trust-item">
        <i class="fas fa-rotate-left"></i>
        <div class="trust-text">
          <h4>30‑day returns</h4>
          <p>No questions asked</p>
        </div>
      </div>
      <div class="trust-item">
        <i class="fas fa-headset"></i>
        <div class="trust-text">
          <h4>Friendly support</h4>
          <p>Real humans, 7 days a week</p>
        </div>
      </div>
    </div>
  </div>
</body>
</html>
