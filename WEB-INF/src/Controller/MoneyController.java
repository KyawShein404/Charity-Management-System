package Controller;

import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import Util.UserDBconnection;

@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
maxFileSize = 1024 * 1024 * 10, // 10MB
maxRequestSize = 1024 * 1024 * 50) // 50MB
public class MoneyController extends HttpServlet {
    public static final String UPLOAD_DIR = "uploads";

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    	resp.setContentType("text/html");
        PrintWriter out = resp.getWriter();
        
		HttpSession session = req.getSession(); 
        Connection conn = null;
        PreparedStatement ps = null;
        try {
            conn = UserDBconnection.getConnection();
            
            String name = req.getParameter("name");
            String email = req.getParameter("email");
            String phone = req.getParameter("phone");
            String address = req.getParameter("address");
            String donateDate= req.getParameter("donateDate");
            String nrc1= req.getParameter("nrc1");
            String nrc2= req.getParameter("nrc2");
            String nrc=nrc1+nrc2;
            String amount = req.getParameter("amount");
            Part recPart = req.getPart("recPart");
            String description=req.getParameter("description");

            
            String applicationPath = getServletContext().getRealPath("");
            String uploadPath = applicationPath + File.separator + UPLOAD_DIR;
            File fileUploadDirectory = new File(uploadPath);

            if (!fileUploadDirectory.exists()) {
                if (!fileUploadDirectory.mkdirs()) {
                    out.println("<h1>Error creating upload directory</h1>");
                    return;
                }
            }

            String[] filePaths = new String[1];
            filePaths[0] = saveFile(recPart, uploadPath);

            String sql = "insert into moneydonor(name,email,phone,address,donateDate,nrc,amount,recPart,description) values(?,?,?,?,?,?,?,?,?)";
            ps = conn.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, phone);
            ps.setString(4, address);
            ps.setString(5, donateDate);
            ps.setString(6, nrc);
            ps.setString(7, amount);
            ps.setString(8, filePaths[0]);
            ps.setString(9, description);
            
            int rowInserted = ps.executeUpdate();
            if (rowInserted > 0) {
            	
            	
            	session.setAttribute("moneyname",name);
                RequestDispatcher dispatcher = req.getRequestDispatcher("welcomemoneyDonor.jsp");
                dispatcher.forward(req, resp);
            } else {
                out.println("<h1>Error in Inserting Data</h1>");
            }
        } catch (Exception e) {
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
    }

    private String saveFile(Part recPart, String uploadPath) throws IOException {
        if (recPart != null && recPart.getSubmittedFileName() != null && !recPart.getSubmittedFileName().isEmpty()) {
            String fileName = recPart.getSubmittedFileName();
            String savePath = uploadPath + File.separator + fileName;
            recPart.write(savePath);
            return UPLOAD_DIR + File.separator + fileName;
        }
        return null;
    }
}
