<%@ page import="java.sql.*, java.io.*, javax.servlet.*, javax.servlet.http.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    // Get form parameters
    String id = request.getParameter("id");
    String name = request.getParameter("name");
    String address = request.getParameter("address");
    String phone = request.getParameter("phone");
    String email = request.getParameter("email");
    String nrc1 = request.getParameter("nrc1");
    String nrc2 = request.getParameter("nrc2");
    String nrc = nrc1 + "/" + nrc2;
    String message = request.getParameter("message");

    // File upload paths
    String nrcFrontFileName = null;
    String nrcBackFileName = null;
    String reqPhotoFileName = null;
    String videoFileName = null;

    // Get the real path to save the uploaded files
    String filePath = getServletContext().getRealPath("/uploads/");

    try {
        // Create the directory if it doesn't exist
        File file = new File(filePath);
        if (!file.exists()) {
            file.mkdirs();
        }

        // Handling NRC front photo upload
        Part nrcFrontPart = request.getPart("nrcFront");
        if (nrcFrontPart != null && nrcFrontPart.getSize() > 0) {
            nrcFrontFileName = new File(nrcFrontPart.getSubmittedFileName()).getName();
            nrcFrontPart.write(filePath + File.separator + nrcFrontFileName);
        }

        // Handling NRC back photo upload
        Part nrcBackPart = request.getPart("nrcBack");
        if (nrcBackPart != null && nrcBackPart.getSize() > 0) {
            nrcBackFileName = new File(nrcBackPart.getSubmittedFileName()).getName();
            nrcBackPart.write(filePath + File.separator + nrcBackFileName);
        }

        // Handling requester's photo upload
        Part reqPhotoPart = request.getPart("reqPhoto");
        if (reqPhotoPart != null && reqPhotoPart.getSize() > 0) {
            reqPhotoFileName = new File(reqPhotoPart.getSubmittedFileName()).getName();
            reqPhotoPart.write(filePath + File.separator + reqPhotoFileName);
        }

        // Handling video upload (optional)
        Part videoPart = request.getPart("video");
        if (videoPart != null && videoPart.getSize() > 0) {
            videoFileName = new File(videoPart.getSubmittedFileName()).getName();
            videoPart.write(filePath + File.separator + videoFileName);
        }

        // JDBC connection
        Class.forName("com.mysql.jdbc.Driver");
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost/Project", "root", "root");

        String sql;
        if (id != null && !id.isEmpty()) {
            // Update existing record
            sql = "UPDATE requestregister SET name=?, address=?, phone=?, email=?, nrc=?, nrceast=?, nrcwest=?, reqphoto=?, message=? WHERE id=?";
        } else {
            // Insert new record
            sql = "INSERT INTO requestregister (name, address, phone, email, nrc, nrceast, nrcwest, reqphoto, message) VALUES ( ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        }

        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, name);
        ps.setString(2, address);
        ps.setString(3, phone);
        ps.setString(4, email);
        ps.setString(5, nrc);
        ps.setString(6, nrcFrontFileName);
        ps.setString(7, nrcBackFileName);
        ps.setString(8, reqPhotoFileName);
       
        ps.setString(9, message);

        if (id != null && !id.isEmpty()) {
            ps.setInt(11, Integer.parseInt(id));
        }

        int result = ps.executeUpdate();

        if (result > 0) {
            out.println("<h2>Request registered successfully!</h2>");
        } else {
            out.println("<h2>Failed to register request. Please try again.</h2>");
        }

        ps.close();
        conn.close();

    } catch (Exception e) {
        e.printStackTrace();
        out.println("<h2>Something went wrong: " + e.getMessage() + "</h2>");
    }
%>
<a href="registration_form.jsp">Go back to form</a>
