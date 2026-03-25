<%@ page import="javax.servlet.http.HttpSession" %>
<%
    HttpSession s = request.getSession(false);
    if(s == null || s.getAttribute("username") == null){
        response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
        return;
    }
    String username = (String) s.getAttribute("username");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Vehicle Showroom Dashboard</title>
    <link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/style.css">
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to right, #fbc2eb, #a6c1ee);
            margin:0;
            padding:0;
        }
        .header {
            background:#2c3e50;
            color:white;
            padding:25px;
            text-align:center;
            font-size:28px;
            text-shadow:1px 1px 2px #000;
        }
        .container {
            display:flex;
            justify-content:center;
            align-items:center;
            flex-wrap:wrap;
            margin-top:50px;
        }
        .card {
            background:white; 
            width:220px; 
            height:140px; 
            margin:25px; 
            border-radius:15px; 
            box-shadow:0 0 15px rgba(0,0,0,0.2); 
            text-align:center;
            padding-top:30px;
            font-size:20px;
            text-decoration:none;
            color:#2c3e50;
            transition:0.3s;
        }
        .card:hover { 
            box-shadow:0 0 25px rgba(52, 152, 219,0.7); 
            transform:scale(1.05);
        }
        .card a {
            display:block;
            margin-top:15px;
            text-decoration:none;
            color:#fff;
            background-color:#3498db;
            padding:8px 15px;
            border-radius:8px;
            transition:0.3s;
        }
        .card a:hover { background-color:#2980b9; }
        .logout {
            position:absolute;
            top:20px;
            right:20px;
            background:#e74c3c;
            color:white;
            padding:10px 20px;
            border-radius:8px;
            text-decoration:none;
            font-weight:bold;
            transition:0.3s;
        }
        .logout:hover { background:#c0392b; }
    </style>
</head>
<body>

<div class="header">Welcome, <%= username %>!</div>
<a href="<%=request.getContextPath()%>/logout" class="logout">Logout</a>

<div class="container">
    <div class="card">
        Customers
        <a href="<%=request.getContextPath()%>/jsp/viewCustomer.jsp">View Customers</a>
    </div>

    <div class="card">
        Vehicles
        <a href="<%=request.getContextPath()%>/jsp/vehicle.jsp">View Vehicles</a>
    </div>

    <div class="card">
        Sales
        <a href="<%=request.getContextPath()%>/jsp/sales.jsp">View Sales</a>
        <a href="<%=request.getContextPath()%>/jsp/salesGraph.jsp">
View Sales Graph
</a>
    </div>
</div>

</body>
</html>