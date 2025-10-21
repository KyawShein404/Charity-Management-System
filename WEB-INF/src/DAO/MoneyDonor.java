package DAO;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import Model.Money;

public class MoneyDonor {
	
	 private Connection connection;
	    
	    List<Money> money = new ArrayList<>();
	    
	    public List<Money> getAllDonorWithAmount() throws SQLException {
	    	
	        String query = "SELECT name,address,donateDate,amount FROM moneydonor WHERE status = 1";
	        Statement stmt = connection.createStatement();
	        ResultSet resultSet = stmt.executeQuery(query);

	        while (resultSet.next()) {
	        	Money mon = new Money();
	        	mon.setMid(resultSet.getInt("mid"));
	        	mon.setName(resultSet.getString("name"));
	        	mon.setEmail(resultSet.getString("email"));
	        	mon.setAddress(resultSet.getString("address"));
	        	mon.setPhone(resultSet.getString("phone"));
	        	mon.setDonateDate(resultSet.getString("donateDate"));
	        	mon.setNrc(resultSet.getString("nrc"));
	        	mon.setAmount(resultSet.getString("amount"));
	        	mon.setRecPart(resultSet.getString("recPart"));
	        	mon.setDescription(resultSet.getString("description"));
	        	money.add(mon);
	        }
	     return money;
	    }
}
