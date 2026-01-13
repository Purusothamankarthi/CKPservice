<%-- 
    Document   : register
    Created on : 6 Jan 2026
    Author     : gamed
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Service Shop Register</title>

    <style>
        *{
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body{
            height: 100vh;
            background: linear-gradient(135deg, #16a085, #2ecc71);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .register-box{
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
            margin-bottom: 20px;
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
            background-color: #16a085;
            border: none;
            color: white;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
        }

        .error{
            color: red;
            text-align: center;
            margin-bottom: 10px;
            font-size: 14px;
        }

        .success{
            color: green;
            text-align: center;
            margin-bottom: 10px;
            font-size: 14px;
        }

        .login-link{
            text-align: center;
            margin-top: 15px;
            font-size: 14px;
        }

        .login-link a{
            color: #16a085;
            text-decoration: none;
        }
    </style>
</head>

<body>

<div class="register-box">
    <h2>Create Account</h2>
    <p class="subtitle">Register your CKP shop account</p>

    <!-- MESSAGE -->
    <%
        String msg = request.getParameter("msg");
        if("success".equals(msg)){
    %>
        <div class="success">Registration successful! Please login.</div>
    <% } %>

    <%
        String error = request.getParameter("error");
        if("password".equals(error)){
    %>
        <div class="error">Passwords do not match</div>
    <% } else if("exists".equals(error)){ %>
        <div class="error">Username already exists</div>
    <% } %>

    <form method="post">
        <label>Username</label>
        <input type="text" name="username" required>

        <label>Password</label>
        <input type="password" name="password" required>

        <label>Confirm Password</label>
        <input type="password" name="confirm" required>

        <button type="submit">Register</button>

        <p class="login-link">
            Already have an account?
            <a href="index.jsp">Login</a>
        </p>
    </form>

    <%
        if("POST".equalsIgnoreCase(request.getMethod())){
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String confirm  = request.getParameter("confirm");

            if(!password.equals(confirm)){
                response.sendRedirect("register.jsp?error=password");
            } else {
                try{
                    Class.forName("com.mysql.cj.jdbc.Driver");

                    Connection con = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/Karthi_service_shop",
                        "root",
                        "Karthivickey__9952"
                    );

                    // Check user exists
                    PreparedStatement check = con.prepareStatement(
                        "SELECT * FROM users WHERE username=?"
                    );
                    check.setString(1, username);
                    ResultSet rs = check.executeQuery();

                    if(rs.next()){
                        response.sendRedirect("register.jsp?error=exists");
                    } else {
                        PreparedStatement ps = con.prepareStatement(
                            "INSERT INTO users(username, password,confirm) VALUES (?,?,?)"
                        );
                        ps.setString(1, username);
                        ps.setString(2, password);
                         ps.setString(3, confirm);
                        ps.executeUpdate();

                        response.sendRedirect("register.jsp?msg=success");
                    }

                    con.close();
                }
                catch(Exception e){
                    out.println(e);
                }
            }
        }
    %>

</div>

</body>
</html>
