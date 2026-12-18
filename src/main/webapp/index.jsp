<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Sample e‑com · storefront</title>
  <!-- Font Awesome for icons (optional, but adds visual polish) -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Inter', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
    }

    body {
      background: #f4f6f9;
      display: flex;
      flex-direction: column;
      min-height: 100vh;
    }

    /* ---- header / nav ---- */
    .top-bar {
      background: #0b2b4a;
      color: white;
      padding: 0.8rem 2rem;
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      justify-content: space-between;
      gap: 1rem;
    }

    .logo {
      font-size: 1.7rem;
      font-weight: 700;
      letter-spacing: -0.5px;
      display: flex;
      align-items: center;
      gap: 8px;
    }

    .logo i {
      color: #ffc857;
    }

    .search-area {
      display: flex;
      background: white;
      border-radius: 40px;
      padding: 0.2rem 0.2rem 0.2rem 1rem;
      align-items: center;
      flex: 1 1 300px;
      max-width: 500px;
    }

    .search-area input {
      border: none;
      background: transparent;
      padding: 0.6rem 0.4rem;
      font-size: 0.95rem;
      width: 100%;
      outline: none;
    }

    .search-area button {
      background: #ffc857;
      border: none;
      border-radius: 40px;
      padding: 0.6rem 1.2rem;
      font-weight: 600;
      cursor: pointer;
      transition: 0.2s;
      color: #0b2b4a;
    }

    .search-area button:hover {
      background: #f5b73d;
    }

    .cart-icon {
      display: flex;
      align-items: center;
      gap: 8px;
      font-size: 1.2rem;
      background: #1e3e5c;
      padding: 0.6rem 1.2rem;
      border-radius: 40px;
      cursor: pointer;
      transition: 0.2s;
    }

    .cart-icon:hover {
      background: #2b4e6e;
    }

    .cart-count {
      background: #ffc857;
      color: #0b2b4a;
      border-radius: 50%;
      width: 22px;
      height: 22px;
      font-size: 0.8rem;
      font-weight: 700;
      display: inline-flex;
      align-items: center;
      justify-content: center;
    }

    /* ---- category filter ---- */
    .categories {
      background: white;
      padding: 1rem 2rem;
      display: flex;
      flex-wrap: wrap;
      gap: 0.8rem;
      border-bottom: 1px solid #e2e8f0;
      align-items: center;
      box-shadow: 0 2px 5px rgba(0, 0, 0, 0.02);
    }

    .category-btn {
      background: #f1f5f9;
      border: none;
      padding: 0.5rem 1.3rem;
      border-radius: 30px;
      font-size: 0.9rem;
      font-weight: 500;
      color: #1e293b;
      cursor: pointer;
      transition: 0.15s;
    }

    .category-btn.active {
      background: #0b2b4a;
      color: white;
      font-weight: 600;
    }

    .category-btn:hover {
      background: #d9e2ef;
    }

    .category-btn.active:hover {
      background: #133a5e;
    }

    /* ---- main product grid ---- */
    .main-container {
      max-width: 1300px;
      margin: 1.5rem auto;
      padding: 0 1.5rem;
      flex: 1;
    }

    .product-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
      gap: 1.8rem;
    }

    .product-card {
      background: white;
      border-radius: 20px;
      padding: 1.2rem 1rem 1.4rem;
      box-shadow: 0 8px 18px rgba(0, 0, 0, 0.03), 0 2px 6px rgba(0, 0, 0, 0.05);
      transition: transform 0.2s, box-shadow 0.2s;
      display: flex;
      flex-direction: column;
      align-items: center;
      text-align: center;
      position: relative;
      border: 1px solid #edf2f7;
    }

    .product-card:hover {
      transform: translateY(-5px);
      box-shadow: 0 18px 30px rgba(0, 0, 0, 0.08);
    }

    .product-img {
      width: 100%;
      height: 150px;
      background: #eef2f6;
      border-radius: 16px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 3rem;
      color: #506e8c;
      margin-bottom: 1rem;
      transition: 0.2s;
    }

    .product-title {
      font-size: 1.1rem;
      font-weight: 700;
      color: #0f172a;
      margin-bottom: 0.3rem;
      line-height: 1.3;
    }

    .product-category {
      font-size: 0.8rem;
      color: #64748b;
      text-transform: uppercase;
      letter-spacing: 0.5px;
      margin-bottom: 0.8rem;
    }

    .product-price {
      font-size: 1.3rem;
      font-weight: 800;
      color: #0b2b4a;
      margin: 0.5rem 0 0.9rem;
    }

    .add-to-cart {
      background: #0b2b4a;
      color: white;
      border: none;
      border-radius: 40px;
      padding: 0.7rem 1.2rem;
      width: 100%;
      font-weight: 600;
      font-size: 0.9rem;
      cursor: pointer;
      transition: 0.2s;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      margin-top: auto;
    }

    .add-to-cart:hover {
      background: #133a5e;
    }

    .add-to-cart i {
      font-size: 0.9rem;
    }

    /* ---- cart panel (simple) ---- */
    .cart-panel {
      background: white;
      border-radius: 20px;
      margin: 2rem 0 1rem;
      padding: 1.5rem 2rem;
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.04);
      border: 1px solid #e9eef3;
    }

    .cart-header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      margin-bottom: 1rem;
      flex-wrap: wrap;
      gap: 0.5rem;
    }

    .cart-header h2 {
      font-size: 1.4rem;
      color: #0b2b4a;
      display: flex;
      align-items: center;
      gap: 8px;
    }

    .clear-cart-btn {
      background: transparent;
      border: 1px solid #cbd5e1;
      padding: 0.4rem 1rem;
      border-radius: 30px;
      color: #475569;
      font-weight: 500;
      cursor: pointer;
      transition: 0.2s;
      font-size: 0.85rem;
    }

    .clear-cart-btn:hover {
      background: #f1f5f9;
      border-color: #94a3b8;
    }

    .cart-items {
      list-style: none;
      margin-bottom: 1rem;
    }

    .cart-item {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 0.8rem 0;
      border-bottom: 1px solid #eef2f6;
      font-size: 0.95rem;
    }

    .cart-item:last-child {
      border-bottom: none;
    }

    .cart-item-name {
      font-weight: 600;
      color: #1e293b;
    }

    .cart-item-details {
      display: flex;
      gap: 1.5rem;
      align-items: center;
    }

    .cart-item-price {
      font-weight: 700;
      color: #0b2b4a;
      min-width: 70px;
      text-align: right;
    }

    .cart-item-qty {
      color: #475569;
      font-size: 0.9rem;
    }

    .remove-item {
      background: transparent;
      border: none;
      color: #94a3b8;
      cursor: pointer;
      font-size: 1.1rem;
      transition: 0.2s;
      padding: 0 0.3rem;
    }

    .remove-item:hover {
      color: #b91c1c;
    }

    .cart-total {
      display: flex;
      justify-content: flex-end;
      font-size: 1.2rem;
      font-weight: 700;
      border-top: 2px solid #e2e8f0;
      padding-top: 1rem;
      gap: 1.5rem;
      color: #0b2b4a;
    }

    .empty-cart-message {
      color: #64748b;
      text-align: center;
      padding: 1rem 0;
      font-style: italic;
    }

    .checkout-btn {
      background: #ffc857;
      border: none;
      border-radius: 40px;
      padding: 0.9rem 2rem;
      font-weight: 700;
      font-size: 1rem;
      color: #0b2b4a;
      cursor: pointer;
      transition: 0.2s;
      margin-top: 1rem;
      width: 100%;
      letter-spacing: 0.3px;
    }

    .checkout-btn:hover {
      background: #f5b73d;
    }

    /* ---- footer ---- */
    footer {
      text-align: center;
      padding: 1.5rem;
      color: #64748b;
      font-size: 0.9rem;
      border-top: 1px solid #e2e8f0;
      background: white;
      margin-top: 1.5rem;
    }

    /* ---- responsive touches ---- */
    @media (max-width: 600px) {
      .top-bar {
        flex-direction: column;
        align-items: stretch;
      }

      .cart-icon {
        justify-content: center;
      }

      .categories {
        padding: 0.8rem 1rem;
      }

      .product-grid {
        grid-template-columns: repeat(auto-fill, minmax(160px, 1fr));
        gap: 1rem;
      }

      .cart-item {
        flex-wrap: wrap;
        gap: 0.5rem;
      }

      .cart-item-details {
        width: 100%;
        justify-content: space-between;
      }
    }
  </style>
