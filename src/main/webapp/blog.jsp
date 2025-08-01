<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Liquor Heaven Blog</title>
    <style>
        html, body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #0b0c2a, #1b1447);
            color: #f5f5f5;
            height: 100%;
        }

        body {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }
        header {
            position: sticky;
            top: 0;
            z-index: 100;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 30px 60px;
            background-color: rgba(0, 0, 0, 0.85);
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }
        header div strong {
            font-size: 36px;
            color: #f4b400;
        }
        nav {
            display: flex;
            gap: 35px;
        }
        nav a {
            color: #fff;
            text-decoration: none;
            font-weight: 600;
            font-size: 18px;
            position: relative;
            transition: 0.3s;
        }
        nav a::after {
            content: '';
            position: absolute;
            width: 0%;
            height: 2px;
            bottom: -4px;
            left: 0;
            background-color: #f4b400;
            transition: 0.3s;
        }
        nav a:hover::after {
            width: 100%;
        }
        .header-icons {
            display: flex;
            gap: 20px;
            align-items: center;
        }
        .header-icons a {
            color: #f4b400;
            text-decoration: none;
            font-weight: bold;
            font-size: 16px;
        }
        .header-icons input {
            padding: 6px 12px;
            border-radius: 4px;
            border: none;
            outline: none;
        }
        

  

        .vlog-container {
            max-width: 1200px;
            width: 100%;
            margin: 40px auto;
            padding: 0 20px;
            flex: 1;
        }

        .vlog-title {
            text-align: center;
            font-size: 40px;
            color: #ffd700;
            margin-bottom: 60px;
            font-weight: bold;
            text-shadow: 2px 2px #000;
        }

        .card {
            background-color: rgba(255, 255, 255, 0.05);
            border-radius: 16px;
            margin-bottom: 30px;
            padding: 20px;
            display: flex;
            gap: 20px;
            align-items: center;
            box-shadow: 0 0 10px rgba(255, 215, 0, 0.2);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 0 20px rgba(255, 215, 0, 0.4);
        }

        .card img {
            width: 140px;
            height: 140px;
            border-radius: 12px;
            object-fit: cover;
        }

        .card-content h3 {
            margin: 0;
            font-size: 22px;
            color: #ffd700;
        }

        .card-content p {
            margin: 5px 0 0;
            font-size: 15px;
            color: #e0e0e0;
        }

        footer {
            background-color: #1a1a2e;
            padding: 15px 0;
            text-align: center;
            color: #aaa;
            font-size: 14px;
            border-top: 1px solid #333;
        }
    </style>
</head>
<body>

<header>
     <div><strong>Liquor Heaven</strong></div>
    <nav>
        <a href="index.jsp">Home</a>
        <a href="productpage.jsp">Our Product</a>
        <a href="blog.jsp">Blog</a>
        
    </nav>
</header>

<div class="vlog-container">
    <h2 class="vlog-title">Latest Blog Posts & Tastings</h2>

    <div class="card">
        <img src="images/liq.jpg" alt="Whisky Vlog">
        <div class="card-content">
            <h3>Behind the Bottle: The Art of Whisky Making</h3>
            <p>Explore the ancient craft of whisky distillation and barrel aging. Discover how top distillers create unique flavor profiles from grains, oak, and time.</p>
        </div>
    </div>

    <div class="card">
        <img src="images/liqu.jpg" alt="Rum Vlog">
        <div class="card-content">
            <h3>The Caribbean Spirit: Journey Through Rum</h3>
            <p>From sugarcane to your glass – follow the journey of rum and uncover how the tropics influence every sip with bold flavors and tradition.</p>
        </div>
    </div>

    <div class="card">
        <img src="images/liquo.jpg" alt="Wine Vlog">
        <div class="card-content">
            <h3>Red, White & Rosé: The World of Wine</h3>
            <p>Learn the difference between varietals, regions, and aging methods. Whether you're into bold reds or crisp whites, this is your beginner’s guide to wine.</p>
        </div>
    </div>

</div>

<footer>
    &copy; 2025 Liquor Heaven. All Rights Reserved.
</footer>

</body>
</html>