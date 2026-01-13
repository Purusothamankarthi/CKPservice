<%-- 
    Document   : dashboard
    Created on : 6 Jan 2026
    Author     : gamed
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Service Shop Dashboard</title>

    <style>
        *{
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body{
            height: 100vh;
            background: linear-gradient(135deg, #232526, #414345);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .dashboard{
            background: #ffffff;
            width: 90%;
            max-width: 1100px;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 15px 30px rgba(0,0,0,0.3);
            text-align: center;
        }

        .dashboard h2{
            color: #2c3e50;
            margin-bottom: 5px;
        }

        .subtitle{
            font-size: 14px;
            margin-bottom: 30px;
            color: #666;
        }

        .card-container{
            display: flex;
            justify-content: center;
            gap: 25px;
            flex-wrap: wrap;
            margin-bottom: 30px;
        }

        .card{
            width: 220px;
            padding: 25px;
            background-color: #f4f6f8;
            border-radius: 10px;
            text-decoration: none;
            color: #2c3e50;
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
            transition: transform 0.2s, box-shadow 0.2s;
        }

        .card:hover{
            transform: translateY(-5px);
            box-shadow: 0 12px 25px rgba(0,0,0,0.25);
        }

        .card h3{
            margin-bottom: 10px;
        }

        .card p{
            font-size: 14px;
            color: #555;
        }

        .logout{
            display: inline-block;
            text-decoration: none;
            color: #c0392b;
            font-size: 15px;
            font-weight: bold;
        }

        .logout:hover{
            color: #922b21;
        }
    </style>
</head>

<body>

<div class="dashboard">
    <h2>Service Shop Dashboard</h2>
    <p class="subtitle">Manage service, stock and sales</p>

    <div class="card-container">

        <a href="create.jsp" class="card">
            <h3>Create</h3>
            <p>Add new customer service</p>
        </a>

        <a href="view.jsp" class="card">
            <h3>View</h3>
            <p>View service records</p>
        </a>

        <a href="edit.jsp" class="card">
            <h3>Edit</h3>
            <p>Edit service details</p>
        </a>

        <a href="stock.jsp" class="card">
            <h3>Stock & Sale</h3>
            <p>Add new machines</p>
        </a>

        <a href="stockView.jsp" class="card">
            <h3>Stock View</h3>
            <p>View available machine stock</p>
        </a>

        <!-- ✅ NEW SELL PRODUCT CARD -->
        <a href="sellProduct.jsp" class="card">
            <h3>Sell Product</h3>
            <p>Remove sold product from stock</p>
        </a>

    </div>

    <a href="index.jsp" class="logout">Logout</a>
</div>

</body>
</html>
