<%-- 
    Document   : create
    Created on : 6 Jan 2026
    Author     : gamed
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Service Entry</title>

    <style>
        *{
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body{
            height: 100vh;
            background: linear-gradient(135deg, #1f4037, #99f2c8);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .form-box{
            background: #ffffff;
            width: 380px;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }

        h2{
            text-align: center;
            color: #2c3e50;
        }

        .subtitle{
            text-align: center;
            font-size: 14px;
            margin-bottom: 25px;
            color: #666;
        }

        label{
            font-size: 14px;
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
            background-color: #1f4037;
            border: none;
            color: white;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
        }
    </style>
</head>

<body>

<div class="form-box">
    <h2>Customer Service Entry</h2>
    <p class="subtitle">Enter customer and machine details</p>

    <form method="post">
        <label>Customer Name</label>
        <input type="text" name="customer_name" required>

        <label>Phone Number</label>
        <input type="text" name="phone" required>

        <label>Machine Name</label>
        <input type="text" name="category" required>

        <button type="submit">Submit</button>
    </form>

    <%
        if("POST".equalsIgnoreCase(request.getMethod())){
            String customerName = request.getParameter("customer_name");
            String phone = request.getParameter("phone");
            String category = request.getParameter("category");

            try{
                Class.forName("com.mysql.cj.jdbc.Driver");

                Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/Karthi_service_shop",
                    "root",
                    "Karthivickey__9952"
                );

                String sql = "INSERT INTO service_records " +
                             "(customer_name, phone, category, given_date, status) " +
                             "VALUES (?, ?, ?, CURDATE(), 'Pending')";

                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, customerName);
                ps.setString(2, phone);
                ps.setString(3, category);

                ps.executeUpdate();

                con.close();

                response.sendRedirect("dashboard.jsp");
            }
            catch(Exception e){
                out.println("<p style='color:red'>" + e + "</p>");
            }
        }
    %>

</div>

</body>
</html>
