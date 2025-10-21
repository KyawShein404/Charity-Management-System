// Example: MoneyDonationListServlet.java
package Controller;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import Model.Money;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/MoneyDonationListServlet")
public class TotalMoneyListServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private Connection conn = null;
    private PreparedStatement ps = null;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost/Project", "root", "root");


            
            TotalAmount dao = new TotalAmount(conn);
            List<Money> moneyList = dao.getAllDonorWithAmount();
            String totalAmount = dao.getTotalAmount(); // Ensure this returns double

            // Set the fetched data into request attributes
            request.setAttribute("moneyList", moneyList);
            request.setAttribute("totalAmount", totalAmount);

            // Store the totalAmount in session
            HttpSession session = request.getSession();
            session.setAttribute("totalAmount", totalAmount);

            // Forward the request to the JSP page
            RequestDispatcher dispatcher = request.getRequestDispatcher("moneyDonationList.jsp");
            dispatcher.forward(request, response);
            
        } catch (SQLException | ClassNotFoundException e) {
            throw new ServletException(e);
        } finally {
            if (ps != null) {
                try {
                    ps.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
            if (conn != null) {
                try {
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }
}
