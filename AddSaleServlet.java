package com.vehicleshowroom;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AddSaleServlet")
public class AddSaleServlet extends HttpServlet {

protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

int sale_id = Integer.parseInt(request.getParameter("sale_id"));
int vehicle_id = Integer.parseInt(request.getParameter("vehicle_id"));
int customer_id = Integer.parseInt(request.getParameter("customer_id"));
String sale_date = request.getParameter("sale_date");

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection conn = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/showroom_db","root","swarda22");

PreparedStatement pst = conn.prepareStatement(
"INSERT INTO sales(vehicle_id,customer_id,sale_date) VALUES(?,?,?)");

pst.setInt(1,vehicle_id);
pst.setInt(2,customer_id);
pst.setString(3,sale_date);

pst.executeUpdate();

response.sendRedirect(request.getContextPath()+"/jsp/sales.jsp");

conn.close();

}catch(Exception e){
e.printStackTrace();
}

}
}