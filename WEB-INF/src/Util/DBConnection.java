package Util;
import java.sql.*;
public class DBConnection {
	public static Connection getConnection(){
		Connection con=null;
		String loadDriver="com.mysql.jdbc.Driver";
		String dbURL="jdbc:mysql://localhost/Project";
		String dbUName="root";
		String dbPassword="root";
		try{
			Class.forName(loadDriver);
			con=DriverManager.getConnection(dbURL,dbUName,dbPassword);
			
		}catch(ClassNotFoundException e){
			e.printStackTrace();
		
		}catch(SQLException e){
			e.printStackTrace();
		}
		return con;
	}

}
