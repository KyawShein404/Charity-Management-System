package Controller;

import java.io.*;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

/*import DAO.RequestDAO;*/

import Util.DBConnection;

@WebServlet("/Requestdelete")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
maxFileSize = 1024 * 1024 * 10, // 10MB
maxRequestSize = 1024 * 1024 * 50) // 50MB

public class RequestController extends HttpServlet {
	
    public static final String UPLOAD_DIR = "uploads";

	

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html");
        PrintWriter out = resp.getWriter();
       
		HttpSession session = req.getSession();
        Connection conn = null;
        PreparedStatement ps = null;
        
        try {
            conn = DBConnection.getConnection();
            String name = req.getParameter("name");
            String address = req.getParameter("address");
            String phone = req.getParameter("phone");
            String email = req.getParameter("email");
            String mess = req.getParameter("message");
            String nrc1 = req.getParameter("nrc1");
            String nrc2 = req.getParameter("nrc2");
            String nrc = nrc1 + nrc2;
            Part fnrcPart = req.getPart("nrcFront");
            Part bnrcPart = req.getPart("nrcBack");
            Part ftaxPart = req.getPart("reqPhoto");
            
            String applicationPath = getServletContext().getRealPath("");
            String uploadPath = applicationPath + File.separator + UPLOAD_DIR;
            File fileUploadDirectory = new File(uploadPath);

            if (!fileUploadDirectory.exists()) {
                fileUploadDirectory.mkdirs();
            }
            
            String[] filePaths = new String[3];
            filePaths[0] = saveFile(fnrcPart, uploadPath);
            filePaths[1] = saveFile(bnrcPart, uploadPath);
            filePaths[2] = saveFile(ftaxPart, uploadPath);
            
            String sql = "insert into requestregister(name, address, phone, email, message, nrc, nrceast, nrcwest, reqphoto) values(?,?,?,?,?,?,?,?,?)";
            ps = conn.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, address);
            ps.setString(3, phone);
            ps.setString(4, email);
            ps.setString(5, mess);
            ps.setString(6, nrc);
            ps.setString(7, filePaths[0]); 
            ps.setString(8, filePaths[1]); 
            ps.setString(9, filePaths[2]);
            
            int rowInserted = ps.executeUpdate();
            if (rowInserted > 0) {
            	
            	session.setAttribute("reqname",name);
            	req.setAttribute("message","Request Registration Successful  "+name);
                RequestDispatcher dispatcher = req.getRequestDispatcher("requestform.jsp");
                dispatcher.include(req, resp);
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

    private String saveFile(Part part, String uploadPath) throws IOException {
        if (part != null && part.getSubmittedFileName() != null && !part.getSubmittedFileName().isEmpty()) {
            String fileName = part.getSubmittedFileName();
            String savePath = uploadPath + File.separator + fileName;
            part.write(savePath);
            return UPLOAD_DIR + File.separator + fileName;
        }
        return null;
    }
}