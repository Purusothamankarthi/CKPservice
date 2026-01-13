<%-- 
    Document   : stockView
    Created on : 6 Jan 2026
    Author     : gamed
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Stock View</title>

    <style>
        *{
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body{
            min-height: 100vh;
            background: linear-gradient(135deg, #1f4037, #99f2c8);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .stock-view-container{
            background: #ffffff;
            width: 80%;
            max-width: 900px;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 15px 30px rgba(0,0,0,0.3);
        }

        h2{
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

        table{
            width: 100%;
            border-collapse: collapse;
        }

        thead{
            background-color: #2c3e50;
            color: white;
        }

        th, td{
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #ddd;
            font-size: 14px;
        }

        tbody tr:hover{
            background-color: #f2f2f2;
        }

        .back{
            display: inline-block;
            margin-top: 20px;
            text-decoration: none;
            color: #c0392b;
            font-weight: bold;
        }
    </style>
</head>

<body>

<div class="stock-view-container">
    <h2>Stock View</h2>
    <p class="subtitle">Available machine stock details</p>

    <table>
        <thead>
            <tr>
                <th>S.No</th>
                <th>Machine Name</th>
                <th>Model</th>
                <th>Count</th>
                <th>Price (₹)</th>
            </tr>
        </thead>

        <tbody>
        <%
            int i = 1;
            try{
                Class.forName("com.mysql.cj.jdbc.Driver");

                Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/karthi_service_shop",
                    "root",
                    "Karthivickey__9952"
                );

                String sql =
                "SELECT machine_name, model, price, COUNT(*) AS qty " +
                "FROM sales GROUP BY model, machine_name, price";

                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery();

                while(rs.next()){
        %>
            <tr>
                <td><%= i++ %></td>
                <td><%= rs.getString("machine_name") %></td>
                <td><%= rs.getString("model") %></td>
                <td><%= rs.getInt("qty") %></td>
                <td><%= rs.getBigDecimal("price") %></td>
            </tr>
        <%
                }
                con.close();
            }catch(Exception e){
                out.println("<tr><td colspan='5' style='color:red'>" + e + "</td></tr>");
            }
        %>
        </tbody>
    </table>

    <a href="dashboard.jsp" class="back">← Back to Dashboard</a>
</div>

</body>
</html>
