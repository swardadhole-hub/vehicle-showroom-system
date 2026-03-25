<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Vehicle Showroom Login</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        /* Full-screen background image */
        body {
            margin: 0;
            padding: 0;
            height: 100vh;
            font-family: Arial, sans-serif;
            background: url('<%=request.getContextPath()%>/images/showroom.jpg') ;
             background-size: cover;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        /* Login card */
        .login-card {
            background: rgba(255,255,255,0.95);
            padding: 40px 50px;
            border-radius: 15px;
            box-shadow: 0 0 20px rgba(0,0,0,0.3);
            text-align: center;
            width: 350px;
        }

        .login-card h2 {
            margin-bottom: 30px;
            color: #2c3e50;
        }

        input[type="text"], input[type="password"] {
            width: 90%;
            padding: 12px;
            margin: 10px 0;
            border-radius: 8px;
            border: 1px solid #ccc;
            font-size: 16px;
        }

        input[type="submit"] {
            width: 95%;
            padding: 12px;
            margin-top: 20px;
            border: none;
            border-radius: 8px;
            background: #3498db;
            color: white;
            font-size: 16px;
            cursor: pointer;
        }

        input[type="submit"]:hover {
            background: #2980b9;
        }

        .error {
            color: red;
            margin-top: 15px;
        }
    </style>
</head>
<body>

<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Vehicle Showroom Login</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        /* Full-screen background image */
        body {
            margin: 0;
            padding: 0;
            height: 100vh;
            font-family: Arial, sans-serif;
            background: url('<%=request.getContextPath()%>/images/showroom.jpg') ;
             background-size: cover;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        /* Login card */
        .login-card {
            background: rgba(255,255,255,0.95);
            padding: 40px 50px;
            border-radius: 15px;
            box-shadow: 0 0 20px rgba(0,0,0,0.3);
            text-align: center;
            width: 350px;
        }

        .login-card h2 {
            margin-bottom: 30px;
            color: #2c3e50;
        }

        input[type="text"], input[type="password"] {
            width: 90%;
            padding: 12px;
            margin: 10px 0;
            border-radius: 8px;
            border: 1px solid #ccc;
            font-size: 16px;
        }

        input[type="submit"] {
            width: 95%;
            padding: 12px;
            margin-top: 20px;
            border: none;
            border-radius: 8px;
            background: #3498db;
            color: white;
            font-size: 16px;
            cursor: pointer;
        }

        input[type="submit"]:hover {
            background: #2980b9;
        }

        .error {
            color: red;
            margin-top: 15px;
        }
    </style>
</head>
<body>

<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Vehicle Showroom Login</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        /* Full-screen background image */
        body {
            margin: 0;
            padding: 0;
            height: 100vh;
            font-family: Arial, sans-serif;
            background: url('<%=request.getContextPath()%>/images/showroom.jpg') ;
             background-size: cover;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        /* Login card */
        .login-card {
            background: rgba(255,255,255,0.95);
            padding: 40px 50px;
            border-radius: 15px;
            box-shadow: 0 0 20px rgba(0,0,0,0.3);
            text-align: center;
            width: 350px;
        }

        .login-card h2 {
            margin-bottom: 30px;
            color: #2c3e50;
        }

        input[type="text"], input[type="password"] {
            width: 90%;
            padding: 12px;
            margin: 10px 0;
            border-radius: 8px;
            border: 1px solid #ccc;
            font-size: 16px;
        }

        input[type="submit"] {
            width: 95%;
            padding: 12px;
            margin-top: 20px;
            border: none;
            border-radius: 8px;
            background: #3498db;
            color: white;
            font-size: 16px;
            cursor: pointer;
        }

        input[type="submit"]:hover {
            background: #2980b9;
        }

        .error {
            color: red;
            margin-top: 15px;
        }
    </style>
</head>
<body>

<div class="login-card">
    <h2>Vehicle Showroom Login</h2>

    <form action="<%=request.getContextPath()%>/LoginServlet" method="post">
    <label>Username:</label>
    <input type="text" name="username" required><br><br>
    
    <label>Password:</label>
    <input type="password" name="password" required><br><br>
    
    <input type="submit" value="Login">
</form>

    <%-- Show error message if login failed --%>
   <%
     String msg = (String) request.getAttribute("error");
         if(msg != null){
       %>

      <p class="error"><%= msg %></p>

     <%
}
%>
</div>

</body>
</html>

</body>
</html>