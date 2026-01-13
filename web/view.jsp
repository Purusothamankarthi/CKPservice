<%-- 
    Document   : view
    Created on : 6 Jan 2026
    Author     : gamed
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>View Service Records</title>

    <style>
        *{
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body{
            min-height: 100vh;
            background: linear-gradient(135deg, #1d4350, #a43931);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .view-container{
            background: #ffffff;
            width: 90%;
            max-width: 1000px;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 15px 30px rgba(0,0,0,0.3);
        }

        h2{
            text-align: center;
            color: #2c3e50;
        }

        .subtitle{
            text-align: center;
            font-size: 14px;
            margin-bottom: 15px;
            color: #666;
        }

        .search-box{
            display: flex;
            justify-content: center;
            gap: 10px;
            margin-bottom: 20px;
        }

        .search-box input{
            width: 250px;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        .search-box button{
            padding: 8px 15px;
            background-color: #2c3e50;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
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

        .completed{
            color: #27ae60;
            font-weight: 600;
        }

        .pending{
            color: #e67e22;
            font-weight: 600;
        }

        .edit-link{
            color: #2980b9;
            text-decoration: none;
            font-weight: 600;
        }

        .back{
            display: inline-block;
            margin-top: 20px;
            text-decoration: none;
            color: #2c3e50;
            font-weight: bold;
        }
    </style>
</head>

<body>

<div class="view-container">
    <h2>Service Records</h2>
    <p class="subtitle">Customer service details</p>

    <!-- SEARCH -->
    <form class="search-box" method="get">
        <input type="text" name="search"
               placeholder="Enter Service ID or Phone"
               value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">
        <button type="submit">Search</button>
    </form>

    <table>
        <thead>
            <tr>
                <th>Service ID</th>
                <th>Name</th>
                <th>Phone</th>
                <th>Category</th>
                <th>Changed Parts</th>
                <th>Price (₹)</th>
                <th>Given Date</th>
                <th>Delivery Date</th>
                <th>Status</th>
                <th>Edit</th>
            </tr>
        </thead>

        <tbody>
        <%
            String search = request.getParameter("search");
            boolean hasData = false;   // 🔴 IMPORTANT

            try{
                Class.forName("com.mysql.cj.jdbc.Driver");

                Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/Karthi_service_shop",
                    "root",
                    "Karthivickey__9952"
                );

                PreparedStatement ps;

                if(search != null && !search.trim().isEmpty()){
                    String sql =
                    "SELECT * FROM service_records WHERE service_id = ? OR phone = ? ORDER BY service_id DESC";
                    ps = con.prepareStatement(sql);
                    ps.setString(1, search);
                    ps.setString(2, search);
                } else {
                    ps = con.prepareStatement(
                        "SELECT * FROM service_records ORDER BY service_id DESC"
                    );
                }

                ResultSet rs = ps.executeQuery();

                while(rs.next()){
                    hasData = true;   // 🔴 FOUND DATA
                    String status = rs.getString("status");
        %>
            <tr>
                <td><%= rs.getInt("service_id") %></td>
                <td><%= rs.getString("customer_name") %></td>
                <td><%= rs.getString("phone") %></td>
                <td><%= rs.getString("category") %></td>
                <td><%= rs.getString("changed_parts") %></td>
                <td><%= rs.getBigDecimal("price") %></td>
                <td><%= rs.getDate("given_date") %></td>
                <td><%= rs.getDate("delivery_date") %></td>
                <td class="<%= "Completed".equals(status) ? "completed" : "pending" %>">
                    <%= status %>
                </td>
                <td>
                    <a href="edit.jsp?service_id=<%= rs.getInt("service_id") %>"
                       class="edit-link">Edit</a>
                </td>
            </tr>
        <%
                }

                // 🔴 IF NO RECORDS
                if(!hasData){
        %>
            <tr>
                <td colspan="10" style="color:red;font-weight:bold;">
                    No records found
                </td>
            </tr>
        <%
                }

                con.close();
            }catch(Exception e){
                out.println("<tr><td colspan='10' style='color:red'>" + e + "</td></tr>");
            }
        %>
        </tbody>
    </table>

    <a href="dashboard.jsp" class="back">← Back to Dashboard</a>
</div>

</body>
</html>
