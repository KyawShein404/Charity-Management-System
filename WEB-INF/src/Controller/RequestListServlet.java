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

import Model.UserRequest; // Assuming MoneyDonor is your model class

public class RequestListServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<UserRequest> requestList = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost/Project", "root", "root");
            
            String query = "SELECT id, name, address,address,message FROM requestregister WHERE status = 1";
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();

            while (rs.next()) {
            	UserRequest req = new UserRequest();
            	req.setId(rs.getInt("id"));
            	req.setName(rs.getString("name"));
            	req.setAddress(rs.getString("address"));
            	req.setMessage(rs.getString("message"));
            	
            	requestList.add(req);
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
        request.setAttribute("requestList", requestList);

        // Forward the request to the JSP page
        RequestDispatcher dispatcher = request.getRequestDispatcher("RequesterDisplay.jsp");
        dispatcher.forward(request, response);
    }
}

