package com.vehicleshowroom;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AddCustomerServlet")
public class AddCustomerServlet extends HttpServlet {

protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {
	
	System.out.println("AddCustomerServlet is running");
int id = Integer.parseInt(request.getParameter("customer_id"));
String name = request.getParameter("customer_name");
String phone = request.getParameter("phone");
String username = request.getParameter("username");
String password = request.getParameter("password");

try {

Class.forName("com.mysql.cj.jdbc.Driver");

Connection conn = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/showroom_db","root","swarda22");

PreparedStatement pst = conn.prepareStatement(
"INSERT INTO customer VALUES(?,?,?,?,?)");

pst.setInt(1,id);
pst.setString(2,name);
pst.setString(3,phone);
pst.setString(4,username);
pst.setString(5,password);

pst.executeUpdate();

response.sendRedirect(request.getContextPath()+"/jsp/viewCustomer.jsp");

conn.close();

}catch(Exception e){
e.printStackTrace();
}

}
}