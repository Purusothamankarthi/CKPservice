<%-- 
    Document   : index
    Created on : 6 Jan 2026
    Author     : gamed
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>CKP Shop Login</title>

    <style>
        *{
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body{
            height: 100vh;
            background: linear-gradient(135deg, #2c3e50, #3498db);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .login-box{
            background: #ffffff;
            width: 350px;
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
            background-color: #3498db;
            border: none;
            color: white;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
        }

        .register,.forgot{
            text-decoration: none;
            color: black;
            display: block;
            text-align: center;
            margin-top: 10px;
        }

        .register:hover,.forgot:hover{
            color: #3498db;
        }

        .error{
            color: red;
            text-align: center;
            margin-bottom: 10px;
            font-size: 14px;
        }
    </style>
</head>

<body>

<div class="login-box">
    <h2>CKP Shop Login</h2>
    <p class="subtitle">Manage customer service details</p>

    <!-- ERROR MESSAGE -->
    <%
        String error = request.getParameter("error");
        if(error != null){
    %>
        <div class="error">Invalid Username or Password</div>
    <% } %>

    <form method="post">
        <label>Username</label>
        <input type="text" name="username" required>

        <label>Password</label>
        <input type="password" name="password" required>

        <button type="submit">Login</button>
    </form>

    <a href="register.jsp" class="register">Are you new? Register</a>
    <a href="forgot.jsp" class="forgot">Forgot password?</a>

    <%
        if("POST".equalsIgnoreCase(request.getMethod())){
            String username = request.getParameter("username");
            String password = request.getParameter("password");

            try{
                Class.forName("com.mysql.cj.jdbc.Driver");

                Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/Karthi_service_shop",
                    "root",
                    "Karthivickey__9952"
                );

                String sql = "SELECT * FROM users WHERE username=? AND password=?";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, username);
                ps.setString(2, password);

                ResultSet rs = ps.executeQuery();

                if(rs.next()){
                    session.setAttribute("username", username);
                    response.sendRedirect("dashboard.jsp");
                } else {
                    response.sendRedirect("index.jsp?error=1");
                }

                con.close();
            }
            catch(Exception e){
                out.println(e);
            }
        }
    %>

</div>

</body>
</html>
