package DAO;
import java.sql.*;
import java.util.ArrayList;

import Model.Userfeedback;
import Util.UserDBconnection;

public class FeedbackDAO {
	Connection conn;
	PreparedStatement ps;
	Statement stmt;
	ResultSet rs;
	public boolean save(Userfeedback userfeedback){
		boolean flag=false;
		try{
			conn=UserDBconnection.getConnection();
			String sql="insert into userfeedback(name,email,message) values(?,?,?)";
			ps=conn.prepareStatement(sql);
			System.out.print("success");
			ps.setString(1,userfeedback.getName());
			ps.setString(2,userfeedback.getEmail());
			ps.setString(3,userfeedback.getMessage());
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
			String sql="delete from userfeedback where id="+id;
			ps=conn.prepareStatement(sql);
			int row=ps.executeUpdate();
			if(row>0)flag=true;
		}catch(Exception e){
			e.printStackTrace();}
		return flag;
	}
	public Userfeedback getUserfeedback(int id) {
		Userfeedback ufb=new Userfeedback();
		try{
			conn=UserDBconnection.getConnection();
			stmt=conn.createStatement();
			rs=stmt.executeQuery("select * from userfeedback where id="+id);
			if(rs.next()){
				ufb=new Userfeedback();
				ufb.setId(rs.getInt(1));
				ufb.setName(rs.getString(2));
				ufb.setEmail(rs.getString(3));
				ufb.setMessage(rs.getString(4));
				
			}
		}catch(Exception e){
			e.printStackTrace();
		}
		return ufb;
	}
		public ArrayList<Userfeedback> get(){
			ArrayList<Userfeedback> list=null;
			Userfeedback ufb=null;
			try{
				list=new ArrayList<Userfeedback>();
				conn=UserDBconnection.getConnection();
				stmt=conn.createStatement();
				rs=stmt.executeQuery("select * from userfeedback");
				while(rs.next()){
					ufb=new Userfeedback();
					ufb.setId(rs.getInt(1));
					ufb.setName(rs.getString(2));
					ufb.setEmail(rs.getString(3));
					ufb.setMessage(rs.getString(4));
					list.add(ufb);
				}
			}catch(Exception e){
				e.printStackTrace();
			}
			return list;
		}
}
	