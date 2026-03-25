<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Customer</title>

<style>

body{
font-family: Arial, sans-serif;
background: linear-gradient(to right,#74ebd5,#9face6);
margin:0;
padding:0;
}

.container{
width:400px;
margin:auto;
margin-top:80px;
background:white;
padding:30px;
border-radius:10px;
box-shadow:0 0 10px gray;
}

h2{
text-align:center;
}

input[type=text], input[type=password]{
width:100%;
padding:10px;
margin:10px 0;
border:1px solid #ccc;
border-radius:5px;
}

input[type=submit]{
width:100%;
padding:10px;
background:#2ecc71;
color:white;
border:none;
border-radius:5px;
font-size:16px;
cursor:pointer;
}

input[type=submit]:hover{
background:#27ae60;
}

.back-btn{
display:block;
text-align:center;
margin-top:15px;
text-decoration:none;
color:white;
background:#3498db;
padding:8px;
border-radius:5px;
}

</style>

</head>

<body>

<div class="container">

<h2>Add Customer</h2>

<form action="<%=request.getContextPath()%>/AddCustomerServlet" method="post">

<label>Customer ID</label>
<input type="text" name="customer_id" required>

<label>Customer Name</label>
<input type="text" name="customer_name" required>

<label>Phone</label>
<input type="text" name="phone" required>

<label>Username</label>
<input type="text" name="username" required>

<label>Password</label>
<input type="password" name="password" required>

<input type="submit" value="Add Customer">

</form>

<a class="back-btn" href="<%=request.getContextPath()%>/jsp/viewCustomer.jsp">
Back
</a>

</div>

</body>
</html>