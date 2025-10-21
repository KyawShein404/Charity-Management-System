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

import Model.User;
import Model.Userfeedback;

public class DisplayUserFeedback extends HttpServlet {
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
		
        List<Userfeedback> userfeedbackList=new ArrayList<Userfeedback>();

        String query = "SELECT id,name,email,message FROM userfeedback";
        
        
        try {
            Class.forName("com.mysql.jdbc.Driver");
            System.out.print("oeoriewok");
            Connection connection = DriverManager.getConnection("jdbc:mysql://localhost/Project","root","root");
            PreparedStatement statement = connection.prepareStatement(query);
            ResultSet resultSet = statement.executeQuery();
            System.out.print("odals");

            while (resultSet.next()) {
                Userfeedback ufb = new Userfeedback();
                ufb.setId(resultSet.getInt("id"));
                ufb.setName(resultSet.getString("name"));
                ufb.setEmail(resultSet.getString("email"));
                ufb.setMessage(resultSet.getString("message"));
                userfeedbackList.add(ufb);
            }
            resultSet.close();
            statement.close();
            connection.close();
        }
        catch (Exception e) {
            e.printStackTrace();
	}
        request.setAttribute("feedbackList", userfeedbackList);
        RequestDispatcher dispatcher = request.getRequestDispatcher("userfeedbacklist.jsp");
        dispatcher.forward(request, response);
}
}
