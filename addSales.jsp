<%@ page import="java.sql.*" %>

<html>
<head>
<title>Add Sale</title>

<style>
body{
font-family:Arial;
background:linear-gradient(to right,#ffecd2,#fcb69f);
}

.container{
width:400px;
margin:auto;
margin-top:100px;
background:white;
padding:30px;
border-radius:10px;
box-shadow:0 0 10px gray;
}

input,select{
width:100%;
padding:10px;
margin:10px 0;
}

button{
background:#27ae60;
color:white;
padding:10px;
border:none;
width:100%;
}
</style>
</head>

<body>

<div class="container">

<h2>Add Sale</h2>

<form action="<%=request.getContextPath()%>/AddSaleServlet" method="post">

Sale ID
<input type="text" name="sale_id">

Customer

<select name="customer_id">

<%

Class.forName("com.mysql.cj.jdbc.Driver");

Connection conn = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/showroom_db","root","swarda22");

Statement st = conn.createStatement();

ResultSet rs = st.executeQuery("SELECT * FROM customer");

while(rs.next()){
%>

<option value="<%=rs.getInt("customer_id")%>">
<%=rs.getString("customer_name")%>
</option>

<%
}
%>

</select>


Vehicle

<select name="vehicle_id">

<%

ResultSet rs2 = st.executeQuery("SELECT * FROM vehicle");

while(rs2.next()){
%>

<option value="<%=rs2.getInt("vehicle_id")%>">
<%=rs2.getString("vehicle_name")%>
</option>

<%
}
conn.close();
%>

</select>


Sale Date
<input type="date" name="sale_date">

<button type="submit">Add Sale</button>

</form>

</div>

</body>
</html>