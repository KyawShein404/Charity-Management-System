package Controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UpdateFoodServlet")
public class FoodUpdate extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        String foodid = request.getParameter("foodid");

        if ("Update".equals(action) && foodid != null) {
            Connection conn = null;
            PreparedStatement ps = null;

            try {
                Class.forName("com.mysql.jdbc.Driver");
                conn = DriverManager.getConnection("jdbc:mysql://localhost/Project", "root", "root");

                String updateQuery = "UPDATE fooddonor SET status =1 WHERE foodid = ?";
                ps = conn.prepareStatement(updateQuery);
                ps.setInt(1, Integer.parseInt(foodid));
                ps.executeUpdate();
                
                
                
                RequestDispatcher dispatcher = request.getRequestDispatcher("/foodList");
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