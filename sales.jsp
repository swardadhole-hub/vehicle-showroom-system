<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sales Module</title>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>

body{
font-family:Arial;
background:linear-gradient(to right,#74ebd5,#ACB6E5);
margin:0;
}

.container{
width:85%;
margin:auto;
margin-top:40px;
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
padding:10px;
}

td{
padding:10px;
text-align:center;
}

.btn{
padding:8px 14px;
border-radius:5px;
color:white;
text-decoration:none;
margin-right:5px;
}

.delete{background:#e74c3c;}
.add{background:#27ae60;}
.dashboard{background:#34495e;}
.graph{background:#9b59b6;}

.top-buttons{
margin-bottom:15px;
}

</style>
</head>

<body>

<div class="container">

<h2>Sales Records</h2>

<div class="top-buttons">

<a class="btn add" href="<%=request.getContextPath()%>/jsp/addSales.jsp">
Add Sale
</a>

<a class="btn graph" href="<%=request.getContextPath()%>/jsp/salesGraph.jsp">
View Sales Graph
</a>

<a class="btn dashboard" href="<%=request.getContextPath()%>/jsp/module.jsp">
Back to Dashboard
</a>

</div>

<table border="1">

<tr>
<th>Sale ID</th>
<th>Customer</th>
<th>Vehicle</th>
<th>Date</th>
<th>Action</th>
</tr>

<%

Class.forName("com.mysql.cj.jdbc.Driver");

Connection conn = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/showroom_db","root","swarda22");

Statement st = conn.createStatement();

ResultSet rs = st.executeQuery(
"SELECT s.sale_id,c.customer_name,v.vehicle_name,s.sale_date FROM sales s JOIN customer c ON s.customer_id=c.customer_id JOIN vehicle v ON s.vehicle_id=v.vehicle_id");

while(rs.next()){
%>

<tr>

<td><%=rs.getInt("sale_id")%></td>
<td><%=rs.getString("customer_name")%></td>
<td><%=rs.getString("vehicle_name")%></td>
<td><%=rs.getString("sale_date")%></td>

<td>

<a class="btn delete"
href="<%=request.getContextPath()%>/DeleteSaleServlet?id=<%=rs.getInt("sale_id")%>"
onclick="return confirm('Are you sure you want to delete this sale?')">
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