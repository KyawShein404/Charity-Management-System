package Controller;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import Util.DBConnection;

public class AdminDonationDAO {

    public String getTotalAmountByDonorId(int MId) {
        String totalAmount = "";
        try {
            Connection conn = DBConnection.getConnection();
            String sql = "SELECT SUM(amount) AS total FROM moneydonor WHERE mid = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, MId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                totalAmount = rs.getString("total");
                
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return totalAmount;
    }

    public void saveDonationHistory(int Id, String amount) {
        try {
            Connection conn = DBConnection.getConnection();
            String sql = "INSERT INTO donation_history (id,amount) VALUES (?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, Id);
            ps.setString(2, amount);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}