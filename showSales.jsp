<%@ page import="java.sql.Connection,java.sql.DriverManager,java.sql.ResultSet,java.sql.Statement" %>
<%@ page contentType="text/html; charset=UTF-8" %>

<%
    // SESSION CHECK
    if(session.getAttribute("username") == null){
        response.sendRedirect("login.jsp");
        return;
    }

    // VARIABLES FOR CHART
    String labels = "";
    String data = "";

    ResultSet salesRs = null;   // Table ResultSet
    ResultSet chartRs = null;   // Chart ResultSet
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sales Module</title>
    <link rel="stylesheet" href="../css/style.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        .summary-cards {
            display: flex;
            justify-content: space-around;
            margin-bottom: 20px;
        }
        .card-small {
            background: #3498db;
            color: white;
            padding: 15px;
            border-radius: 8px;
            width: 25%;
            text-align: center;
        }
        canvas {
            margin-top: 30px;
        }
        .btn-back {
            display: inline-block;
            margin-top: 15px;
            background: #2c3e50;
            color: white;
            padding: 8px 15px;
            border-radius: 5px;
            text-decoration: none;
        }
        .btn-back:hover {
            background: #34495e;
        }
    </style>
</head>
<body class="dashboard-body">

<div class="card">
    <h2 class="card-title">Sales Dashboard</h2>

    <%
    
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/showroom_db","root","swarda22");
        Statement st = conn.createStatement();

        // SALES TABLE
        salesRs = st.executeQuery(
            "SELECT s.sale_id, c.customer_name, v.vehicle_name, v.price, s.sale_date " +
            "FROM sales s " +
            "JOIN customer c ON s.customer_id = c.customer_id " +
            "JOIN vehicle v ON s.vehicle_id = v.vehicle_id");

        // CHART DATA
        chartRs = st.executeQuery(
            "SELECT v.vehicle_name, SUM(v.price) AS total_sales " +
            "FROM sales s JOIN vehicle v ON s.vehicle_id = v.vehicle_id " +
            "GROUP BY v.vehicle_name");

        StringBuilder labelsBuilder = new StringBuilder();
        StringBuilder dataBuilder = new StringBuilder();

        while(chartRs.next()){
            labelsBuilder.append("\"").append(chartRs.getString("vehicle_name")).append("\",");
            dataBuilder.append(chartRs.getDouble("total_sales")).append(",");
        }

        if(labelsBuilder.length() > 0) labelsBuilder.setLength(labelsBuilder.length()-1);
        if(dataBuilder.length() > 0) dataBuilder.setLength(dataBuilder.length()-1);

        labels = labelsBuilder.toString();
        data = dataBuilder.toString();

        conn.close();

    } catch(Exception e) {
        out.println("<p style='color:red'>Error: " + e.getMessage() + "</p>");
    }
    %>

    <!-- SALES TABLE -->
    <table class="styled-table">
        <thead>
            <tr>
                <th>Sale ID</th>
                <th>Customer Name</th>
                <th>Vehicle Name</th>
                <th>Price (₹)</th>
                <th>Sale Date</th>
            </tr>
        </thead>
        <tbody>
        <%
        try {
            while(salesRs != null && salesRs.next()) {
        %>
            <tr>
                <td><%= salesRs.getInt("sale_id") %></td>
                <td><%= salesRs.getString("customer_name") %></td>
                <td><%= salesRs.getString("vehicle_name") %></td>
                <td><%= salesRs.getDouble("price") %></td>
                <td><%= salesRs.getDate("sale_date") %></td>
            </tr>
        <%
            }
        } catch(Exception e) {
            out.println("<tr><td colspan='5'>Error reading sales table: "+e.getMessage()+"</td></tr>");
        }
        %>
        </tbody>
    </table>

    <div class="btn-area">
        <a href="module.jsp" class="btn-back">Back to Dashboard</a>
    </div>

    <!-- SALES GRAPH -->
    <h2 class="card-title" style="margin-top:40px;">Vehicle-wise Sales Chart</h2>
    <canvas id="salesChart" height="120"></canvas>

</div> <!-- End Card -->

<script>
const ctx = document.getElementById('salesChart');
new Chart(ctx, {
    type: 'bar',
    data: {
        labels: [<%= labels %>],
        datasets: [{
            label: 'Total Sales Amount',
            data: [<%= data %>],
            backgroundColor: '#2ecc71'
        }]
    },
    options: {
        responsive: true,
        plugins: {
            legend: { display: true }
        }
    }
});
</script>

</body>
</html>