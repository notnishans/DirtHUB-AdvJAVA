<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dirt Hub - Home</title>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;600;800&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0; padding: 0; box-sizing: border-box;
        }
        body {
            font-family: 'Montserrat', sans-serif;
            background: url('images/home.jpg') no-repeat center center fixed;
            background-size: cover;
            color: #fff;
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

        main {
            min-height: 90vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background-color: rgba(0, 0, 0, 0.65);
            padding: 40px 20px;
        }

        .hero-centered {
            text-align: center;
        }

        .text-section-centered h1 {
            font-size: 64px;
            color: #f4b400;
            margin-bottom: 30px;
            font-weight: 800;
        }

        .text-section-centered p {
            font-size: 28px;
            font-weight: 400;
            line-height: 2;
            max-width: 800px;
            margin: 0 auto 40px;
        }

        .buttons {
            display: flex;
            justify-content: center;
            gap: 20px;
        }

        .buttons button {
            padding: 14px 32px;
            background-color: transparent;
            color: #f4b400;
            border: 2px solid #f4b400;
            font-weight: 600;
            font-size: 18px;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .buttons button:hover {
            background-color: #f4b400;
            color: #000;
            box-shadow: 0 0 12px #f4b400;
        }

        @media (max-width: 768px) {
            header {
                flex-direction: column;
                align-items: flex-start;
                gap: 10px;
            }
            nav {
                flex-wrap: wrap;
                gap: 15px;
            }
            .text-section-centered h1 {
                font-size: 42px;
            }
            .text-section-centered p {
                font-size: 20px;
            }
            .buttons button {
                font-size: 16px;
                padding: 10px 20px;
            }
        }
    </style>
</head>
<body>

<header>
    <div><strong>Dirt Hub</strong></div>
    <nav>
        <a href="index.jsp">Home</a>
        <a href="productlist.jsp">Our Product</a>
        <a href="blog.jsp">Blog</a>
        
    </nav>
    <div class="header-icons">
        <a href="login.jsp">👤 Log out</a>
        <a href="cart.jsp">Bookings</a>
        <form style="display:inline;">
            <input type="text" placeholder="Search..." />
        </form>
    </div>
</header>

<main>
    <section class="hero-centered">
        <div class="text-section-centered">
            <h1>Welcome to Dirt Hub Nepal</h1>
            <p>
                Your Gateway to Off-Road Adventure Starts Here! From Dirt to Destination — Rent the Ride, Own the Experience .Unleash the Trail — Power Your Journey with Dirt Hub Rentals!
            </p>
            <div class="buttons">
                <form action="AboutUS.jsp"><button type="submit">About Us</button></form>
                <form action="contact.jsp"><button type="submit">Contact Us</button></form>
            </div>
        </div>
    </section>
</main>

</body>
</html>