package DAO;
import java.sql.*;

import Util.DBConnection;
public class MoneyDAO {
	Connection conn;
	PreparedStatement ps;
	int totalAmount;
	int totalAmountReq;
	int getTotalMoney() {
		
		try{conn = DBConnection.getConnection();
     
        String sql = "select sum(amount) from moneydonor";
       // String sql2 = "select sum(status) from requestregister";
        ps = conn.prepareStatement(sql);
        ResultSet rs=ps.executeQuery();
        
        if(rs.next()) {
        	totalAmount=Integer.parseInt(rs.getString(1));
        }
		}catch(Exception e) {
			e.printStackTrace();
		}
		return totalAmount;
	}
	int getTotalMoneyReq() {
		
		try{conn = DBConnection.getConnection();
	     
        //String sql = "select sum(amount) from moneydonor";
		String sql2 = "select sum(status) from requestregister";
		ps = conn.prepareStatement(sql2);
        ResultSet rs2=ps.executeQuery();
        
        if(rs2.next()) {
        	totalAmountReq=Integer.parseInt(rs2.getString(1));
        }
		}catch(Exception e) {
			e.printStackTrace();
		}
		return totalAmountReq;
	}
}
