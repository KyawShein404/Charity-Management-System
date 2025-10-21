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

public class VolunteerDelete extends HttpServlet {


	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		int id=Integer.parseInt(request.getParameter("id"));
		 PrintWriter out = response.getWriter();
	        
			
	        Connection con= null;
	        PreparedStatement prepareStatement = null;
	        
	        try {
	        	Class.forName("com.mysql.jdbc.Driver");
	            System.out.print("Driver loaded");
	             con = DriverManager.getConnection("jdbc:mysql://localhost/Project", "root", "root");
	             String sql="delete from volunteers where Volunteerid=?";
	             
	             prepareStatement=con.prepareStatement(sql);
	             prepareStatement.setInt(1,id);
					int rowdelete=prepareStatement.executeUpdate();
					if(rowdelete>0) {
						List<Volunteer> volList = new ArrayList<Volunteer>();
						String query="select * from volunteers";
						PreparedStatement statement=con.prepareStatement(query);
						ResultSet resultSet=statement.executeQuery();
						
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
			                System.out.println("Successfull Second");
			                }resultSet.close();
			                statement.close();
			                con.close();
						request.setAttribute("VolunteerList", volList);
				        RequestDispatcher dispatcher = request.getRequestDispatcher("volunteerList.jsp");
				        dispatcher.forward(request, response);
				        System.out.println("Successfull Third");
						
					}	       
	        	}catch (Exception e) {
		            e.printStackTrace();
		            out.println("<h1>Error Occurred: " + e.getMessage() + "</h1>");
		        } finally {
		            try {
		                if (prepareStatement != null) prepareStatement.close();
		                if (con != null) con.close();
		            } catch (SQLException e) {
		                e.printStackTrace();
		            }
		        }

	}
	}
