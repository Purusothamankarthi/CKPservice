<%-- 
    Document   : stock
    Created on : 6 Jan 2026
    Author     : gamed
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Stock & Sales</title>

    <style>
        *{
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body{
            height: 100vh;
            background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .stock-container{
            background: #ffffff;
            width: 420px;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 15px 30px rgba(0,0,0,0.3);
        }

        .stock-container h2{
            text-align: center;
            color: #2c3e50;
            margin-bottom: 5px;
        }

        .subtitle{
            text-align: center;
            font-size: 14px;
            margin-bottom: 25px;
            color: #666;
        }

        label{
            font-size: 14px;
            color: #333;
        }

        input{
            width: 100%;
            padding: 10px;
            margin: 8px 0 15px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        button{
            width: 100%;
            padding: 10px;
            background-color: #2c5364;
            border: none;
            color: white;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
        }

        button:hover{
            background-color: #1f3b4d;
        }

        .back{
            display: block;
            margin-top: 15px;
            text-align: center;
            text-decoration: none;
            color: #c0392b;
            font-weight: bold;
        }
    </style>
</head>

<body>

<div class="stock-container">
    <h2>Stock & Sales</h2>
    <p class="subtitle">Add new machine stock</p>

    <!-- IMPORTANT: method + name attributes -->
    <form method="post">
        <label>Machine Name</label>
        <input type="text" name="machine_name" required>

        <label>Company</label>
        <input type="text" name="company" required>

        <label>Model</label>
        <input type="text" name="model" required>

        <label>Price (₹)</label>
        <input type="number" name="price" required>

        <button type="submit">Add Stock</button>
    </form>

    <a href="dashboard.jsp" class="back">← Back to Dashboard</a>
</div>

<%
/* ===== JDBC INSERT PROCESS ===== */
if ("POST".equalsIgnoreCase(request.getMethod())) {

    String machine = request.getParameter("machine_name");
    String company = request.getParameter("company");
    String model   = request.getParameter("model");
    String price   = request.getParameter("price");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/karthi_service_shop",
            "root",
            "Karthivickey__9952"
        );

        String sql =
            "INSERT INTO sales (machine_name, company, model, price) VALUES (?, ?, ?, ?)";

        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, machine);
        ps.setString(2, company);
        ps.setString(3, model);
        ps.setDouble(4, Double.parseDouble(price));

        ps.executeUpdate();
        con.close();

        response.sendRedirect("stockView.jsp");

    } catch (Exception e) {
        out.println("<p style='color:red'>" + e + "</p>");
    }
}
%>

</body>
</html>
