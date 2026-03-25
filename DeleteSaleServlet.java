package com.vehicleshowroom;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/DeleteSaleServlet")
public class DeleteSaleServlet extends HttpServlet {

protected void doGet(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

int id = Integer.parseInt(request.getParameter("id"));
System.out.println("Deleting customer id = " + id);

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection conn = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/showroom_db","root","swarda22");

PreparedStatement pst = conn.prepareStatement(
"DELETE FROM sales WHERE sale_id=?");

pst.setInt(1,id);

pst.executeUpdate();

response.sendRedirect(request.getContextPath()+"/jsp/sales.jsp");

conn.close();

}catch(Exception e){
e.printStackTrace();
}

}
}