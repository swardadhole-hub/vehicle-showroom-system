package com.vehicleshowroom;

import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/DeleteVehicleServlet")
public class DeleteVehicleServlet extends HttpServlet {

protected void doGet(HttpServletRequest request,HttpServletResponse response)
throws ServletException,IOException{

int id=Integer.parseInt(request.getParameter("id"));
System.out.println("Deleting vehicle id = "+id);

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection conn=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/showroom_db","root","swarda22");

PreparedStatement pst1 = conn.prepareStatement(
        "DELETE FROM sales WHERE vehicle_id=?");

        pst1.setInt(1, id);
        pst1.executeUpdate();


PreparedStatement pst2=conn.prepareStatement(
"delete from vehicle where vehicle_id=?");

pst2.setInt(1,id);

pst2.executeUpdate();

response.sendRedirect(request.getContextPath()+"/jsp/vehicle.jsp");

}catch(Exception e){
e.printStackTrace();
}

}
}