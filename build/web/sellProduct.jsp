<%-- 
    Document   : sellProduct
    Created on : 6 Jan 2026, 6:42:42 pm
    Author     : gamed
--%>
<%-- 
    Document   : sellProduct
    Purpose    : Remove one sold product from stock
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html>
<head>
    <title>Sell Product</title>

    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:Arial, sans-serif;
        }

        body{
            height:100vh;
            background:linear-gradient(135deg,#232526,#414345);
            display:flex;
            justify-content:center;
            align-items:center;
        }

        .sell-box{
            background:#fff;
            width:350px;
            padding:30px;
            border-radius:10px;
            box-shadow:0 15px 30px rgba(0,0,0,0.3);
        }

        h2{
            text-align:center;
            margin-bottom:20px;
        }

        label{
            font-size:14px;
        }

        input{
            width:100%;
            padding:10px;
            margin:10px 0 15px;
            border:1px solid #ccc;
            border-radius:5px;
        }

        button{
            width:100%;
            padding:10px;
            background:#c0392b;
            color:white;
            border:none;
            border-radius:5px;
            cursor:pointer;
            font-size:16px;
        }

        .back{
            display:block;
            text-align:center;
            margin-top:15px;
            text-decoration:none;
            color:#2c3e50;
            font-weight:bold;
        }
    </style>
</head>
<body>

<div class="sell-box">
    <h2>Sell Product</h2>

    <form method="post">
        <label>Enter Model</label>
        <input type="text" name="model" placeholder="Eg: WMX2025" required>

        <button type="submit">Sell</button>
    </form>

    <a href="stockView.jsp" class="back">← Back</a>
</div>

<%
if("POST".equalsIgnoreCase(request.getMethod())){
    String model = request.getParameter("model");

    try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/karthi_service_shop",
            "root",
            "Karthivickey__9952"
        );

        // DELETE ONLY ONE ITEM (IMPORTANT)
        String sql =
        "DELETE FROM sales WHERE model = ? LIMIT 1";

        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, model);

        int rows = ps.executeUpdate();
        con.close();

        if(rows > 0){
            response.sendRedirect("stockView.jsp");
        }else{
            out.println("<p style='color:red;text-align:center'>No stock found for this model</p>");
        }

    }catch(Exception e){
        out.println("<p style='color:red;text-align:center'>" + e + "</p>");
    }
}
%>

</body>
</html>
