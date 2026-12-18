
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>NexusShop | Modern Store</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #f5f6fa;
    color: #222;
}

header {
    background: #172554;
    color: white;
    padding: 20px 7%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
}

.logo {
    font-size: 27px;
    font-weight: bold;
}

.logo span {
    color: #fbbf24;
}

nav a {
    color: white;
    text-decoration: none;
    margin: 0 12px;
}

nav a:hover {
    color: #fbbf24;
}

.cart {
    background: #fbbf24;
    color: #172554;
    padding: 10px 18px;
    border-radius: 25px;
    font-weight: bold;
}

.hero {
    background: linear-gradient(120deg, #172554, #2563eb);
    color: white;
    padding: 75px 8%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 30px;
}

.hero h1 {
    font-size: 45px;
    margin-bottom: 15px;
}

.hero p {
    font-size: 18px;
    margin-bottom: 25px;
}

.hero button {
    background: #fbbf24;
    border: none;
    padding: 14px 28px;
    border-radius: 30px;
    font-weight: bold;
    cursor: pointer;
}

.hero-icon {
    font-size: 110px;
}

.container {
    padding: 45px 7%;
}

.section-title {
    text-align: center;
    margin-bottom: 30px;
}

.section-title h2 {
    font-size: 32px;
    color: #172554;
}

.filters {
    display: flex;
    justify-content: space-between;
    gap: 15px;
    flex-wrap: wrap;
    margin-bottom: 30px;
}

.filters input,
.filters select {
    padding: 13px;
    border: 1px solid #ddd;
    border-radius: 8px;
    font-size: 15px;
}

.filters input {
    flex: 1;
    min-width: 200px;
}

.product-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 25px;
}

.product-card {
    background: white;
    border-radius: 15px;
    padding: 20px;
    text-align: center;
    box-shadow: 0 5px 20px rgba(0,0,0,0.06);
    transition: 0.3s;
}

.product-card:hover {
    transform: translateY(-8px);
    box-shadow: 0 10px 25px rgba(0,0,0,0.12);
}

.product-image {
    background: #eff6ff;
    height: 170px;
    border-radius: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 75px;
    margin-bottom: 18px;
}

.product-card h3 {
    margin-bottom: 10px;
}

.product-card p {
    color: #777;
    font-size: 14px;
    margin-bottom: 15px;
}

.price {
    color: #2563eb;
    font-size: 22px;
    font-weight: bold;
    margin-bottom: 15px;
}

.product-card button {
    background: #172554;
    color: white;
    border: none;
    padding: 12px 25px;
    border-radius: 25px;
    cursor: pointer;
    width: 100%;
}

.product-card button:hover {
    background: #2563eb;
}

footer {
    background: #172554;
    color: white;
    text-align: center;
    padding: 25px;
    margin-top: 40px;
}

@media(max-width: 600px) {
    header {
        justify-content: center;
    }

    nav {
        text-align: center;
    }

    nav a {
        display: inline-block;
        margin: 7px;
    }

    .hero {
        text-align: center;
        justify-content: center;
    }

    .hero h1 {
        font-size: 32px;
    }

    .hero-icon {
        font-size: 75px;
    }
}
</style>
</head>

<body>

<header>
    <div class="logo">Nexus<span>Shop.</span></div>

    <nav>
        <a href="#">Home</a>
        <a href="#products">Products</a>
        <a href="#about">About</a>
        <a href="#contact">Contact</a>
    </nav>

    <div class="cart">
        🛒 Cart: <span id="cartCount">0</span>
    </div>
</header>

<section class="hero">
    <div>
        <h1>Discover Your<br>Perfect Shopping Experience</h1>
        <p>Shop smart. Live better. Find everything you need in one place.</p>
        <button onclick="document.getElementById('products').scrollIntoView({behavior:'smooth'})">
            Shop Now →
        </button>
    </div>

    <div class="hero-icon">🛍️</div>
</section>

<section class="container" id="products">

    <div class="section-title">
        <h2>Our Popular Products</h2>
        <p>Explore our latest collection</p>
    </div>

    <div class="filters">
        <input type="text" id="search" placeholder="Search products..." oninput="filterProducts()">

        <select id="category" onchange="filterProducts()">
            <option value="all">All Categories</option>
            <option value="Home">Home</option>
            <option value="Electronics">Electronics</option>
            <option value="Books">Books</option>
            <option value="Lifestyle">Lifestyle</option>
        </select>
    </div>

    <div class="product-grid" id="productGrid">

        <div class="product-card" data-name="Stoneware Mug Set" data-category="Home">
            <div class="product-image">☕</div>
            <h3>Stoneware Mug Set</h3>
            <p>Premium ceramic coffee mugs</p>
            <div class="price">$28</div>
            <button onclick="addToCart()">Add to Cart</button>
        </div>

        <div class="product-card" data-name="Linen Lounge Chair" data-category="Home">
            <div class="product-image">🪑</div>
            <h3>Linen Lounge Chair</h3>
            <p>Comfortable modern chair</p>
            <div class="price">$249</div>
            <button onclick="addToCart()">Add to Cart</button>
        </div>

        <div class="product-card" data-name="Studio Wireless" data-category="Electronics">
            <div class="product-image">🎧</div>
            <h3>Studio Wireless</h3>
            <p>High quality wireless headphones</p>
            <div class="price">$89</div>
            <button onclick="addToCart()">Add to Cart</button>
        </div>

        <div class="product-card" data-name="Recycled Notebook" data-category="Books">
            <div class="product-image">📓</div>
            <h3>Recycled Notebook</h3>
            <p>Eco-friendly premium notebook</p>
            <div class="price">$16</div>
            <button onclick="addToCart()">Add to Cart</button>
        </div>

        <div class="product-card" data-name="Ceramic Carafe" data-category="Lifestyle">
            <div class="product-image">🏺</div>
            <h3>Ceramic Carafe</h3>
            <p>Beautiful handmade design</p>
            <div class="price">$42</div>
            <button onclick="addToCart()">Add to Cart</button>
        </div>

        <div class="product-card" data-name="Wool Throw Blanket" data-category="Lifestyle">
            <div class="product-image">🛋️</div>
            <h3>Wool Throw Blanket</h3>
            <p>Soft and comfortable blanket</p>
            <div class="price">$79</div>
            <button onclick="addToCart()">Add to Cart</button>
        </div>

    </div>
</section>

<footer id="contact">
    <h3>NexusShop</h3>
    <p>Making your shopping experience better every day.</p>
    <p>© 2026 NexusShop. All Rights Reserved.</p>
</footer>

<script>
let cartCount = 0;

function addToCart() {
    cartCount++;
    document.getElementById("cartCount").textContent = cartCount;
}

function filterProducts() {
    const search = document.getElementById("search").value.toLowerCase();
    const category = document.getElementById("category").value;

    document.querySelectorAll(".product-card").forEach(card => {
        const name = card.dataset.name.toLowerCase();
        const itemCategory = card.dataset.category;

        const matchesSearch = name.includes(search);
        const matchesCategory =
            category === "all" || category === itemCategory;

        card.style.display =
            matchesSearch && matchesCategory ? "block" : "none";
    });
}
</script>

</body>
</html>

