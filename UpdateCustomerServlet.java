package com.vehicleshowroom;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class UpdateCustomerServlet
 */
@WebServlet("/UpdateCustomerServlet")
public class UpdateCustomerServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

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
                "UPDATE customer SET customer_name=?, phone=?, username=?, password=? WHERE customer_id=?");

            pst.setString(1,name);
            pst.setString(2,phone);
            pst.setString(3,username);
            pst.setString(4,password);
            pst.setInt(5,id);

            pst.executeUpdate();

            response.sendRedirect("jsp/viewCustomer.jsp");

            conn.close();

        } catch(Exception e) {
            e.printStackTrace();
        }
    }
}