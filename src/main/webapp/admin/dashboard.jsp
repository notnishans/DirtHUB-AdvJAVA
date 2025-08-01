<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Dirt Hub Admin Dashboard</title>
            <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
            <style>
                :root {
                    --sidebar-bg: #232946;
                    --sidebar-active: #eebf63;
                    --sidebar-text: #fff;
                    --primary: #eebf63;
                    --accent: #e45858;
                    --card-bg: #fff;
                    --card-shadow: 0 2px 10px rgba(0, 0, 0, 0.07);
                    --main-bg: #f4f6fb;
                    --text: #232946;
                }

                body {
                    margin: 0;
                    font-family: 'Poppins', sans-serif;
                    background: var(--main-bg);
                    color: var(--text);
                }

                .admin-layout {
                    display: flex;
                    min-height: 100vh;
                }

                .sidebar {
                    width: 250px;
                    background: var(--sidebar-bg);
                    color: var(--sidebar-text);
                    display: flex;
                    flex-direction: column;
                    padding: 0;
                }

                .sidebar .logo {
                    display: flex;
                    align-items: center;
                    padding: 2rem 1.5rem 1rem 1.5rem;
                    font-size: 1.5rem;
                    font-weight: 700;
                    letter-spacing: 1px;
                    color: var(--primary);
                }

                .sidebar .logo i {
                    margin-right: 0.7rem;
                    font-size: 2rem;
                }

                .sidebar nav {
                    flex: 1;
                }

                .sidebar nav ul {
                    list-style: none;
                    padding: 0;
                    margin: 0;
                }

                .sidebar nav ul li {
                    margin: 0.5rem 0;
                }

                .sidebar nav ul li a {
                    display: flex;
                    align-items: center;
                    color: var(--sidebar-text);
                    text-decoration: none;
                    padding: 0.9rem 2rem;
                    font-size: 1.05rem;
                    transition: background 0.2s, color 0.2s;
                }

                .sidebar nav ul li a.active,
                .sidebar nav ul li a:hover {
                    background: var(--sidebar-active);
                    color: var(--sidebar-bg);
                    border-radius: 0 20px 20px 0;
                }

                .sidebar nav ul li a i {
                    margin-right: 1rem;
                    font-size: 1.2rem;
                }

                .sidebar .profile {
                    padding: 1.5rem 2rem;
                    border-top: 1px solid #2d3250;
                    display: flex;
                    align-items: center;
                }

                .sidebar .profile img {
                    width: 40px;
                    height: 40px;
                    border-radius: 50%;
                    margin-right: 1rem;
                }

                .sidebar .profile .info {
                    flex: 1;
                }

                .sidebar .profile .info .name {
                    font-weight: 600;
                    font-size: 1rem;
                }

                .sidebar .profile .info .role {
                    font-size: 0.9rem;
                    color: #bfc9e0;
                }

                .main {
                    flex: 1;
                    display: flex;
                    flex-direction: column;
                }

                .topbar {
                    background: #fff;
                    padding: 1rem 2rem;
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
                }

                .topbar .left {
                    display: flex;
                    align-items: center;
                }

                .topbar .left .menu-btn {
                    font-size: 1.5rem;
                    color: var(--sidebar-bg);
                    margin-right: 1.5rem;
                    cursor: pointer;
                    display: none;
                }

                .topbar .left .title {
                    font-size: 1.3rem;
                    font-weight: 600;
                    color: var(--sidebar-bg);
                }

                .topbar .right {
                    display: flex;
                    align-items: center;
                    gap: 1.5rem;
                }

                .topbar .right .icon-btn {
                    background: none;
                    border: none;
                    color: var(--sidebar-bg);
                    font-size: 1.3rem;
                    position: relative;
                    cursor: pointer;
                }

                .topbar .right .icon-btn .badge {
                    position: absolute;
                    top: -7px;
                    right: -7px;
                    background: var(--accent);
                    color: #fff;
                    font-size: 0.7rem;
                    border-radius: 50%;
                    padding: 2px 6px;
                }

                .topbar .right .profile-img {
                    width: 36px;
                    height: 36px;
                    border-radius: 50%;
                    object-fit: cover;
                    border: 2px solid var(--primary);
                }

                .dashboard-content {
                    padding: 2rem;
                }

                .dashboard-cards {
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
                    gap: 2rem;
                    margin-bottom: 2rem;
                }

                .dashboard-card {
                    background: var(--card-bg);
                    border-radius: 12px;
                    box-shadow: var(--card-shadow);
                    padding: 2rem 1.5rem;
                    display: flex;
                    flex-direction: column;
                    align-items: flex-start;
                    gap: 0.7rem;
                }

                .dashboard-card .icon {
                    font-size: 2.2rem;
                    color: var(--primary);
                    margin-bottom: 0.5rem;
                }

                .dashboard-card .value {
                    font-size: 2rem;
                    font-weight: 700;
                }

                .dashboard-card .label {
                    color: #888;
                    font-size: 1.1rem;
                }

                .dashboard-card .trend {
                    font-size: 0.95rem;
                    color: var(--accent);
                }

                .dashboard-charts {
                    background: var(--card-bg);
                    border-radius: 12px;
                    box-shadow: var(--card-shadow);
                    padding: 2rem;
                }

                @media (max-width: 900px) {
                    .dashboard-cards {
                        grid-template-columns: 1fr 1fr;
                    }

                    .sidebar {
                        width: 70px;
                    }

                    .sidebar .logo,
                    .sidebar .profile .info {
                        display: none;
                    }

                    .sidebar nav ul li a span {
                        display: none;
                    }
                }

                @media (max-width: 600px) {
                    .dashboard-cards {
                        grid-template-columns: 1fr;
                    }

                    .dashboard-content {
                        padding: 1rem;
                    }

                    .topbar {
                        padding: 1rem;
                    }
                }
            </style>
        </head>

        <body>
            <div class="admin-layout">
                <!-- Sidebar -->
                <aside class="sidebar">
                    <div class="logo">
                        <i class="fas fa-wine-bottle"></i> Dirt Hub
                    </div>
                    <nav>
                        <ul>
                            <li><a href="#" class="active"><i class="fas fa-tachometer-alt"></i>
                                    <span>Dashboard</span></a></li>
                            <li><a href="products.jsp"><i class="fas fa-box"></i> <span>Products</span></a></li>
                            <li><a href="orders.jsp"><i class="fas fa-shopping-cart"></i> <span>Orders</span></a></li>
                            <li><a href="customer.jsp"><i class="fas fa-users"></i> <span>Customers</span></a></li>
                            
                        </ul>
                    </nav>
                    <div class="profile">
                        <img src="https://img.freepik.com/premium-vector/portrait-young-anime-male-student-with-straight-black-hair_684058-1702.jpg" alt="Admin">
                        <div class="info">
                            <div class="name">Admin</div>
                            <div class="role">Manager</div>
                        </div>
                    </div>
                </aside>
                <!-- Main Content -->
                <div class="main">
                    <!-- Top Bar -->
                    <div class="topbar">
                        <div class="left">
                            <span class="menu-btn"><i class="fas fa-bars"></i></span>
                            <span class="title">Dashboard</span>
                        </div>
                        <div class="right">
                            <button class="icon-btn"><i class="fas fa-bell"></i><span class="badge">2</span></button>
                            <button class="icon-btn"><i class="fas fa-envelope"></i><span
                                    class="badge">3</span></button>
                            <img src="https://img.freepik.com/premium-vector/portrait-young-anime-male-student-with-straight-black-hair_684058-1702.jpg" alt="Admin" class="profile-img">
                        </div>
                    </div>
                    <!-- Dashboard Content -->
                    <div class="dashboard-content">
                        <div class="dashboard-cards">
                            <div class="dashboard-card">
                                <span class="icon"><i class="fas fa-wine-bottle"></i></span>
                                <span class="value">13</span>
                                <span class="label">Total Products</span>
                            </div>
                            <div class="dashboard-card">
                                <span class="icon"><i class="fas fa-shopping-cart"></i></span>
                                <span class="value"></span>
                                <span class="label">Orders</span>
                            </div>
                            
                            <div class="dashboard-card">
                                <span class="icon"><i class="fas fa-exclamation-triangle"></i></span>
                                <span class="value">12</span>
                                <span class="label">ToTal Users</span>
                            </div>
                        </div>
                        <div class="dashboard-charts">
                            <h3>Sales Overview</h3>
                            <canvas id="salesChart" height="80"></canvas>
                        </div>
                    </div>
                </div>
            </div>
            <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
            <script>
                // Get monthly sales data from the server
                const monthlySales = ${monthlySales};
                
                // Prepare data for the chart
                const labels = Object.keys(monthlySales);
                const data = Object.values(monthlySales);
                
                // Format month labels
                const formattedLabels = labels.map(month => {
                    const [year, monthNum] = month.split('-');
                    const date = new Date(year, monthNum - 1);
                    return date.toLocaleString('default', { month: 'short' });
                });
                
                // Create the chart
                const cht = document.getElementById('salesChart').getContext('2d');
                new Chart(cht, {
                    type: 'bar',
                    data: {
                        labels: formattedLabels,
                        datasets: [{
                            label: 'Sales',
                            data: data,
                            backgroundColor: 'rgba(238,191,99,0.7)',
                            borderColor: 'rgba(238,191,99,1)',
                            borderWidth: 2,
                            borderRadius: 8
                        }]
                    },
                    options: {
                        responsive: true,
                        plugins: {
                            legend: { display: false },
                            tooltip: {
                                callbacks: {
                                    label: function(context) {
                                        return '$' + context.raw.toFixed(2);
                                    }
                                }
                            }
                        },
                        scales: {
                            y: {
                                beginAtZero: true,
                                ticks: {
                                    callback: function(value) {
                                        return '$' + value;
                                    }
                                }
                            }
                        }
                    }
                });
            </script> 
         
        </body>

        </html>