package Controller;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.*;
import java.sql.SQLException;
import java.sql.Statement;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;



public class AdminLoginServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {
		
		String name=req.getParameter("name");
		String pass=req.getParameter("pass");
		
		resp.setContentType("text/html");
		PrintWriter pw=resp.getWriter();
		RequestDispatcher rd=null;
		ResultSet rs=null;
		HttpSession session=req.getSession();
		
		try{
			
			 Class.forName("com.mysql.jdbc.Driver"); 
			 System.out.println("load Drive Connected");
			 Connection  con=DriverManager.getConnection("jdbc:mysql://localhost/Project","root","root");
			 System.out.println("second Drive Connected");
			Statement sta=con.createStatement();
			rs=sta.executeQuery("select * from AdminLogin where name='"+name+"' "+"and password='"+pass+"'");
					if(rs.next()){
						session.setAttribute("name",name);
						session.setAttribute("password",pass);
						rd=req.getRequestDispatcher("adminpage.jsp");
						rd.forward(req, resp);
					}else{
						rd=req.getRequestDispatcher("adminlogin.jsp");
					pw.print("<center><font color='red'>Login Fail!<br>Please Correct</font></center>");
					rd.include(req, resp);
					}
			 } catch (ClassNotFoundException e) {
			 e.printStackTrace();
			 } catch (SQLException e) {
				
				e.printStackTrace();
			} 
		
		}
	}
		
	