</head>
<body>
  <!-- ========== HEADER ========== -->
  <header class="top-bar">
    <div class="logo">
      <i class="fas fa-store"></i> Shop<span style="color:#ffc857;">Lite</span>
    </div>

    <div class="search-area">
      <input type="text" id="searchInput" placeholder="Search products...">
      <button id="searchBtn"><i class="fas fa-search"></i></button>
    </div>

    <div class="cart-icon" id="cartIcon">
      <i class="fas fa-shopping-cart"></i>
      <span class="cart-count" id="cartCountDisplay">0</span>
    </div>
  </header>

  <!-- ========== CATEGORY FILTER ========== -->
  <div class="categories" id="categoryContainer">
    <button class="category-btn active" data-category="all">All</button>
    <button class="category-btn" data-category="electronics">Electronics</button>
    <button class="category-btn" data-category="clothing">Clothing</button>
    <button class="category-btn" data-category="home">Home</button>
    <button class="category-btn" data-category="accessories">Accessories</button>
  </div>

  <!-- ========== MAIN PRODUCT GRID ========== -->
  <main class="main-container">
    <div class="product-grid" id="productGrid"></div>

    <!-- ========== CART PANEL ========== -->
    <section class="cart-panel" id="cartPanel">
      <div class="cart-header">
        <h2><i class="fas fa-bag-shopping"></i> Your cart</h2>
        <button class="clear-cart-btn" id="clearCartBtn"><i class="fas fa-trash-alt"></i> Clear all</button>
      </div>
      <ul class="cart-items" id="cartItemsList"></ul>
      <div class="cart-total" id="cartTotalDisplay">
        <span>Total:</span>
        <span id="totalAmount">$0.00</span>
      </div>
      <button class="checkout-btn" id="checkoutBtn"><i class="fas fa-credit-card"></i> Proceed to checkout</button>
    </section>
  </main>

  <!-- ========== FOOTER ========== -->
  <footer>
    <i class="fas fa-lock"></i> Sample e‑com · secure demo · all data stays in your browser
  </footer>

  <script>
    (function() {
      // ---------- SAMPLE PRODUCT DATA (static) ----------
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

      // ---------- STATE ----------
      let currentCategory = 'all';
      let searchQuery = '';
      let cart = [];            // each item: { id, name, price, quantity }

      // ---------- DOM references ----------
      const productGrid = document.getElementById('productGrid');
      const categoryContainer = document.getElementById('categoryContainer');
      const searchInput = document.getElementById('searchInput');
      const searchBtn = document.getElementById('searchBtn');
      const cartCountDisplay = document.getElementById('cartCountDisplay');
      const cartItemsList = document.getElementById('cartItemsList');
      const totalAmountSpan = document.getElementById('totalAmount');
      const cartIcon = document.getElementById('cartIcon');
      const clearCartBtn = document.getElementById('clearCartBtn');
      const checkoutBtn = document.getElementById('checkoutBtn');

      // ---------- HELPER: format price ----------
      const formatPrice = (price) => `$${price.toFixed(2)}`;

      // ---------- RENDER PRODUCTS (filtered by category + search) ----------
      function renderProducts() {
        const filtered = products.filter(product => {
          const categoryMatch = currentCategory === 'all' || product.category === currentCategory;
          const searchMatch = product.name.toLowerCase().includes(searchQuery.toLowerCase());
          return categoryMatch && searchMatch;
        });

        if (filtered.length === 0) {
          productGrid.innerHTML = `<div style="grid-column:1/-1; text-align:center; padding:3rem; color:#64748b;">
            <i class="fas fa-search" style="font-size:2rem; margin-bottom:1rem; opacity:0.5;"></i>
            <p style="font-size:1.1rem;">No products match your filter.</p>
          </div>`;
          return;
        }

        let html = '';
        filtered.forEach(product => {
          html += `
            <div class="product-card" data-product-id="${product.id}">
              <div class="product-img">
                <i class="fas ${product.icon}"></i>
              </div>
              <div class="product-title">${product.name}</div>
              <div class="product-category">${product.category}</div>
              <div class="product-price">${formatPrice(product.price)}</div>
              <button class="add-to-cart" data-id="${product.id}" data-name="${product.name}" data-price="${product.price}">
                <i class="fas fa-plus-circle"></i> Add to cart
              </button>
            </div>
          `;
        });
        productGrid.innerHTML = html;

        // Attach event listeners to "Add to cart" buttons
        document.querySelectorAll('.add-to-cart').forEach(btn => {
          btn.addEventListener('click', (e) => {
            e.stopPropagation();
            const id = Number(btn.dataset.id);
            const name = btn.dataset.name;
            const price = parseFloat(btn.dataset.price);
            addToCart(id, name, price);
          });
        });
      }

      // ---------- CART LOGIC ----------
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

      function updateQuantity(id, change) {
        const item = cart.find(item => item.id === id);
        if (!item) return;
        const newQty = item.quantity + change;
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

      // ---------- RENDER CART UI + update count & total ----------
      function updateCartUI() {
        // Update cart count badge
        const totalItems = cart.reduce((sum, item) => sum + item.quantity, 0);
        cartCountDisplay.textContent = totalItems;

        // Render cart items list
        if (cart.length === 0) {
          cartItemsList.innerHTML = `<li class="empty-cart-message"><i class="fas fa-shopping-basket"></i> Your cart is empty</li>`;
          totalAmountSpan.textContent = '$0.00';
          return;
        }

        let itemsHtml = '';
        let total = 0;

        cart.forEach(item => {
          const subtotal = item.price * item.quantity;
          total += subtotal;
          itemsHtml += `
            <li class="cart-item" data-id="${item.id}">
              <span class="cart-item-name">${item.name}</span>
              <div class="cart-item-details">
                <span class="cart-item-qty">x${item.quantity}</span>
                <span class="cart-item-price">${formatPrice(subtotal)}</span>
                <button class="remove-item" data-id="${item.id}" title="Remove item">
                  <i class="fas fa-times-circle"></i>
                </button>
              </div>
            </li>
          `;
        });

        cartItemsList.innerHTML = itemsHtml;
        totalAmountSpan.textContent = formatPrice(total);

        // Add event listeners to remove buttons
        document.querySelectorAll('.remove-item').forEach(btn => {
          btn.addEventListener('click', (e) => {
            e.stopPropagation();
            const id = Number(btn.dataset.id);
            removeFromCart(id);
          });
        });
      }

      // ---------- CATEGORY FILTER ----------
      categoryContainer.addEventListener('click', (e) => {
        const btn = e.target.closest('.category-btn');
        if (!btn) return;

        // update active class
        document.querySelectorAll('.category-btn').forEach(b => b.classList.remove('active'));
        btn.classList.add('active');

        currentCategory = btn.dataset.category;
        renderProducts();
      });

      // ---------- SEARCH ----------
      function performSearch() {
        searchQuery = searchInput.value.trim();
        renderProducts();
      }

      searchBtn.addEventListener('click', performSearch);
      searchInput.addEventListener('keyup', (e) => {
        if (e.key === 'Enter') {
          performSearch();
        }
      });

      // ---------- CART ICON (scroll to cart panel) ----------
      cartIcon.addEventListener('click', () => {
        document.getElementById('cartPanel').scrollIntoView({ behavior: 'smooth' });
      });

      // ---------- CLEAR CART ----------
      clearCartBtn.addEventListener('click', () => {
        if (cart.length > 0) {
          clearCart();
        }
      });

      // ---------- CHECKOUT BUTTON (demo) ----------
      checkoutBtn.addEventListener('click', () => {
        if (cart.length === 0) {
          alert('Your cart is empty. Add some products first.');
          return;
        }
        const total = cart.reduce((sum, item) => sum + item.price * item.quantity, 0);
        alert(`✅ Demo checkout\n\nTotal: ${formatPrice(total)}\nItems: ${cart.reduce((s, i) => s + i.quantity, 0)}\n\nThank you for shopping!`);
        // In a real app you would proceed to payment.
      });

      // ---------- INITIAL RENDER ----------
      renderProducts();
      updateCartUI();
    })();
  </script>
</body>
</html>
