package Controller;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import Model.Money;

public class TotalAmount {
    private Connection connection;

    public TotalAmount(Connection connection) {
        this.connection = connection;
    }
    
    List<Money> money = new ArrayList<>();
    
    public List<Money> getAllDonorWithAmount() throws SQLException {
    	
        String query = "SELECT mid, name, email, phone,address,donateDate,nrc,amount,recPart,description FROM moneydonor WHERE status = 1";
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
    
    
    public String getTotalAmount() throws SQLException {
        String query = "SELECT SUM(amount) FROM moneydonor WHERE status = 1";
        Statement stmt = connection.createStatement();
        ResultSet rs = stmt.executeQuery(query);
        
        
        if (rs.next()) {
            return rs.getString(1);
        }
        return "";
    }
}