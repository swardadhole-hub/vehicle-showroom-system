package com.vehicleshowroom;

import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AddVehicleServlet")
public class AddVehicleServlet extends HttpServlet {

protected void doPost(HttpServletRequest request,HttpServletResponse response)
throws ServletException,IOException{

int id=Integer.parseInt(request.getParameter("vehicle_id"));
String name=request.getParameter("vehicle_name");
String type=request.getParameter("vehicle_type");
String price=request.getParameter("price");

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection conn=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/showroom_db","root","swarda22");

PreparedStatement pst=conn.prepareStatement(
"insert into vehicle values(?,?,?,?)");

pst.setInt(1,id);
pst.setString(2,name);
pst.setString(3,type);
pst.setString(4,price);

pst.executeUpdate();

response.sendRedirect("jsp/vehicle.jsp");

}catch(Exception e){
e.printStackTrace();
}

}
}