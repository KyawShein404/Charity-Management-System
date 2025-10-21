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

import Model.Volunteer;


public class DisplayVolunteer extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	
    	response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        
		/* HttpSession session = req.getSession(); */
        Connection conn = null;
        PreparedStatement ps = null;
    	
        List<Volunteer> volList = new ArrayList<Volunteer>();

        String query = "SELECT Volunteerid,name,email, phone,nrc,city,image,performance FROM volunteers";
        System.out.print("Successful OutPut");
        try {
            Class.forName("com.mysql.jdbc.Driver");
            System.out.print("Driver loaded");
            Connection connection = DriverManager.getConnection("jdbc:mysql://localhost/Project", "root", "root");
            PreparedStatement statement = connection.prepareStatement(query);
            ResultSet resultSet = statement.executeQuery();
            System.out.print("Query executed");
            
            while (resultSet.next()) {
            	Volunteer ur = new Volunteer();
                ur.setId(resultSet.getInt("Volunteerid"));
                ur.setName(resultSet.getString("name"));
                ur.setEmail(resultSet.getString("email"));
                ur.setPhone(resultSet.getString("phone"));
                ur.setNrc(resultSet.getString("nrc"));
                ur.setCity(resultSet.getString("city"));
                ur.setImage(resultSet.getString("image"));
                ur.setPerformance(resultSet.getString("performance"));
                volList.add(ur);
            }resultSet.close();
            statement.close();
            connection.close();
            
            
 }catch (Exception e) {
     e.printStackTrace();
     out.println("<h1>Error Occurred: " + e.getMessage() + "</h1>");
 } finally {
     try {
         if (ps != null) ps.close();
         if (conn != null) conn.close();
     } catch (SQLException e) {
         e.printStackTrace();
     }
 }
        request.setAttribute("VolunteerList", volList);
        RequestDispatcher dispatcher = request.getRequestDispatcher("volunteerList.jsp");
        dispatcher.forward(request, response);
        System.out.println("Successfull Third");
}
}
