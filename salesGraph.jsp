<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<title>Sales Graph</title>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>

body{
font-family:Arial;
background:linear-gradient(to right,#74ebd5,#ACB6E5);
text-align:center;
}

.container{
width:70%;
margin:auto;
margin-top:50px;
background:white;
padding:30px;
border-radius:10px;
box-shadow:0 0 10px gray;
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

<h2>Vehicle Sales Graph</h2>

<canvas id="salesChart"></canvas>

<%

String vehicleNames="";
String salesCount="";

Class.forName("com.mysql.cj.jdbc.Driver");

Connection conn = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/showroom_db","root","swarda22");

Statement st = conn.createStatement();

ResultSet rs = st.executeQuery(
"SELECT v.vehicle_name, COUNT(s.sale_id) as total_sales FROM sales s JOIN vehicle v ON s.vehicle_id=v.vehicle_id GROUP BY v.vehicle_name");

while(rs.next()){

vehicleNames += "'" + rs.getString("vehicle_name") + "',";
salesCount += rs.getInt("total_sales") + ",";

}

conn.close();
%>

<script>

var ctx = document.getElementById('salesChart').getContext('2d');

var chart = new Chart(ctx, {

type: 'bar',

data: {

labels: [<%=vehicleNames%>],

datasets: [{

label: 'Vehicles Sold',

data: [<%=salesCount%>],

backgroundColor:[
'#3498db',
'#2ecc71',
'#e74c3c',
'#f1c40f',
'#9b59b6'
]

}]

},

options:{
responsive:true
}

});

</script>

<a class="back-btn" href="<%=request.getContextPath()%>/jsp/sales.jsp">
Back
</a>

</div>

</body>
</html>