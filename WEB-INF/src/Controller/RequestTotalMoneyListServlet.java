package Controller;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Model.Money;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/TotalMoneyListServlet")
public class RequestTotalMoneyListServlet extends HttpServlet {
	Connection conn = null;
    PreparedStatement ps = null;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	
    	
    	
    	
    	
        try {
        	Class.forName("com.mysql.jdbc.Driver");
            System.out.print("oeoriewok");
            conn = DriverManager.getConnection("jdbc:mysql://localhost/Project","root","root");
        	TotalAmount dao= new TotalAmount(conn);
           
            
			/*
			 * String sql = "insert into admindonor(totalAmount) value(?)"; ps =
			 * conn.prepareStatement(sql);
			 */
            
            RequestDispatcher dispatcher = request.getRequestDispatcher("requestmoneyTotalAmount.jsp");
            dispatcher.forward(request, response);
        } catch (SQLException | ClassNotFoundException e) {
            throw new ServletException(e);
        }
    }
}
