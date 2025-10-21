package Controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Util.UserDBconnection;

@WebServlet("/DonordeleteServlet")
public class DonorServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		resp.setContentType("text/html");
        PrintWriter out = resp.getWriter();
        
		/* HttpSession session = req.getSession(); */
        Connection conn = null;
        PreparedStatement ps = null;
        try {
        	conn = UserDBconnection.getConnection();
            String name = req.getParameter("name");
            String email = req.getParameter("email");
            String phone = req.getParameter("phone");
            String address = req.getParameter("address");
            String donatedate= req.getParameter("donateDate");
            String nrc= req.getParameter("nrc");
            String donationtype = req.getParameter("donationType");
            
            String sql = "insert into donor(name, email, phone,address,donateDate,nrc,donationType) values(?,?,?,?,?,?,?)";
            ps = conn.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, phone);
            ps.setString(4, address);
            ps.setString(5, donatedate);
            ps.setString(6, nrc);
            ps.setString(7, donationtype); // Corrected: Set the donation type value in the 7th parameter
            int rowInserted = ps.executeUpdate();
            if (rowInserted > 0) {
            	if(donationtype.equals("MONEY")) {
                RequestDispatcher dispatcher = req.getRequestDispatcher("Money.jsp");
                dispatcher.forward(req, resp);
            } else if(donationtype.equals("FOOD")){
            	RequestDispatcher dispatcher = req.getRequestDispatcher("Food.jsp");
                dispatcher.forward(req, resp);
            	
            }else
                out.println("<h1>Error in Inserting Data</h1>");
            }
            
            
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
		
		
	}
	
}