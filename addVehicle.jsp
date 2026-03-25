<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Add Vehicle</title>

<style>
body{
font-family:Arial;
background:linear-gradient(to right,#74ebd5,#ACB6E5);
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

input{
width:100%;
padding:10px;
margin:8px 0;
}

button{
background:#3498db;
color:white;
padding:10px;
border:none;
width:100%;
}

</style>
</head>

<body>

<div class="container">

<h2>Add Vehicle</h2>

<form action="<%=request.getContextPath()%>/AddVehicleServlet" method="post">

Vehicle ID  
<input type="text" name="vehicle_id">

Vehicle Name  
<input type="text" name="vehicle_name">

Vehicle Type  
<input type="text" name="vehicle_type">

Price  
<input type="text" name="price">

<button type="submit">Add Vehicle</button>

</form>

</div>

</body>
</html>