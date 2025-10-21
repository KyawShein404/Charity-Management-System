package DAO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;

import Model.User;
import Util.UserDBconnection;

public class UserDAO {
	Connection conn;
	PreparedStatement ps;
	Statement stmt;
	ResultSet rs;
	public boolean save(User user){
		boolean flag=false;
		try{
			conn=UserDBconnection.getConnection();
			String sql="insert into user_table(name,phone,email,password,cpassword) values(?,?,?,?,?)";
			ps=conn.prepareStatement(sql);
			System.out.print("success");
			ps.setString(1,user.getName());
			ps.setString(2,user.getPhone());
			ps.setString(3,user.getEmail());
			ps.setString(4,user.getPassword());
			ps.setString(5,user.getCPassword());
			int row=ps.executeUpdate();
			if(row>0)
				flag=true;
		} catch(Exception e){
			e.printStackTrace();
		}
		return flag;	
	}
	public boolean delete(int id) {
		boolean flag=false;
		try{
			conn=UserDBconnection.getConnection();
			String sql="delete from user_table where id="+id;
			ps=conn.prepareStatement(sql);
			int row=ps.executeUpdate();
			if(row>0)flag=true;
		}catch(Exception e){
			e.printStackTrace();}
		return flag;
	}
	public User getUser(int id) {
		User user=new User();
		try{
			conn=UserDBconnection.getConnection();
			stmt=conn.createStatement();
			rs=stmt.executeQuery("select * from user_table where id="+id);
			if(rs.next()){
				user=new User();
				user.setId(rs.getInt(1));
				user.setName(rs.getString(2));
				user.setPhone(rs.getString(3));
				user.setEmail(rs.getString(4));
				user.setPassword(rs.getString(5));
				user.setCPassword(rs.getString(6));
				
			}
		}catch(Exception e){
			e.printStackTrace();
		}
		return user;
	}
		public ArrayList<User> get(){
			ArrayList<User> list=null;
			User user=null;
			try{
				list=new ArrayList<User>();
				conn=UserDBconnection.getConnection();
				stmt=conn.createStatement();
				rs=stmt.executeQuery("select * from user_table");
				while(rs.next()){
					user=new User();
					user.setId(rs.getInt(1));
					user.setName(rs.getString(2));
					user.setPhone(rs.getString(3));
					user.setEmail(rs.getString(4));
					user.setPassword(rs.getString(5));
					user.setCPassword(rs.getString(6));
					
					list.add(user);
				}
			}catch(Exception e){
				e.printStackTrace();
			}
			return list;
		}
}


