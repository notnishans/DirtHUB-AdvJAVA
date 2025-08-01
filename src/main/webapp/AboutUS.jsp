<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>About Us</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Inter', sans-serif;
      background-color: #f8f5f1;
      color: #222;
      line-height: 1.6;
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

    .section {
      padding: 80px 20px;
      max-width: 1200px;
      margin: 0 auto;
    }

    .intro {
      display: flex;
      align-items: center;
      justify-content: space-between;
      flex-wrap: wrap;
    }

    .intro-text {
      flex: 1;
      padding-right: 40px;
    }

    .intro-text h1 {
      font-size: 3rem;
      margin-bottom: 20px;
    }

    .intro-text p {
      font-size: 1.1rem;
      color: #444;
    }

    .intro-img {
      flex: 1;
    }

    .intro-img img {
      width: 100%;
      border-radius: 8px;
    }

    .stats {
      display: flex;
      justify-content: space-between;
      margin-top: 60px;
      flex-wrap: wrap;
      text-align: center;
    }

    .stat {
      flex: 1;
      min-width: 150px;
    }

    .stat h2 {
      font-size: 2rem;
      color: #b03c3c;
    }

    .team {
      background-color: #f1e1d1;
      padding: 80px 20px;
    }

    .team h2 {
      text-align: center;
      margin-bottom: 40px;
      font-size: 2rem;
    }

    .team-members {
      display: flex;
      justify-content: space-around;
      flex-wrap: wrap;
      gap: 30px;
    }

    .team-member {
      text-align: center;
      flex: 1;
      max-width: 200px;
    }

    .team-member img {
      width: 100%;
      border-radius: 10px;
      margin-bottom: 15px;
    }

    .team-member h4 {
      margin: 10px 0 5px;
    }

    .testimonials {
      padding: 80px 20px;
    }

    .testimonials h2 {
      text-align: center;
      margin-bottom: 40px;
    }

    .testimonial-boxes {
      display: flex;
      gap: 20px;
      flex-wrap: wrap;
      justify-content: center;
    }

    .testimonial {
      background-color: #fff;
      border-radius: 12px;
      padding: 20px;
      box-shadow: 0 0 12px rgba(0,0,0,0.05);
      max-width: 300px;
    }

    .testimonial p {
      font-style: italic;
      color: #666;
    }

    .testimonial strong {
      display: block;
      margin-top: 10px;
      color: #222;
    }

    .contact {
      background-color: #d3f0df;
      padding: 60px 20px;
      text-align: center;
      margin-top: 80px;
    }

    .contact h2 {
      font-size: 2rem;
      margin-bottom: 10px;
    }

    .contact p {
      font-size: 1.1rem;
    }

    @media (max-width: 768px) {
      .intro {
        flex-direction: column;
      }

      .intro-text, .intro-img {
        padding: 0;
      }

      .stats {
        flex-direction: column;
        gap: 20px;
      }

      .team-members {
        flex-direction: column;
        align-items: center;
      }
    }
  </style>
</head>
<body>
<header>
    <div><strong>Dirt Hub</strong></div>
    <nav>
        <a href="index.jsp">Home</a>
        <a href="productlist.jsp">Bookings</a>
        <a href="blog.jsp">Blog</a>
        
    </nav>
</header>

  <!-- Hero Section -->
  <section class="section intro">
    <div class="intro-text">
      <h1>Our Story</h1>
      <p>
        The Bandit isn’t just a liquor store — it’s a vibe. We’re on a mission to shake up the ordinary and serve only the boldest, smoothest, and most unforgettable spirits in town. From curated whiskeys to small-batch gins, everything we stock is top-tier. 
        Our goal? To help you celebrate the moments that matter, with drinks that leave a mark.
      </p>
    </div>
    <div class="intro-img">
      <img src="images/okok.jpg" alt="Liquor Store Image">
    </div>
  </section>

  <!-- Stats Section -->
  <section class="section">
    <div class="stats">
      <div class="stat">
        <h2>120%</h2>
        <p>Sales growth year over year — and we’re just getting started.</p>
      </div>
      <div class="stat">
        <h2>80+</h2>
        <p>Exclusive liquor brands sourced locally and globally.</p>
      </div>
      <div class="stat">
        <h2>12 Cities</h2>
        <p>We’re pouring the good stuff in 12 cities (and counting).</p>
      </div>
    </div>
  </section>

  <!-- Team Section -->
  <section class="team">
    <h2>Meet The Team</h2>
    <div class="team-members">
      <div class="team-member">
        <img src="https://via.placeholder.com/200" alt="Team Member">
        <h4>Ujjwal Basnet</h4>
        <p>Founder & Chief Taster</p>
      </div>
      <div class="team-member">
        <img src="https://via.placeholder.com/200" alt="Team Member">
        <h4>Partik Bhandari</h4>
        <p>Brand Director</p>
      </div>
      <div class="team-member">
        <img src="https://via.placeholder.com/200" alt="Team Member">
        <h4>Prabin Bhandari</h4>
        <p>Events & Engagement</p>
      </div>
    </div>
  </section>

  <!-- Testimonials -->
  <section class="testimonials section">
    <h2>What Customers Say</h2>
    <div class="testimonial-boxes">
      <div class="testimonial">
        <p>“Best selection in town. Their whiskey shelf is unreal.”</p>
        <strong>- Sam W.</strong>
      </div>
      <div class="testimonial">
        <p>“The Bandit always feels like a party — even when I’m just grabbing a bottle.”</p>
        <strong>- Rachel D.</strong>
      </div>
      <div class="testimonial">
        <p>“Top-notch customer service and killer rare finds. Love this place.”</p>
        <strong>- Mike L.</strong>
      </div>
    </div>
  </section> 

  <!-- Contact Section -->
  <section class="contact">
    <h2>Get in Touch</h2>
    <p>Have questions or looking for a specific bottle? <br> Hit us up — we’re always down to talk liquor.</p>
  </section>

</body>
</html>