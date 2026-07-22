<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>NexusShop — The Autumn Catalog, No. 24</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Fraunces:ital,opsz,wght@0,9..144,300;0,9..144,400;0,9..144,600;0,9..144,700;1,9..144,400;1,9..144,500&family=Inter:wght@400;500;600;700&family=IBM+Plex+Mono:wght@400;500;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --ink: #14161B;
            --ink-soft: #2B2E36;
            --paper: #FBFAF5;
            --paper-dim: #F1EEE5;
            --card: #FFFFFF;
            --accent: #2A3FE0;
            --accent-deep: #1B2AA8;
            --sale: #C23B22;
            --success: #16794F;
            --line: #DEDAD0;
            --muted: #71727A;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        html { scroll-behavior: smooth; }

        body {
            font-family: 'Inter', sans-serif;
            color: var(--ink);
            background-color: var(--paper);
            line-height: 1.6;
            -webkit-font-smoothing: antialiased;
        }

        h1, h2, h3, h4 { font-family: 'Fraunces', serif; font-weight: 600; letter-spacing: -0.01em; }

        .mono { font-family: 'IBM Plex Mono', monospace; }

        a { color: inherit; }

        .container {
            width: 100%;
            max-width: 1360px;
            margin: 0 auto;
            padding: 0 28px;
        }

        .eyebrow {
            font-family: 'IBM Plex Mono', monospace;
            font-size: 12px;
            letter-spacing: 0.14em;
            text-transform: uppercase;
            color: var(--accent);
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 14px;
        }
        .eyebrow::before {
            content: '';
            width: 24px;
            height: 1px;
            background: var(--accent);
        }

        /* Header */
        header {
            background-color: var(--paper);
            border-bottom: 1px solid var(--line);
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .header-top {
            border-bottom: 1px solid var(--line);
            font-family: 'IBM Plex Mono', monospace;
            font-size: 11px;
            letter-spacing: 0.06em;
            color: var(--muted);
            text-align: center;
            padding: 7px 0;
            text-transform: uppercase;
        }

        .header-container {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 0;
            gap: 30px;
        }

        .logo {
            font-family: 'Fraunces', serif;
            font-size: 26px;
            font-weight: 700;
            color: var(--ink);
            text-decoration: none;
            white-space: nowrap;
            letter-spacing: -0.01em;
        }

        .logo em {
            font-style: italic;
            color: var(--accent);
            font-weight: 500;
        }

        nav ul {
            display: flex;
            list-style: none;
            gap: 8px;
        }

        nav ul li { position: relative; }

        nav ul li > a {
            text-decoration: none;
            color: var(--ink-soft);
            font-weight: 500;
            font-size: 14.5px;
            transition: color 0.2s;
            display: flex;
            align-items: center;
            gap: 6px;
            padding: 8px 10px;
        }

        nav ul li > a:hover { color: var(--accent); }

        .dropdown-content {
            display: none;
            position: absolute;
            background-color: var(--card);
            min-width: 210px;
            box-shadow: 0 20px 40px rgba(20, 22, 27, 0.12);
            border: 1px solid var(--line);
            z-index: 1;
            padding: 6px 0;
            top: 100%;
            left: 0;
        }

        .dropdown:hover .dropdown-content { display: block; }

        .dropdown-content a {
            padding: 10px 18px;
            display: flex;
            gap: 10px;
            align-items: center;
            color: var(--ink-soft);
            font-size: 14px;
            text-decoration: none;
        }

        .dropdown-content a:hover { background-color: var(--paper-dim); color: var(--accent); }

        .search-bar {
            display: flex;
            align-items: center;
            background-color: var(--paper-dim);
            border: 1px solid var(--line);
            border-radius: 2px;
            padding: 9px 14px;
            width: 240px;
        }

        .search-bar input {
            border: none;
            background: transparent;
            width: 100%;
            padding: 0 5px;
            outline: none;
            font-family: 'Inter', sans-serif;
            font-size: 14px;
            color: var(--ink);
        }

        .search-bar button {
            background: transparent;
            border: none;
            color: var(--muted);
            cursor: pointer;
        }

        .header-icons { display: flex; align-items: center; gap: 6px; }

        .header-icons a {
            width: 38px;
            height: 38px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--ink);
            position: relative;
            text-decoration: none;
            transition: color 0.2s;
        }

        .header-icons a:hover { color: var(--accent); }

        .cart-count {
            position: absolute;
            top: 2px;
            right: 2px;
            background-color: var(--accent);
            color: white;
            border-radius: 50%;
            width: 16px;
            height: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'IBM Plex Mono', monospace;
            font-size: 9px;
            font-weight: 600;
        }

        .mobile-menu-btn {
            display: none;
            background: none;
            border: none;
            font-size: 22px;
            cursor: pointer;
            color: var(--ink);
        }

        /* Hero */
        .hero {
            position: relative;
            display: grid;
            grid-template-columns: 1.05fr 0.95fr;
            align-items: stretch;
            border-bottom: 1px solid var(--line);
            overflow: hidden;
        }

        .hero-copy {
            padding: 90px 60px 90px 28px;
            max-width: 620px;
            margin-left: auto;
            display: flex;
            flex-direction: column;
            justify-content: center;
            position: relative;
        }

        .hero-edition {
            font-family: 'Fraunces', serif;
            font-style: italic;
            font-weight: 400;
            font-size: 130px;
            line-height: 1;
            color: var(--paper-dim);
            position: absolute;
            top: 20px;
            left: -10px;
            z-index: 0;
            -webkit-text-stroke: 1px var(--line);
            color: transparent;
            pointer-events: none;
        }

        .hero-copy > * { position: relative; z-index: 1; }

        .hero h1 {
            font-size: 56px;
            line-height: 1.05;
            margin-bottom: 22px;
            font-weight: 600;
        }

        .hero h1 i { font-style: italic; color: var(--accent); font-weight: 500; }

        .hero p {
            font-size: 16.5px;
            color: var(--ink-soft);
            margin-bottom: 34px;
            max-width: 460px;
        }

        .hero-buttons { display: flex; gap: 16px; align-items: center; }

        .btn {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 14px 26px;
            text-decoration: none;
            font-weight: 600;
            font-size: 14.5px;
            transition: all 0.25s;
            border-radius: 2px;
            border: 1px solid transparent;
        }

        .btn-primary { background-color: var(--ink); color: var(--paper); }
        .btn-primary:hover { background-color: var(--accent); transform: translateY(-2px); }

        .btn-secondary {
            background-color: transparent;
            color: var(--ink);
            border: 1px solid var(--ink);
        }
        .btn-secondary:hover { border-color: var(--accent); color: var(--accent); transform: translateY(-2px); }

        .hero-image-wrap {
            position: relative;
            overflow: hidden;
        }

        .hero-image-wrap img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: block;
            min-height: 480px;
        }

        .hero-tag {
            position: absolute;
            bottom: 24px;
            left: 24px;
            background: var(--paper);
            padding: 10px 16px;
            font-family: 'IBM Plex Mono', monospace;
            font-size: 11.5px;
            letter-spacing: 0.04em;
            display: flex;
            align-items: center;
            gap: 8px;
            border: 1px solid var(--ink);
        }

        .hero-tag .dot { width: 7px; height: 7px; border-radius: 50%; background: var(--success); }

        /* Section headers */
        .section {
            padding: 90px 0;
            border-bottom: 1px solid var(--line);
        }

        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-end;
            margin-bottom: 46px;
            gap: 30px;
            flex-wrap: wrap;
        }

        .section-header h2 {
            font-size: 34px;
            max-width: 520px;
        }

        .section-header p {
            color: var(--muted);
            max-width: 360px;
            font-size: 14.5px;
        }

        /* Category index */
        .categories {
            display: grid;
            grid-template-columns: repeat(6, 1fr);
            border-top: 1px solid var(--line);
            border-left: 1px solid var(--line);
        }

        .category-card {
            border-right: 1px solid var(--line);
            border-bottom: 1px solid var(--line);
            padding: 30px 22px;
            transition: background-color 0.25s;
            text-decoration: none;
            color: inherit;
            display: block;
        }

        .category-card:hover { background-color: var(--paper-dim); }

        .category-num {
            font-family: 'IBM Plex Mono', monospace;
            font-size: 12px;
            color: var(--accent);
            margin-bottom: 22px;
            display: block;
        }

        .category-icon { font-size: 22px; margin-bottom: 14px; color: var(--ink); }

        .category-card h3 { font-size: 16px; margin-bottom: 6px; font-weight: 600; }

        .category-card p { color: var(--muted); font-size: 13px; }

        /* Products */
        .products {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 1px;
            background-color: var(--line);
            border: 1px solid var(--line);
        }

        .product-card {
            background-color: var(--card);
            transition: transform 0.25s;
            position: relative;
            display: flex;
            flex-direction: column;
        }

        .product-card:hover { z-index: 2; box-shadow: 0 20px 40px rgba(20,22,27,0.12); }

        .product-photo { position: relative; overflow: hidden; }

        .product-num {
            position: absolute;
            top: 14px;
            left: 14px;
            background: var(--paper);
            font-family: 'IBM Plex Mono', monospace;
            font-size: 11px;
            padding: 4px 8px;
            z-index: 2;
            border: 1px solid var(--ink);
        }

        .product-badge {
            position: absolute;
            top: 14px;
            right: 14px;
            background-color: var(--sale);
            color: white;
            padding: 4px 9px;
            font-family: 'IBM Plex Mono', monospace;
            font-size: 10.5px;
            letter-spacing: 0.03em;
            z-index: 2;
        }
        .product-badge.new { background-color: var(--success); }
        .product-badge.best { background-color: var(--ink); }

        .product-img {
            width: 100%;
            height: 230px;
            object-fit: cover;
            transition: transform 0.5s;
        }

        .product-card:hover .product-img { transform: scale(1.045); }

        .product-info { padding: 20px; border-top: 1px solid var(--line); flex: 1; display: flex; flex-direction: column; }

        .product-info h3 { font-size: 16px; margin-bottom: 8px; font-weight: 500; }

        .product-info .price {
            font-family: 'IBM Plex Mono', monospace;
            font-weight: 600;
            font-size: 16px;
            color: var(--ink);
            margin-bottom: 8px;
        }

        .product-info .old-price {
            text-decoration: line-through;
            color: var(--muted);
            font-size: 13px;
            margin-left: 6px;
            font-weight: 400;
        }

        .product-info .rating { color: var(--ink); margin-bottom: 18px; font-size: 12.5px; color: var(--muted); }
        .product-info .rating .stars { color: var(--sale); letter-spacing: 1px; }

        .add-to-cart {
            width: 100%;
            padding: 11px 0;
            background-color: transparent;
            color: var(--ink);
            border: 1px solid var(--ink);
            cursor: pointer;
            transition: all 0.2s;
            font-weight: 600;
            font-size: 13px;
            letter-spacing: 0.03em;
            margin-top: auto;
            text-transform: uppercase;
            font-family: 'IBM Plex Mono', monospace;
        }

        .add-to-cart:hover { background-color: var(--ink); color: var(--paper); }

        /* Deals */
        .deals { background-color: var(--ink); color: var(--paper); }

        .deals .eyebrow { color: #8FA0FF; }
        .deals .eyebrow::before { background: #8FA0FF; }
        .deals .section-header p { color: #A8A9B3; }
        .deals .section-header h2 { color: var(--paper); }

        .deal-container {
            display: flex;
            align-items: stretch;
            border: 1px solid rgba(255,255,255,0.14);
        }

        .deal-img { width: 46%; height: 460px; object-fit: cover; }

        .deal-content { width: 54%; padding: 50px; display: flex; flex-direction: column; justify-content: center; }

        .deal-content h3 { font-size: 32px; color: var(--paper); margin-bottom: 14px; }
        .deal-content > p { color: #B7B8C2; margin-bottom: 10px; max-width: 420px; }

        .deal-timer { display: flex; margin: 28px 0 30px; gap: 12px; }

        .timer-box {
            text-align: center;
            border: 1px solid rgba(255,255,255,0.2);
            padding: 12px 14px;
            min-width: 64px;
            font-family: 'IBM Plex Mono', monospace;
        }

        .timer-box span:first-child { font-size: 26px; font-weight: 600; display: block; color: var(--paper); }
        .timer-box span:last-child { font-size: 10px; letter-spacing: 0.08em; text-transform: uppercase; color: #8B8C97; }

        .deal-price { font-family: 'IBM Plex Mono', monospace; font-size: 30px; font-weight: 600; color: var(--paper); margin-bottom: 8px; display: flex; align-items: center; gap: 12px; }
        .deal-old-price { text-decoration: line-through; color: #8B8C97; font-size: 17px; font-weight: 400; }
        .deal-discount { background-color: var(--sale); color: white; padding: 4px 10px; font-size: 13px; font-weight: 600; }
        .deal-stock { color: #B7B8C2; font-size: 14px; margin-bottom: 6px; }
        .deal-stock strong { color: var(--paper); }

        .deals .btn-primary { background-color: var(--paper); color: var(--ink); align-self: flex-start; margin-top: 20px; }
        .deals .btn-primary:hover { background-color: var(--accent); color: var(--paper); }

        /* Testimonials */
        .testimonial-slider {
            display: flex;
            overflow-x: auto;
            scroll-snap-type: x mandatory;
            gap: 1px;
            background-color: var(--line);
            border: 1px solid var(--line);
            scrollbar-width: none;
        }
        .testimonial-slider::-webkit-scrollbar { display: none; }

        .testimonial-card {
            min-width: 360px;
            flex: 1;
            background-color: var(--card);
            padding: 36px;
            scroll-snap-align: start;
        }

        .testimonial-card .rating { color: var(--sale); margin-bottom: 20px; letter-spacing: 2px; }

        .testimonial-card p {
            font-family: 'Fraunces', serif;
            font-style: italic;
            font-size: 17px;
            line-height: 1.5;
            margin-bottom: 26px;
            color: var(--ink-soft);
        }

        .user-info { display: flex; align-items: center; }

        .user-avatar {
            width: 42px;
            height: 42px;
            border-radius: 50%;
            object-fit: cover;
            margin-right: 14px;
            filter: grayscale(20%);
        }

        .user-name { font-weight: 600; font-size: 14px; }
        .user-title { color: var(--muted); font-size: 12.5px; font-family: 'IBM Plex Mono', monospace; }

        /* Newsletter */
        .newsletter {
            background-color: var(--paper-dim);
            padding: 80px 0;
            text-align: center;
            border-bottom: 1px solid var(--line);
        }

        .newsletter .eyebrow { justify-content: center; }

        .newsletter h2 { margin-bottom: 16px; font-size: 32px; }

        .newsletter p { max-width: 520px; margin: 0 auto 32px; color: var(--muted); }

        .newsletter-form {
            display: flex;
            max-width: 460px;
            margin: 0 auto;
            border: 1px solid var(--ink);
        }

        .newsletter-form input {
            flex: 1;
            padding: 15px 18px;
            border: none;
            outline: none;
            background: var(--card);
            font-family: 'Inter', sans-serif;
            font-size: 14px;
        }

        .newsletter-form button {
            padding: 0 26px;
            background-color: var(--ink);
            color: var(--paper);
            border: none;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.2s;
            font-family: 'IBM Plex Mono', monospace;
            font-size: 13px;
            letter-spacing: 0.03em;
        }

        .newsletter-form button:hover { background-color: var(--accent); }

        /* Footer */
        footer { background-color: var(--ink); color: var(--paper); padding: 70px 0 24px; }

        .footer-container {
            display: grid;
            grid-template-columns: 1.4fr 1fr 1fr 1fr;
            gap: 40px;
            margin-bottom: 50px;
        }

        .footer-col h3 {
            font-size: 15px;
            margin-bottom: 22px;
            font-family: 'IBM Plex Mono', monospace;
            text-transform: uppercase;
            letter-spacing: 0.08em;
            font-weight: 500;
            color: #8B8C97;
        }

        .footer-col.brand p { color: #B7B8C2; font-size: 14px; max-width: 280px; }
        .footer-col.brand .logo { color: var(--paper); }

        .footer-col ul { list-style: none; }
        .footer-col ul li { margin-bottom: 12px; }
        .footer-col ul li a { color: #C9CAD2; text-decoration: none; transition: color 0.2s; font-size: 14.5px; }
        .footer-col ul li a:hover { color: var(--accent); }

        .social-links { display: flex; gap: 12px; margin-top: 24px; }

        .social-links a {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 36px;
            height: 36px;
            border: 1px solid rgba(255,255,255,0.2);
            color: white;
            transition: all 0.2s;
            text-decoration: none;
        }

        .social-links a:hover { background-color: var(--accent); border-color: var(--accent); }

        .footer-bottom {
            text-align: center;
            padding-top: 24px;
            border-top: 1px solid rgba(255,255,255,0.12);
            color: #7C7D88;
            font-size: 13px;
            font-family: 'IBM Plex Mono', monospace;
        }

        /* Responsive */
        @media (max-width: 1200px) {
            .categories { grid-template-columns: repeat(3, 1fr); }
            .products { grid-template-columns: repeat(3, 1fr); }
            .hero { grid-template-columns: 1fr; }
            .hero-copy { margin: 0; max-width: none; padding: 70px 28px 50px; }
            .hero-edition { display: none; }
            .deal-container { flex-direction: column; }
            .deal-img, .deal-content { width: 100%; }
            .deal-img { height: 280px; }
        }

        @media (max-width: 992px) {
            .footer-container { grid-template-columns: repeat(2, 1fr); }
        }

        @media (max-width: 768px) {
            .header-container { flex-wrap: wrap; }
            .search-bar { order: 3; width: 100%; margin-top: 14px; }
            .categories { grid-template-columns: repeat(2, 1fr); }
            .products { grid-template-columns: repeat(2, 1fr); }
            .hero h1 { font-size: 38px; }
            .mobile-menu-btn { display: block; }
            nav { display: none; width: 100%; order: 4; margin-top: 14px; }
            nav.active { display: block; }
            nav ul { flex-direction: column; gap: 0; }
            .dropdown-content { position: static; box-shadow: none; display: none; border: none; padding-left: 20px; }
            .dropdown:hover .dropdown-content { display: none; }
            .dropdown.active .dropdown-content { display: block; }
            .section { padding: 60px 0; }
        }

        @media (max-width: 576px) {
            .categories, .products { grid-template-columns: 1fr; }
            .newsletter-form { flex-direction: column; border: none; gap: 10px; }
            .newsletter-form input, .newsletter-form button { border: 1px solid var(--ink); }
            .footer-container { grid-template-columns: 1fr; }
            .hero-copy { padding: 50px 20px 40px; }
        }
    </style>
</head>
<body>
    <!-- Header -->
    <header>
        <div class="header-top">Free shipping on orders over $75 — Autumn Catalog No. 24 now shipping</div>
        <div class="container header-container">
            <a href="#" class="logo">Nexus<em>Shop</em></a>

            <nav id="mainNav">
                <ul>
                    <li><a href="#"><i class="fas fa-home"></i> Home</a></li>
                    <li class="dropdown">
                        <a href="#"><i class="fas fa-th-large"></i> Categories <i class="fas fa-chevron-down" style="font-size:10px;"></i></a>
                        <div class="dropdown-content">
                            <a href="#"><i class="fas fa-mobile-alt"></i> Smartphones</a>
                            <a href="#"><i class="fas fa-laptop"></i> Laptops</a>
                            <a href="#"><i class="fas fa-tshirt"></i> Clothing</a>
                            <a href="#"><i class="fas fa-headphones"></i> Gadgets</a>
                            <a href="#"><i class="fas fa-shoe-prints"></i> Footwear</a>
                            <a href="#"><i class="fas fa-watch"></i> Accessories</a>
                        </div>
                    </li>
                    <li><a href="#"><i class="fas fa-fire"></i> Trending</a></li>
                    <li><a href="#"><i class="fas fa-percent"></i> Deals</a></li>
                    <li><a href="#"><i class="fas fa-info-circle"></i> About</a></li>
                    <li><a href="#"><i class="fas fa-envelope"></i> Contact</a></li>
                </ul>
            </nav>

            <div class="search-bar">
                <input type="text" placeholder="Search the catalog...">
                <button type="submit"><i class="fas fa-search"></i></button>
            </div>

            <div class="header-icons">
                <a href="#"><i class="far fa-user"></i></a>
                <a href="#"><i class="far fa-heart"></i></a>
                <a href="#"><i class="fas fa-shopping-cart"></i><span class="cart-count">3</span></a>
                <button class="mobile-menu-btn" id="mobileMenuBtn"><i class="fas fa-bars"></i></button>
            </div>
        </div>
    </header>

    <!-- Hero Section -->
    <section class="hero">
        <div class="hero-copy">
            <div class="hero-edition">24</div>
            <div class="eyebrow">Edition No. 24 — Autumn</div>
            <h1>Dressed for the <i>season ahead</i>, built to outlast it</h1>
            <p>A tightly edited drop of tech, footwear and outerwear — chosen for the year, not the week. Up to 40% off selected entries while the edition lasts.</p>
            <div class="hero-buttons">
                <a href="#" class="btn btn-primary">Shop the edition <i class="fas fa-arrow-right"></i></a>
                <a href="#" class="btn btn-secondary">See today's deals</a>
            </div>
        </div>
        <div class="hero-image-wrap">
            <img src="https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?ixlib=rb-4.0.3&auto=format&fit=crop&w=1200&q=80" alt="Autumn collection">
            <div class="hero-tag"><span class="dot"></span> IN STOCK — SHIPS TODAY</div>
        </div>
    </section>

    <!-- Categories Section -->
    <section class="container section">
        <div class="section-header">
            <div>
                <div class="eyebrow">The Index</div>
                <h2>Shop by category</h2>
            </div>
            <p>Six departments, curated tightly rather than stocked deep — everything earns its place.</p>
        </div>

        <div class="categories">
            <a href="#" class="category-card">
                <span class="category-num mono">01</span>
                <div class="category-icon"><i class="fas fa-mobile-alt"></i></div>
                <h3>Smartphones</h3>
                <p>Latest models from top brands</p>
            </a>
            <a href="#" class="category-card">
                <span class="category-num mono">02</span>
                <div class="category-icon"><i class="fas fa-laptop"></i></div>
                <h3>Laptops</h3>
                <p>Powerful machines for work & play</p>
            </a>
            <a href="#" class="category-card">
                <span class="category-num mono">03</span>
                <div class="category-icon"><i class="fas fa-tshirt"></i></div>
                <h3>Clothing</h3>
                <p>Trendy outfits for every occasion</p>
            </a>
            <a href="#" class="category-card">
                <span class="category-num mono">04</span>
                <div class="category-icon"><i class="fas fa-headphones"></i></div>
                <h3>Gadgets</h3>
                <p>Smart devices for modern life</p>
            </a>
            <a href="#" class="category-card">
                <span class="category-num mono">05</span>
                <div class="category-icon"><i class="fas fa-shoe-prints"></i></div>
                <h3>Footwear</h3>
                <p>Comfortable & stylish shoes</p>
            </a>
            <a href="#" class="category-card">
                <span class="category-num mono">06</span>
                <div class="category-icon"><i class="fas fa-watch"></i></div>
                <h3>Accessories</h3>
                <p>Complete your look</p>
            </a>
        </div>
    </section>

    <!-- Trending Products -->
    <section class="container section">
        <div class="section-header">
            <div>
                <div class="eyebrow">Current Entries</div>
                <h2>Trending this week</h2>
            </div>
            <p>Ranked by what's actually leaving the warehouse, updated daily.</p>
        </div>

        <div class="products">
            <div class="product-card">
                <div class="product-photo">
                    <span class="product-num">No. 001</span>
                    <span class="product-badge new">New</span>
                    <img src="https://images.unsplash.com/photo-1601784551446-20c9e07cdbdb?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80" alt="Smartphone" class="product-img">
                </div>
                <div class="product-info">
                    <h3>iPhone 14 Pro Max</h3>
                    <div class="price">$1,099 <span class="old-price">$1,199</span></div>
                    <div class="rating"><span class="stars">★★★★★</span> 128 reviews</div>
                    <button class="add-to-cart">Add to cart</button>
                </div>
            </div>
            <div class="product-card">
                <div class="product-photo">
                    <span class="product-num">No. 002</span>
                    <img src="https://images.unsplash.com/photo-1593642632823-8f785ba67e45?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80" alt="Laptop" class="product-img">
                </div>
                <div class="product-info">
                    <h3>MacBook Pro 14"</h3>
                    <div class="price">$1,999</div>
                    <div class="rating"><span class="stars">★★★★☆</span> 86 reviews</div>
                    <button class="add-to-cart">Add to cart</button>
                </div>
            </div>
            <div class="product-card">
                <div class="product-photo">
                    <span class="product-num">No. 003</span>
                    <span class="product-badge">-25%</span>
                    <img src="https://images.unsplash.com/photo-1529374255404-311a2a4f1fd9?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80" alt="Smartwatch" class="product-img">
                </div>
                <div class="product-info">
                    <h3>Apple Watch Series 8</h3>
                    <div class="price">$349 <span class="old-price">$399</span></div>
                    <div class="rating"><span class="stars">★★★★★</span> 214 reviews</div>
                    <button class="add-to-cart">Add to cart</button>
                </div>
            </div>
            <div class="product-card">
                <div class="product-photo">
                    <span class="product-num">No. 004</span>
                    <img src="https://images.unsplash.com/photo-1542272604-787c3835535d?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80" alt="Sneakers" class="product-img">
                </div>
                <div class="product-info">
                    <h3>Nike Air Max 270</h3>
                    <div class="price">$150</div>
                    <div class="rating"><span class="stars">★★★★☆</span> 53 reviews</div>
                    <button class="add-to-cart">Add to cart</button>
                </div>
            </div>
            <div class="product-card">
                <div class="product-photo">
                    <span class="product-num">No. 005</span>
                    <img src="https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80" alt="Camera" class="product-img">
                </div>
                <div class="product-info">
                    <h3>Sony A7 IV Camera</h3>
                    <div class="price">$2,499</div>
                    <div class="rating"><span class="stars">★★★★★</span> 42 reviews</div>
                    <button class="add-to-cart">Add to cart</button>
                </div>
            </div>
            <div class="product-card">
                <div class="product-photo">
                    <span class="product-num">No. 006</span>
                    <span class="product-badge best">Bestseller</span>
                    <img src="https://images.unsplash.com/photo-1585386959984-a4155224a1ad?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80" alt="Perfume" class="product-img">
                </div>
                <div class="product-info">
                    <h3>Chanel No. 5</h3>
                    <div class="price">$120</div>
                    <div class="rating"><span class="stars">★★★★★</span> 189 reviews</div>
                    <button class="add-to-cart">Add to cart</button>
                </div>
            </div>
            <div class="product-card">
                <div class="product-photo">
                    <span class="product-num">No. 007</span>
                    <img src="https://images.unsplash.com/photo-1551232864-3f0890e580d9?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80" alt="Backpack" class="product-img">
                </div>
                <div class="product-info">
                    <h3>Travel Backpack</h3>
                    <div class="price">$79 <span class="old-price">$99</span></div>
                    <div class="rating"><span class="stars">★★★★☆</span> 67 reviews</div>
                    <button class="add-to-cart">Add to cart</button>
                </div>
            </div>
            <div class="product-card">
                <div class="product-photo">
                    <span class="product-num">No. 008</span>
                    <img src="https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80" alt="Headphones" class="product-img">
                </div>
                <div class="product-info">
                    <h3>Sony WH-1000XM5</h3>
                    <div class="price">$399</div>
                    <div class="rating"><span class="stars">★★★★★</span> 156 reviews</div>
                    <button class="add-to-cart">Add to cart</button>
                </div>
            </div>
        </div>
    </section>

    <!-- Deals Section -->
    <section class="deals section">
        <div class="container">
            <div class="section-header">
                <div>
                    <div class="eyebrow">Featured Entry</div>
                    <h2>Today's flash sale</h2>
                </div>
                <p>One item, deeply discounted, until the clock below runs out.</p>
            </div>

            <div class="deal-container">
                <img src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?ixlib=rb-4.0.3&auto=format&fit=crop&w=1200&q=80" alt="MacBook Deal" class="deal-img">
                <div class="deal-content">
                    <h3>MacBook Air M2</h3>
                    <p>Incredibly thin, incredibly light, and powerful enough to not think about it again.</p>

                    <div class="deal-timer">
                        <div class="timer-box"><span id="hours">24</span><span>Hours</span></div>
                        <div class="timer-box"><span id="minutes">59</span><span>Minutes</span></div>
                        <div class="timer-box"><span id="seconds">59</span><span>Seconds</span></div>
                    </div>

                    <div class="deal-price">$999 <span class="deal-old-price">$1,199</span> <span class="deal-discount">-17%</span></div>
                    <p class="deal-stock">Only <strong>12</strong> left at this price</p>

                    <a href="#" class="btn btn-primary">Buy now</a>
                </div>
            </div>
        </div>
    </section>

    <!-- Testimonials Section -->
    <section class="container section">
        <div class="section-header">
            <div>
                <div class="eyebrow">Reader Mail</div>
                <h2>What customers say</h2>
            </div>
            <p>Unedited, pulled straight from verified orders.</p>
        </div>

        <div class="testimonial-slider">
            <div class="testimonial-card">
                <div class="rating">★★★★★</div>
                <p>"I've never had such a smooth shopping experience. The products are top quality and exactly as described. Delivery was super fast too!"</p>
                <div class="user-info">
                    <img src="https://randomuser.me/api/portraits/women/43.jpg" alt="Sarah J." class="user-avatar">
                    <div>
                        <div class="user-name">Sarah J.</div>
                        <div class="user-title">Verified Buyer</div>
                    </div>
                </div>
            </div>
            <div class="testimonial-card">
                <div class="rating">★★★★☆</div>
                <p>"Great selection of products at competitive prices. Customer service was helpful when I had a question about my order."</p>
                <div class="user-info">
                    <img src="https://randomuser.me/api/portraits/men/32.jpg" alt="Michael T." class="user-avatar">
                    <div>
                        <div class="user-name">Michael T.</div>
                        <div class="user-title">Verified Buyer</div>
                    </div>
                </div>
            </div>
            <div class="testimonial-card">
                <div class="rating">★★★★★</div>
                <p>"The flash deals are amazing! I got a brand new laptop for 25% off. Will definitely be shopping here again."</p>
                <div class="user-info">
                    <img src="https://randomuser.me/api/portraits/women/65.jpg" alt="Emma L." class="user-avatar">
                    <div>
                        <div class="user-name">Emma L.</div>
                        <div class="user-title">Verified Buyer</div>
                    </div>
                </div>
            </div>
            <div class="testimonial-card">
                <div class="rating">★★★★★</div>
                <p>"Fast shipping and excellent packaging. The product exceeded my expectations. Highly recommend this store!"</p>
                <div class="user-info">
                    <img src="https://randomuser.me/api/portraits/men/75.jpg" alt="David K." class="user-avatar">
                    <div>
                        <div class="user-name">David K.</div>
                        <div class="user-title">Verified Buyer</div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Newsletter Section -->
    <section class="newsletter">
        <div class="container">
            <div class="eyebrow">Stay in Print</div>
            <h2>Join the mailing list</h2>
            <p>Get 10% off your first order, plus first look at every new edition before it goes live.</p>
            <form class="newsletter-form">
                <input type="email" placeholder="Enter your email address" required>
                <button type="submit">Subscribe</button>
            </form>
        </div>
    </section>

    <!-- Footer -->
    <footer>
        <div class="container">
            <div class="footer-container">
                <div class="footer-col brand">
                    <a href="#" class="logo">Nexus<em>Shop</em></a>
                    <p style="margin-top:18px;">Your one-stop destination for the latest in technology, fashion, and lifestyle — curated one edition at a time.</p>
                    <div class="social-links">
                        <a href="#"><i class="fab fa-facebook-f"></i></a>
                        <a href="#"><i class="fab fa-twitter"></i></a>
                        <a href="#"><i class="fab fa-instagram"></i></a>
                        <a href="#"><i class="fab fa-youtube"></i></a>
                    </div>
                </div>
                <div class="footer-col">
                    <h3>Shop</h3>
                    <ul>
                        <li><a href="#">All Products</a></li>
                        <li><a href="#">Featured Items</a></li>
                        <li><a href="#">New Arrivals</a></li>
                        <li><a href="#">On Sale</a></li>
                        <li><a href="#">Gift Cards</a></li>
                    </ul>
                </div>
                <div class="footer-col">
                    <h3>Customer Service</h3>
                    <ul>
                        <li><a href="#">Contact Us</a></li>
                        <li><a href="#">FAQs</a></li>
                        <li><a href="#">Shipping Policy</a></li>
                        <li><a href="#">Returns & Exchanges</a></li>
                        <li><a href="#">Track Order</a></li>
                    </ul>
                </div>
                <div class="footer-col">
                    <h3>About</h3>
                    <ul>
                        <li><a href="#">Our Story</a></li>
                        <li><a href="#">Careers</a></li>
                        <li><a href="#">Privacy Policy</a></li>
                        <li><a href="#">Terms of Service</a></li>
                        <li><a href="#">Blog</a></li>
                    </ul>
                </div>
            </div>

            <div class="footer-bottom">
                <p>&copy; 2026 NexusShop. All rights reserved. — Catalog Edition No. 24</p>
            </div>
        </div>
    </footer>

    <script>
        const mobileMenuBtn = document.getElementById('mobileMenuBtn');
        const mainNav = document.getElementById('mainNav');
        mobileMenuBtn.addEventListener('click', () => mainNav.classList.toggle('active'));

        document.querySelectorAll('.dropdown').forEach(dropdown => {
            dropdown.addEventListener('click', () => {
                if (window.innerWidth <= 768) dropdown.classList.toggle('active');
            });
        });

        function updateCountdown() {
            const now = new Date();
            const endOfDay = new Date();
            endOfDay.setHours(23, 59, 59, 999);
            const diff = endOfDay - now;
            const hours = Math.floor((diff % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
            const minutes = Math.floor((diff % (1000 * 60 * 60)) / (1000 * 60));
            const seconds = Math.floor((diff % (1000 * 60)) / 1000);
            document.getElementById('hours').textContent = String(hours).padStart(2, '0');
            document.getElementById('minutes').textContent = String(minutes).padStart(2, '0');
            document.getElementById('seconds').textContent = String(seconds).padStart(2, '0');
        }
        setInterval(updateCountdown, 1000);
        updateCountdown();

        const addToCartButtons = document.querySelectorAll('.add-to-cart');
        const cartCount = document.querySelector('.cart-count');
        addToCartButtons.forEach(button => {
            button.addEventListener('click', () => {
                const original = button.textContent;
                button.textContent = 'Added ✓';
                button.style.backgroundColor = 'var(--success)';
                button.style.color = '#fff';
                button.style.borderColor = 'var(--success)';
                const currentCount = parseInt(cartCount.textContent);
                cartCount.textContent = currentCount + 1;
                setTimeout(() => {
                    button.textContent = original;
                    button.style.backgroundColor = '';
                    button.style.color = '';
                    button.style.borderColor = '';
                }, 1000);
            });
        });

        const testimonialSlider = document.querySelector('.testimonial-slider');
        let isDown = false, startX, scrollLeft;
        testimonialSlider.addEventListener('mousedown', (e) => {
            isDown = true;
            startX = e.pageX - testimonialSlider.offsetLeft;
            scrollLeft = testimonialSlider.scrollLeft;
        });
        testimonialSlider.addEventListener('mouseleave', () => isDown = false);
        testimonialSlider.addEventListener('mouseup', () => isDown = false);
        testimonialSlider.addEventListener('mousemove', (e) => {
            if (!isDown) return;
            e.preventDefault();
            const x = e.pageX - testimonialSlider.offsetLeft;
            const walk = (x - startX) * 2;
            testimonialSlider.scrollLeft = scrollLeft - walk;
        });
    </script>
</body>
</html>
