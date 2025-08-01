<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Special Liquor Offers</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
     <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to right, #f8f9fc, #e0eafc);
            margin: 0;
            padding: 20px;
            color: #2d3436;
        }
        .container {
            max-width: 1200px;
            margin: auto;
        }
        .title {
            text-align: center;
            margin-bottom: 30px;
        }
        .title h2 {
            font-size: 2.5em;
            color: #34495e;
        }
        .title p {
            font-size: 1.1em;
            color: #7f8c8d;
            margin-top: -10px;
        }
        .controls {
            display: flex;
            justify-content: flex-start;
            align-items: center;
            flex-wrap: wrap;
            gap: 10px;
            margin-bottom: 30px;
        }
        .controls input[type="text"],
        .controls select {
            padding: 10px;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 14px;
        }
        .controls button {
            padding: 10px 15px;
            border-radius: 6px;
            background-color: #00b894;
            color: white;
            border: none;
            cursor: pointer;
        }
        .products {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 25px;
        }
        .card {
            background: #fff;
            border-radius: 16px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
            padding: 20px;
            position: relative;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        .card:hover {
            transform: translateY(-10px);
            box-shadow: 0 12px 25px rgba(0,0,0,0.15);
        }
        .card img {
            width: 100%;
            height: 200px;
            object-fit: cover;
            border-radius: 12px;
        }
        .label {
            background: linear-gradient(135deg, #00b894, #55efc4);
            color: white;
            padding: 4px 10px;
            font-size: 12px;
            position: absolute;
            top: 15px;
            left: 15px;
            border-radius: 4px;
            font-weight: 600;
        }
        .favorite {
            position: absolute;
            top: 15px;
            right: 15px;
            color: #e74c3c;
            font-size: 18px;
            cursor: pointer;
        }
        .name {
            font-size: 1.2em;
            margin-top: 15px;
            font-weight: 600;
        }
        .rating {
            color: #f1c40f;
            font-size: 1.1em;
            margin: 5px 0;
        }
        .price-old {
            text-decoration: line-through;
            color: #bdc3c7;
            font-size: 14px;
        }
        .price-discount {
            color: #e74c3c;
            font-weight: bold;
            font-size: 16px;
        }
        .add-to-bag {
            margin-top: 12px;
            padding: 12px;
            background: linear-gradient(135deg, #00b894, #00cec9);
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: bold;
            cursor: pointer;
            width: 100%;
            transition: background 0.3s ease;
        }
        .add-to-bag:hover {
            background: linear-gradient(135deg, #00cec9, #00b894);
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
        <a class="navbar-brand" href="index.jsp">Liquor Haven</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
            <ul class="navbar-nav">
                <li class="nav-item">
                    <a class="nav-link active" aria-current="page" href="index.jsp">Home</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="productpage.jsp">Products</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="cart.jsp">Cart</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="about.jsp">About Us</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="contact.jsp">Contact</a>
                </li>
                

            </ul>
        </div>
    </div>
</nav>
<div class="container">
    <div class="title">
        <h2>Special Liquors of Store</h2>
        <p>"Premium pours. Savage prices. This deal won’t wait—neither should you."</p>
    </div>

    <div class="controls">
        <form method="get" action="products" style="display: flex; flex-wrap: wrap; gap: 10px;">
            <input type="text" name="query" placeholder="Search for a product..." value="${query != null ? query : ''}" />
            <select name="category">
                <option value="">All Categories</option>
                <option value="Whisky" ${category == 'Whisky' ? 'selected' : ''}>Whisky</option>
                <option value="Rum" ${category == 'Rum' ? 'selected' : ''}>Rum</option>
                <option value="Wine" ${category == 'Wine' ? 'selected' : ''}>Wine</option>
                <option value="Beer" ${category == 'Beer' ? 'selected' : ''}>Beer</option>
            </select>
            <button type="submit">Search</button>
        </form>
    </div>

    <c:choose>
        <c:when test="${empty products}">
            <p style="font-size: 1.2em; color: #e74c3c; text-align: center;">Product not available</p>
        </c:when>
        <c:otherwise>
            <div class="products">
                <c:forEach var="product" items="${products}">
                    <div class="card">
                        <c:if test="${not empty product.label}">
                            <div class="label">${product.label}</div>
                        </c:if>

                        <div class="favorite"><i class="fas fa-heart"></i></div>

                        <img src="${pageContext.request.contextPath}/${product.image}" alt="${product.name}" />
                        <div class="name">${product.name}</div>
                        <div class="rating">★★★★★</div>

                        <c:choose>
                            <c:when test="${product.discountPrice < product.originalPrice}">
                                <div class="price">
                                    <span class="price-old">NPR ${product.originalPrice}</span><br>
                                    
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="price">NPR ${product.originalPrice}</div>
                            </c:otherwise>
                        </c:choose>

                        <button class="add-to-bag">ADD TO CART</button>
                    </div>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>
</div>
<!-- Footer -->
<footer>
    <div class="container">
        <p>&copy; 2025 Liquor Haven. All rights reserved.</p>
        <p>
            <a href="privacy.jsp">Privacy Policy</a> |
            <a href="terms.jsp">Terms of Service</a>
        </p>
    </div>
</footer>

</body>
</html>