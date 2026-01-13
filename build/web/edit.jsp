<%-- 
    Document   : edit
    Created on : 6 Jan 2026
    Author     : gamed
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Service Record</title>

    <style>
        *{
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body{
            min-height: 100vh;
            background: linear-gradient(135deg, #283048, #859398);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .edit-container{
            background: #ffffff;
            width: 450px;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 15px 30px rgba(0,0,0,0.3);
        }

        .edit-container h2{
            text-align: center;
            color: #2c3e50;
            margin-bottom: 5px;
        }

        .subtitle{
            text-align: center;
            font-size: 13px;
            margin-bottom: 20px;
            color: #666;
        }

        .edit-form{
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
        }

        .form-group{
            display: flex;
            flex-direction: column;
        }

        .form-group label{
            font-size: 13px;
            margin-bottom: 4px;
            color: #333;
        }

        .form-group input,
        .form-group select{
            padding: 8px;
            border-radius: 5px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        .form-group input[readonly]{
            background-color: #f2f2f2;
            color: #777;
            cursor: not-allowed;
        }

        .form-group:nth-child(6),
        .form-group:nth-child(7),
        .form-group:nth-child(8){
            grid-column: span 2;
        }

        .btn-group{
            grid-column: span 2;
            display: flex;
            justify-content: space-between;
            margin-top: 10px;
        }

        button{
            padding: 10px 25px;
            background-color: #27ae60;
            border: none;
            color: white;
            font-size: 15px;
            border-radius: 5px;
            cursor: pointer;
        }

        .cancel{
            text-decoration: none;
            color: #c0392b;
            font-size: 15px;
            font-weight: bold;
        }

        #delivery-section{
            grid-column: span 2;
        }
    </style>

    <script>
        function toggleDeliveryDate() {
            var status = document.getElementById("status").value;
            var d = document.getElementById("delivery-section");
            d.style.display = (status === "Completed") ? "block" : "none";
        }
    </script>
</head>

<body onload="toggleDeliveryDate()">

<%
    int serviceId = Integer.parseInt(request.getParameter("service_id"));

    String customer="", phone="", category="", changed="", status="";
    double price = 0;
    Date givenDate=null, deliveryDate=null;

    // LOAD DATA
    try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/Karthi_service_shop",
            "root",
            "Karthivickey__9952"
        );

        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM service_records WHERE service_id=?"
        );
        ps.setInt(1, serviceId);
        ResultSet rs = ps.executeQuery();

        if(rs.next()){
            customer = rs.getString("customer_name");
            phone = rs.getString("phone");
            category = rs.getString("category");
            changed = rs.getString("changed_parts");
            price = rs.getDouble("price");
            status = rs.getString("status");
            givenDate = rs.getDate("given_date");
            deliveryDate = rs.getDate("delivery_date");
        }
        con.close();
    }catch(Exception e){
        out.println(e);
    }
%>

<div class="edit-container">
    <h2>Edit Service Details</h2>
    <p class="subtitle">Only editable fields can be modified</p>

    <form class="edit-form" method="post">

        <input type="hidden" name="service_id" value="<%= serviceId %>">

        <div class="form-group">
            <label>Customer Name</label>
            <input type="text" value="<%= customer %>" readonly>
        </div>

        <div class="form-group">
            <label>Phone Number</label>
            <input type="text" value="<%= phone %>" readonly>
        </div>

        <div class="form-group">
            <label>Category</label>
            <input type="text" value="<%= category %>" readonly>
        </div>

        <div class="form-group">
            <label>Given Date</label>
            <input type="text" value="<%= givenDate %>" readonly>
        </div>

        <div class="form-group">
            <label>Changed Parts</label>
            <input type="text" name="changed_parts" placeholder="part"  required>
        </div>

        <div class="form-group">
            <label>Price (₹)</label>
            <input type="number" name="price" placeholder="0"  required>
        </div>

        <div class="form-group">
            <label>Status</label>
            <select id="status" name="status" onchange="toggleDeliveryDate()">
                <option <%= "Pending".equals(status)?"selected":"" %>>Pending</option>
                <option <%= "Completed".equals(status)?"selected":"" %>>Completed</option>
            </select>
        </div>

        <div class="form-group" id="delivery-section">
            <label>Delivery Date</label>
            <input type="date" name="delivery_date"
                   value="<%= deliveryDate!=null?deliveryDate:"" %>">
        </div>

        <div class="btn-group">
            <button type="submit">Update</button>
            <a href="view.jsp" class="cancel">Cancel</a>
        </div>
    </form>
</div>

<%
    // UPDATE PROCESS
    if("POST".equalsIgnoreCase(request.getMethod())){
        try{
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/Karthi_service_shop",
                "root",
                "Karthivickey__9952"
            );

            PreparedStatement ps = con.prepareStatement(
                "UPDATE service_records SET changed_parts=?, price=?, status=?, delivery_date=? WHERE service_id=?"
            );

            ps.setString(1, request.getParameter("changed_parts"));
            ps.setDouble(2, Double.parseDouble(request.getParameter("price")));
            ps.setString(3, request.getParameter("status"));

            String d = request.getParameter("delivery_date");
            if(d==null || d.isEmpty()){
                ps.setNull(4, Types.DATE);
            } else {
                ps.setDate(4, Date.valueOf(d));
            }

            ps.setInt(5, Integer.parseInt(request.getParameter("service_id")));
            ps.executeUpdate();
            con.close();

            response.sendRedirect("view.jsp");
        }catch(Exception e){
            out.println(e);
        }
    }
%>

</body>
</html>
