<%@ page import="java.sql.*" %>

<%
int id=Integer.parseInt(request.getParameter("id"));

Class.forName("com.mysql.cj.jdbc.Driver");

Connection conn=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/showroom_db","root","swarda22");

PreparedStatement pst=conn.prepareStatement(
"select * from vehicle where vehicle_id=?");

pst.setInt(1,id);

ResultSet rs=pst.executeQuery();
rs.next();
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Vehicle</title>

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
}

</style>

</head>

<body>

<div class="container">

<h2>Edit Vehicle</h2>

<form action="<%=request.getContextPath()%>/UpdateVehicleServlet" method="post">

<input type="hidden" name="vehicle_id" value="<%=id%>">

Vehicle Name  
<input type="text" name="vehicle_name" value="<%=rs.getString("vehicle_name")%>">

Vehicle Type  
<input type="text" name="vehicle_type" value="<%=rs.getString("vehicle_type")%>">

Price  
<input type="text" name="price" value="<%=rs.getString("price")%>">

<button type="submit">Update Vehicle</button>

</form>

</div>

</body>
</html>