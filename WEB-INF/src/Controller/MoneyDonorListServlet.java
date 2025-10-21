package Controller;


import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Model.Money; // Assuming MoneyDonor is your model class

public class MoneyDonorListServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Money> moneydonorList = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost/Project", "root", "root");
            
            String query = "SELECT mid, name, address, donateDate, amount FROM moneydonor WHERE status = 1";
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();

            while (rs.next()) {
                Money donor = new Money();
                donor.setMid(rs.getInt("mid"));
                donor.setName(rs.getString("name"));
                donor.setAddress(rs.getString("address"));
                donor.setDonateDate(rs.getString("donateDate"));
                donor.setAmount(rs.getString("amount"));
                
                moneydonorList.add(donor);
                System.out.print("successll insert");
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (conn != null) conn.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        request.setAttribute("moneydonorList", moneydonorList);
        RequestDispatcher dispatcher = request.getRequestDispatcher("moneyDonorDisplay.jsp");
        dispatcher.forward(request, response);
        System.out.println("Successfull Third");
        // Set the list of donors as an attribute on the request
       
    }
}

