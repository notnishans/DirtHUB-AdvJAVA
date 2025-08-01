<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>My Booking - Dirt HUB</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      margin: 0;
      padding: 0;
      background: #f8f8f8;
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
    .container {
      padding: 30px;
      max-width: 1000px;
      margin: auto;
      background: #fff;
    }
    .cart-item {
      display: flex;
      border-bottom: 1px solid #ccc;
      padding: 20px 0;
      align-items: center;
    }
    .cart-item img {
      width: 120px;
      height: auto;
      margin-right: 20px;
    }
    .cart-info {
      flex: 1;
    }
    .cart-actions {
      display: flex;
      flex-direction: column;
      align-items: flex-end;
    }
    .summary {
      margin-top: 30px;
      border-top: 1px solid #ccc;
      padding-top: 20px;
      text-align: right;
    }
    .promo {
      margin-top: 20px;
    }
    .promo input {
      padding: 8px;
      width: 200px;
    }
    .promo button {
      padding: 8px 12px;
      background: #3b1e08;
      color: #fff;
      border: none;
      cursor: pointer;
    }
    .note {
      color: red;
      margin-top: 10px;
    }
  </style>
</head>
<body>
<header>
    <div><strong>Dirt HUB</strong></div>
    <nav>
        <a href="index.jsp">Home</a>
        <a href="productlist.jsp">Our Product</a>
        <a href="blog.jsp">Blog</a>
        
    </nav>
   
</header>


  <div class="container">
    <h2> My Bookings</h2>
    <div class="cart-item">
      <img src="Image/1corona.jpg" alt="Dirt HUB" />
      <div class="cart-info">
        <h3> Honda CRF450R</h3>
        <p>449cc liquid-cooled single-cylinder four-stroke<br>In Stock</p>
        <p>Price: $4999.99</p>
        <label>Quantity:
          <select>
            <option>1</option>
            <option>2</option>
            <option>3</option>
          </select>
        </label>
      </div>
      <div class="cart-actions">
        <p><strong>Total: $4999.99</strong></p>
        <button>Edit</button>
        <button>Remove</button>
      </div>
    </div>

    <div class="promo">
      <input type="text" placeholder="Enter Promo Code" />
      <button>Apply</button>
    </div>

    <div class="summary">
      <p>Shipping: TBD</p>
      <p>Discount: $0</p>
      <p>Tax: TBD</p>
      <h3>Estimated Total: $4999.99</h3>
      <p class="note">You're $20.01 away from free shipping!</p>
    </div>
  </div>

</body>
</html>