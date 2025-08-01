<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Contact Us - Dirt HUB</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: url('background.jpg') no-repeat center center fixed;
            background-size: cover;
            color: #fff;
        }

        .overlay {
            background-color: rgba(0, 0, 0, 0.6);
            min-height: 100vh;
            padding-bottom: 40px;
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
        .banner {
            background: rgba(0, 0, 0, 0.6);
            height: 300px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 48px;
            font-style: italic;
            font-weight: bold;
            text-shadow: 2px 2px 8px rgba(0, 0, 0, 0.8);
        }

        .container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            padding: 40px 20px;
            gap: 40px;
        }

        .info, .form {
            flex: 1;
            min-width: 320px;
            max-width: 500px;
            background: rgba(255, 255, 255, 0.1);
            padding: 30px;
            border-radius: 12px;
            backdrop-filter: blur(10px);
        }

        .info h2, .form h2 {
            margin-bottom: 20px;
            color: #ffd700;
        }

        .info p {
            margin: 10px 0;
            font-size: 16px;
        }

        .form form {
            display: flex;
            flex-direction: column;
        }

        .form input, .form textarea {
            width: 100%;
            padding: 12px;
            margin-top: 10px;
            border: none;
            border-radius: 8px;
        }

        .form button {
            margin-top: 20px;
            padding: 12px;
            background: linear-gradient(to right, #ff8c00, #ffb347);
            border: none;
            color: white;
            font-weight: bold;
            border-radius: 25px;
            cursor: pointer;
            transition: background 0.3s ease;
        }

        .form button:hover {
            background: linear-gradient(to right, #ffb347, #ff8c00);
        }

        .map {
            width: 100%;
            height: 300px;
            margin-top: 40px;
            border: none;
        }
    </style>
</head>

<body>
<header>
    <div><strong>Dirt HUB</strong></div>
    <nav>
        <a href="index.jsp">Home</a>
        <a href="product.jsp">Our Product</a>
        <a href="blog.jsp">Blog</a>
        
    </nav>
    <div class="header-icons">
        <a href="login.jsp">👤 Log in</a>
        <a href="cart.jsp">🛒 Cart</a>
        <form style="display:inline;">
            <input type="text" placeholder="Search..." />
        </form>
    </div>
</header>
    <div class="overlay">
        <div class="banner">Contact Us</div>

        <div class="container">
            <div class="info">
                <h2>Meet Us</h2>
                <p>📞 +977-9800000000</p>
                <p>✉️ DirtHUB@example.com</p>
                <p>📍 Lakeside Road, Pokhara, Nepal</p>
            </div>

            <div class="form">
                <h2>Send a Message</h2>
                <form action="sendMessage.jsp" method="post">
                    <input type="text" name="name" placeholder="Name" required />
                    <input type="email" name="email" placeholder="Email" required />
                    <input type="tel" name="phone" placeholder="Phone Number" required />
                    <textarea name="message" placeholder="Message" rows="5" required></textarea>
                    <button type="submit">Send</button>
                </form>
            </div>
        </div>

        <div class="map">
            <iframe 
                src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3532.726161347679!2d83.9713171154161!3d28.209575313215577!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x39959446e6bff5cb%3A0xfefb0909db40177b!2sLakeside%20Pokhara!5e0!3m2!1sen!2snp!4v1662349878940!5m2!1sen!2snp" 
                width="100%" height="100%" allowfullscreen="" loading="lazy">
            </iframe>
        </div>
    </div>
</body>

</html>