package Util;
import java.sql.*;

public class UserDBconnection {
		public static Connection getConnection() throws SQLException{
			 Connection con=null;
		 try{
		 Class.forName("com.mysql.jdbc.Driver"); 
		 System.out.println("loard Drive");
		con=DriverManager.getConnection("jdbc:mysql://localhost/project","root","root");
		System.out.print("second loard Drive");
		 } catch (ClassNotFoundException e) {
		 e.printStackTrace();
		 }
		return con;
		 }
		public static void main(String[] args) throws SQLException{
			getConnection();
		}
		
	}

