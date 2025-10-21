package Controller;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

@WebServlet("/RequestDeleteServlet")
public class RequestDelete extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        
        if (id != null && !id.isEmpty()) {
            try {
                // Load the database driver
                Class.forName("com.mysql.jdbc.Driver");
                
                // Establish a connection to the database
                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/Project", "root", "root");
                
                // SQL query to delete the record
                String sql = "DELETE FROM requestregrister WHERE id = ?";
                
                // Create a PreparedStatement object to execute the query
                PreparedStatement statement = conn.prepareStatement(sql);
                statement.setString(1, id);
                
                // Execute the delete operation
                int rowsDeleted = statement.executeUpdate();
                
                // Close the database connection
                statement.close();
                conn.close();
                
                // Redirect back to the list page with a success message
                if (rowsDeleted > 0) {
                    response.sendRedirect("userrequestlist.jsp?status=success");
                } else {
                    response.sendRedirect("requestList.jsp?status=error");
                }
            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("your_list_page.jsp?status=error");
            }
        } else {
            response.sendRedirect("your_list_page.jsp?status=error");
        }
    }
}
