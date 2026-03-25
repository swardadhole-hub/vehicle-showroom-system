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
 * Servlet implementation class DeleteCustomerServlet
 */
@WebServlet("/DeleteCustomerServlet")
public class DeleteCustomerServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        System.out.println("Deleting customer id = " + id);
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/showroom_db","root","swarda22");
            
            PreparedStatement pst1 = conn.prepareStatement(
            		"DELETE FROM sales WHERE customer_id=?");

            		pst1.setInt(1, id);
            		pst1.executeUpdate();
            
            PreparedStatement pst2 = conn.prepareStatement(
                "DELETE FROM customer WHERE customer_id=?");

            pst2.setInt(1, id);
            pst2.executeUpdate();

            response.sendRedirect(request.getContextPath()+"/jsp/viewCustomer.jsp");

            conn.close();

        } catch(Exception e) {
            e.printStackTrace();
        }
    }
}