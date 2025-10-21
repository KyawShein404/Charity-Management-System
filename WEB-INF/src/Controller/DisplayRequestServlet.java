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

import Model.UserRequest;

public class DisplayRequestServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<UserRequest> volList = new ArrayList<UserRequest>();

        String query = "SELECT id, name, address, phone, email, message,nrc,nrceast,nrcwest,reqphoto,status FROM requestregister";

        try {
            Class.forName("com.mysql.jdbc.Driver");
            System.out.print("Driver loaded");
            Connection connection = DriverManager.getConnection("jdbc:mysql://localhost/Project", "root", "root");
            PreparedStatement statement = connection.prepareStatement(query);
            ResultSet resultSet = statement.executeQuery();
            System.out.print("Query executed");

            while (resultSet.next()) {
                UserRequest ur = new UserRequest();
                ur.setId(resultSet.getInt("id"));
                ur.setName(resultSet.getString("name"));
                ur.setAddress(resultSet.getString("address"));
                ur.setPhone(resultSet.getString("phone"));
                ur.setEmail(resultSet.getString("email"));
                ur.setMessage(resultSet.getString("message"));
                ur.setNrc(resultSet.getString("nrc"));
                ur.setNrceast(resultSet.getString("nrceast"));
                ur.setNrcwest(resultSet.getString("nrcwest"));
                ur.setReqphoto(resultSet.getString("reqphoto"));
                ur.setStatus(resultSet.getInt("status"));
                volList.add(ur);
            }

            resultSet.close();
            statement.close();
            connection.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        request.setAttribute("requestList", volList);
        RequestDispatcher dispatcher = request.getRequestDispatcher("userrequestlist.jsp");
        dispatcher.forward(request, response);
    }
}
