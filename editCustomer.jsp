<%@ page import="java.sql.*" %>

<%
int id = Integer.parseInt(request.getParameter("id"));

Class.forName("com.mysql.cj.jdbc.Driver");
Connection conn = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/showroom_db","root","swarda22");

PreparedStatement pst = conn.prepareStatement(
"SELECT * FROM customer WHERE customer_id=?");

pst.setInt(1,id);
ResultSet rs = pst.executeQuery();
rs.next();
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Customer</title>

<style>

body{
font-family:Arial;
background:linear-gradient(to right,#74ebd5,#ACB6E5);
}

.container{
width:420px;
margin:auto;
margin-top:80px;
background:white;
padding:30px;
border-radius:10px;
box-shadow:0 0 10px gray;
}

h2{
text-align:center;
color:#2c3e50;
}

input{
width:100%;
padding:10px;
margin:8px 0;
border-radius:5px;
border:1px solid #ccc;
}

button{
width:100%;
padding:10px;
background:#27ae60;
color:white;
border:none;
border-radius:5px;
font-size:16px;
}

</style>

</head>

<body>

<div class="container">

<h2>Edit Customer</h2>

<form action="<%=request.getContextPath()%>/UpdateCustomerServlet" method="post">

<input type="hidden" name="customer_id" value="<%=id%>">

Name  
<input type="text" name="customer_name" value="<%=rs.getString("customer_name")%>">

Phone  
<input type="text" name="phone" value="<%=rs.getString("phone")%>">

Username  
<input type="text" name="username" value="<%=rs.getString("username")%>">

Password  
<input type="password" name="password" value="<%=rs.getString("password")%>">

<button type="submit">Update Customer</button>

</form>

</div>

</body>
</html>