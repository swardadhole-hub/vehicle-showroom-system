<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Vehicle Details</title>

<style>

body{
    font-family: Arial;
    background: linear-gradient(to right,#74ebd5,#ACB6E5);
    margin:0;
    padding:0;
}

.container{
    width:80%;
    margin:auto;
    margin-top:50px;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 0 10px gray;
}

h2{
    text-align:center;
    color:#2c3e50;
}

table{
    width:100%;
    border-collapse:collapse;
    margin-top:20px;
}

th{
    background:#3498db;
    color:white;
    padding:12px;
}

td{
    padding:10px;
    text-align:center;
}

tr:nth-child(even){
    background:#f2f2f2;
}

.btn{
    padding:6px 12px;
    text-decoration:none;
    border-radius:5px;
    color:white;
}

.edit{
    background:#27ae60;
}

.delete{
    background:#e74c3c;
}

.add{
    background:#2980b9;
    padding:10px 15px;
}

.dashboard{
    background:#34495e;
    padding:10px 15px;
}

.top-buttons{
    margin-bottom:15px;
}

</style>

</head>
<body>

<div class="container">

<h2>Vehicle Details</h2>

<div class="top-buttons">

<a class="btn add" href="<%=request.getContextPath()%>/jsp/addVehicle.jsp">
Add Vehicle
</a>

<a class="btn dashboard" href="<%=request.getContextPath()%>/jsp/module.jsp">
Back to Dashboard
</a>

</div>

<table border="1">

<tr>
<th>ID</th>
<th>Vehicle Name</th>
<th>Vehicle Type</th>
<th>Price</th>
<th>Action</th>
</tr>

<%

Class.forName("com.mysql.cj.jdbc.Driver");

Connection conn = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/showroom_db","root","swarda22");

Statement st = conn.createStatement();

ResultSet rs = st.executeQuery("SELECT * FROM vehicle");

while(rs.next()){
%>

<tr>

<td><%=rs.getInt("vehicle_id")%></td>
<td><%=rs.getString("vehicle_name")%></td>
<td><%=rs.getString("vehicle_type")%></td>
<td><%=rs.getString("price")%></td>

<td>

<a class="btn edit"
href="<%=request.getContextPath()%>/jsp/editVehicle.jsp?id=<%=rs.getInt("vehicle_id")%>">
Edit
</a>

<a class="btn delete"
href="<%=request.getContextPath()%>/DeleteVehicleServlet?id=<%=rs.getInt("vehicle_id")%>"
onclick="return confirm('Are you sure you want to delete this vehicle?')">
Delete
</a>

</td>

</tr>

<%
}

conn.close();
%>

</table>

</div>

</body>
</html>