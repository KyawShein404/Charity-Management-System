package Controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Model.UserRequest;


public class RequestUpdate extends HttpServlet {
   
    	 protected void doGet(HttpServletRequest request, HttpServletResponse response)
    	            throws ServletException, IOException {

    	        String action = request.getParameter("action");
    	        String reqid = request.getParameter("id");
    	        
    	        
    	        
    	        if ("Update".equals(action) && reqid != null) {
    	            Connection conn = null;
    	            PreparedStatement ps = null;

    	            try {
    	                Class.forName("com.mysql.jdbc.Driver");
    	                conn = DriverManager.getConnection("jdbc:mysql://localhost/Project", "root", "root");

    	                String updateQuery = "UPDATE requestregister SET status = 2 WHERE id = ?";
    	                ps = conn.prepareStatement(updateQuery);
    	                ps.setInt(1, Integer.parseInt(reqid));
    	                ps.executeUpdate();
    	                
    	                
    	                
    	                RequestDispatcher dispatcher = request.getRequestDispatcher("userrequestlist.jsp");
    	    	        dispatcher.forward(request, response); // Redirect back to the list after update
    	            } catch (Exception e) {
    	                e.printStackTrace();
    	            } finally {
    	                try {
    	                    if (ps != null) ps.close();
    	                    if (conn != null) conn.close();
    	                } catch (SQLException e) {
    	                    e.printStackTrace();
    	                }
    	            }
    	        }
    	    }
    	 
}