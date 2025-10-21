package Controller;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Util.DBConnection;

public class FoodController extends HttpServlet {
	
	
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		 resp.setContentType("text/html");
	        PrintWriter out = resp.getWriter();
	        
			HttpSession session = req.getSession();
	        Connection conn = null;
	        PreparedStatement ps = null;
	        
	        
	        try {
	            conn = DBConnection.getConnection(); 
	            String name = req.getParameter("name");
	            String email = req.getParameter("email");
	            String phone = req.getParameter("phone");
	            String address = req.getParameter("address");
	            String donateDate= req.getParameter("donateDate");
	            String nrc1= req.getParameter("nrc1");
	            String nrc2= req.getParameter("nrc2");
	            String nrc=nrc1+nrc2;
	            String foodType = req.getParameter("foodType");
	            String amount=req.getParameter("amount");
	            String description=req.getParameter("description");
	           
	            
	            
	            String sql = "insert into fooddonor(name,email,phone,address,donateDate,nrc,foodType,amount,description) values(?,?,?,?,?,?,?,?,?)";
	            ps = conn.prepareStatement(sql);
	            ps.setString(1, name);
	            ps.setString(2, email);
	            ps.setString(3, phone);
	            ps.setString(4, address);
	            ps.setString(5, donateDate);
	            ps.setString(6, nrc);
	            ps.setString(7, foodType);
	            ps.setString(8, amount);
	            ps.setString(9,description);
	            
	            
	            int rowInserted = ps.executeUpdate();
	            if (rowInserted > 0) {
	            	session.setAttribute("fname", name);
	            	req.setAttribute("message","regristration successful");
	                RequestDispatcher dispatcher = req.getRequestDispatcher("welcomemoneyDonor2.jsp");
	                dispatcher.forward(req, resp);
	            } else {
	                out.println("<h1>Error in Inserting Data</h1>");
	            }
	        } catch (Exception e) {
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
	}
}
