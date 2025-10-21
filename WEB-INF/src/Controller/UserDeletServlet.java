package Controller;

import java.io.IOException;
import java.io.PrintWriter;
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

import Model.User;

public class UserDeletServlet extends HttpServlet {
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
	
	int id = Integer.parseInt(request.getParameter("id"));
    PrintWriter out = response.getWriter();
    
    Connection con = null;
    PreparedStatement prepareStatement = null;
    PreparedStatement statement = null;
    ResultSet resultSet = null;
    
    try {

        Class.forName("com.mysql.jdbc.Driver");
        System.out.print("Driver loaded");
        con = DriverManager.getConnection("jdbc:mysql://localhost/Project", "root", "root");
        
        String sql = "DELETE FROM user_table WHERE id = ?";
        prepareStatement = con.prepareStatement(sql);
        prepareStatement.setInt(1, id);
        int rowdelete= prepareStatement.executeUpdate();
        
        if (rowdelete > 0) {

            List<User> userList = new ArrayList<User>();
            String query = "SELECT * FROM user_table";
            statement = con.prepareStatement(query);
            resultSet = statement.executeQuery();
  
        while(resultSet.next()) {
            User vt = new User();
            vt.setId(resultSet.getInt("id")); // Use column name
            vt.setName(resultSet.getString("name"));
            vt.setPhone(resultSet.getString("phone"));
            vt.setEmail(resultSet.getString("email"));
            
            
            userList.add(vt);
        }
        request.setAttribute("userList", userList);
        RequestDispatcher dispatcher = request.getRequestDispatcher("userlist.jsp");
        dispatcher.forward(request, response);
        System.out.println("Successfully Deleted and List Updated"); 
        
        
        }else {
            out.println("<h1>No record found with ID: " + id + "</h1>");
        }

        
  
    } catch (Exception e) {
        e.printStackTrace();
        out.println("<h1>Error Occurred: " + e.getMessage() + "</h1>");
    } finally {
        try {
            if (resultSet != null) resultSet.close();
            if (statement != null) statement.close();
            if (prepareStatement != null) prepareStatement.close();
            if (con != null) con.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    
	}
}
