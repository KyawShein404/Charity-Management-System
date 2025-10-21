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

import Model.Food; // Assuming MoneyDonor is your model class

public class FoodDonorListServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Food> fooddonorList = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost/Project", "root", "root");
            
            String query = "SELECT foodid, name, address, donateDate,amount, description FROM fooddonor WHERE status = 1";
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();

            while (rs.next()) {
            	Food food = new Food();
            	food.setFoodid(rs.getInt("foodid"));
            	food.setName(rs.getString("name"));
            	food.setAddress(rs.getString("address"));
            	food.setDonateDate(rs.getString("donateDate"));
            	food.setAmount(rs.getString("amount"));
            	food.setDescription(rs.getString("description"));
                fooddonorList.add(food);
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

        // Set the list of donors as an attribute on the request
        request.setAttribute("fooddonorList", fooddonorList);

        // Forward the request to the JSP page
        RequestDispatcher dispatcher = request.getRequestDispatcher("FoodDonorDisplay.jsp");
        dispatcher.forward(request, response);
    }
}

