package Controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Model.Food;

@WebServlet("/FoodDeleteServlet")
public class FoodDeleteServlet extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		int foodid=Integer.parseInt(request.getParameter("foodid"));
		 PrintWriter out = response.getWriter();
	        
			
	        Connection con= null;
	        PreparedStatement prepareStatement = null;
	        
	        try {
	        	Class.forName("com.mysql.jdbc.Driver");
	            System.out.print("Driver loaded");
	             con = DriverManager.getConnection("jdbc:mysql://localhost/Project", "root", "root");
	             String sql="delete from fooddonor where foodid=? and status=0";
	             prepareStatement=con.prepareStatement(sql);
	             prepareStatement.setInt(1,foodid);
	             
	             
	             
	             
					int rowdelete=prepareStatement.executeUpdate();
					if(rowdelete>0) {
						List<Food> foodList = new ArrayList<Food>();
						String query="select * from fooddonor";
						 prepareStatement=con.prepareStatement(query);
						ResultSet resultSet=prepareStatement.executeQuery();
						
						while (resultSet.next()) {
			                Food ur = new Food();
			                ur.setFoodid(resultSet.getInt("foodid"));
			                ur.setName(resultSet.getString("name"));
			                ur.setEmail(resultSet.getString("email"));
			                ur.setAddress(resultSet.getString("address"));
			                ur.setPhone(resultSet.getString("phone"));
			                ur.setDonateDate(resultSet.getString("donateDate"));
			                ur.setNrc(resultSet.getString("nrc"));
			                ur.setFoodType(resultSet.getString("foodType"));
			                ur.setAmount(resultSet.getString("amount"));
			                ur.setDescription(resultSet.getString("description"));
			                foodList.add(ur);
			                System.out.print("insertion Successfull");
			            }
						request.setAttribute("foodList", foodList);
				        RequestDispatcher dispatcher = request.getRequestDispatcher("foodList.jsp");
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
