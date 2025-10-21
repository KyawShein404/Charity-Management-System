package Controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Model.Money;


public class DisplayMoney extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	
    	response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        
		/* HttpSession session = req.getSession(); */
        Connection conn = null;
        PreparedStatement ps = null;
    	
        List<Money> moneyList = new ArrayList<Money>();

        String query = "SELECT mid,name,email, phone,address, donateDate,nrc,amount,recPart,description,status FROM moneydonor";
        System.out.print("Successful OutPut");
        try {
            Class.forName("com.mysql.jdbc.Driver");
            System.out.print("Driver loaded");
            Connection connection = DriverManager.getConnection("jdbc:mysql://localhost/Project", "root", "root");
            PreparedStatement statement = connection.prepareStatement(query);
            ResultSet resultSet = statement.executeQuery();
            System.out.print("Query executed");
            
            while (resultSet.next()) {
                Money ur = new Money();
                ur.setMid(resultSet.getInt("mid"));
                ur.setName(resultSet.getString("name"));
                ur.setEmail(resultSet.getString("email"));
                ur.setAddress(resultSet.getString("address"));
                ur.setPhone(resultSet.getString("phone"));
                ur.setDonateDate(resultSet.getString("donateDate"));
                ur.setNrc(resultSet.getString("nrc"));
                ur.setAmount(resultSet.getString("amount"));
                ur.setRecPart(resultSet.getString("recPart"));
                ur.setDescription(resultSet.getString("description"));
                ur.setStatus(resultSet.getInt("status"));
                moneyList.add(ur);
            }resultSet.close();
            statement.close();
            connection.close();
            
            
 }catch (Exception e) {
     e.printStackTrace();
     out.println("<h1>Error Occurred: " + e.getMessage() + "</h1>");
 } finally {
     try {
         if (ps != null) ps.close();
         if (conn != null) conn.close();
     } catch (SQLException e) {
         e.printStackTrace();
     }
 }
        request.setAttribute("moneyList", moneyList);
        RequestDispatcher dispatcher = request.getRequestDispatcher("moneyList.jsp");
        dispatcher.forward(request, response);
        System.out.println("Successfull Third");
}
}
