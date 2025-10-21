package Controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import Model.*;
public class UserloginServlet extends HttpServlet {
	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {
		
		String name=req.getParameter("name");
		String pass=req.getParameter("pass");
		String charity=req.getParameter("charity");
		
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
			//String quary="select * from user_table where name="+name+" and password="+pass+" and charity="+charity;
			rs=sta.executeQuery("select * from user_table where name='"+name+"' "+"and password='"+pass+"'");
			System.out.println(name+""+pass+""+charity);
			if(rs.next()){
						User user=new User();
						user.setId(rs.getInt(1));
						user.setName(rs.getString(2));
						user.setEmail(rs.getString(4));
						user.setPhone(rs.getString(3));
						
						session.setAttribute("user", user);
						
						if(charity.equals("DONATE"))
						{
							rd=req.getRequestDispatcher("/donateform.jsp");
							rd.forward(req, resp);
							}
						else if(charity.equals("REQUEST")){
						rd=req.getRequestDispatcher("/requestform.jsp");
						rd.forward(req, resp);}
						}
					
		else{
						rd=req.getRequestDispatcher("/userlogin.jsp");
						req.setAttribute("Mes","<center><font color='red'>Login Fail!<br>Please Correct</font></center>");
					rd.include(req, resp);
					}
			 } catch (ClassNotFoundException e) {
			 e.printStackTrace();
			 } catch (SQLException e) {
				
				 e.printStackTrace();
			} 
		
		}
}
