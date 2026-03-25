package com.vehicleshowroom;

import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/UpdateVehicleServlet")
public class UpdateVehicleServlet extends HttpServlet {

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
"update vehicle set vehicle_name=?,vehicle_type=?,price=? where vehicle_id=?");

pst.setString(1,name);
pst.setString(2,type);
pst.setString(3,price);
pst.setInt(4,id);

pst.executeUpdate();

response.sendRedirect("jsp/vehicle.jsp");

}catch(Exception e){
e.printStackTrace();
}

}
}