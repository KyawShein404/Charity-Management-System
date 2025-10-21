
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

public class MoneyDeleteServlet extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		int id = Integer.parseInt(request.getParameter("mid"));
		PrintWriter out = response.getWriter();

		Connection con = null;
		PreparedStatement prepareStatement = null;

		try {
			Class.forName("com.mysql.jdbc.Driver");
			System.out.print("Driver loaded");
			con = DriverManager.getConnection("jdbc:mysql://localhost/Project", "root", "root");
			String sql = "delete from moneydonor where mid=?";

			prepareStatement = con.prepareStatement(sql);
			prepareStatement.setInt(1, id);
			int rowdelete = prepareStatement.executeUpdate();
			if (rowdelete > 0) {
				List<Money> moneyList = new ArrayList<Money>();
				String query = "select * from moneydonor";
				PreparedStatement statement = con.prepareStatement(query);
				ResultSet resultSet = statement.executeQuery();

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
					moneyList.add(ur);
					System.out.println("Successfull Second");
				}
				resultSet.close();
				statement.close();
				con.close();
				request.setAttribute("moneyList", moneyList);
				RequestDispatcher dispatcher = request.getRequestDispatcher("moneyList.jsp");
				dispatcher.forward(request, response);
				System.out.println("Successfull Third");

			}
		} catch (Exception e) {
			e.printStackTrace();
			out.println("<h1>Error Occurred: " + e.getMessage() + "</h1>");
		} finally {
			try {
				if (prepareStatement != null)
					prepareStatement.close();
				if (con != null)
					con.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}

	}
}
