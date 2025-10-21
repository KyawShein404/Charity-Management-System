<%@ page import="java.sql.*, javax.servlet.*, javax.servlet.http.*, java.util.*" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
    <title>Approach Request</title>
    <style>
        body {
            background-color: lightcyan;
            font-family: Arial, sans-serif;
        }

        form {
            width: 50%;
            margin: 40px auto;
            padding: 20px;
            background-color: #fdfdfd;
            border: 1px solid #ccc;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
        }

        h1 {
            text-align: center;
            color: #333;
            font-size: 24px;
            margin-bottom: 20px;
        }

        label {
            display: block;
            font-size: 16px;
            margin-bottom: 5px;
            color: #555;
        }

        input[type="number"], textarea {
            width: calc(100% - 20px);
            padding: 10px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
            font-size: 14px;
            background-color: #fafafa;
        }

        input[type="submit"] {
            width: 30%;
            height: 45px;
            background-color: #4CAF50;
            color: white;
            font-size: 16px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-top: 20px;
        }

        input[type="submit"]:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>
<form action="approach.jsp" method="post">
    <h1>Donate Request</h1>

    <!-- Hidden input to carry the request ID -->
    <input type="hidden" name="id" value="${param.id}">

    <label for="amount">Input Money Amount:</label>
    <input type="number" id="amount" name="amount" required>

    <center>
        <input type="submit" name="action" value="Donate">
    </center>

    <%
    
    
        String action = request.getParameter("action");
        String reqid = request.getParameter("id");
        

        // Check if the request has already been updated in this session
        if ("Donate".equals(action) && reqid != null && session.getAttribute("updated_" + reqid) == null) {
            Connection conn = null;
            PreparedStatement ps = null;

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection("jdbc:mysql://localhost/Project", "root", "root");

                // Get form parameters
                int amount = Integer.parseInt(request.getParameter("amount"));

                String sql = "SELECT SUM(amount) FROM moneydonor WHERE status=1";
                String sql2 = "SELECT SUM(status) FROM requestregister";
                ps = conn.prepareStatement(sql);
                ResultSet rs = ps.executeQuery();
                int totalAmount = 0;
                if (rs.next()) {
                    totalAmount = rs.getInt(1);
                }

                ps = conn.prepareStatement(sql2);
                ResultSet rs2 = ps.executeQuery();
                int totalAmountReq = 0;
                if (rs2.next()) {
                    totalAmountReq = rs2.getInt(1);
                }

                if (amount <= (totalAmount - totalAmountReq)) {
                    // Update the request status and other details
                    String updateQuery = "UPDATE requestregister SET status = ? WHERE id = ?";
                    ps = conn.prepareStatement(updateQuery);
                    ps.setInt(1, amount);
                    ps.setInt(2, Integer.parseInt(reqid));
                    ps.executeUpdate();

                    // Mark this request ID as updated in the session
                    session.setAttribute("updated_" + reqid, true);

                    out.println("<p>Request updated successfully. Redirecting...</p>");
                    response.setHeader("Refresh", "2; URL=requestList"); // Redirect after 2 seconds
                } else {
                    out.println("<p>Not enough funds available.</p>");
                }
            } catch (Exception e) {
                e.printStackTrace();
                out.println("<p>Error updating request: " + e.getMessage() + "</p>");
            } finally {
                try {
                    if (ps != null) ps.close();
                    if (conn != null) conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        } else if (session.getAttribute("updated_" + reqid) != null) {
            out.println("<p>This request has already been aprrove. No further  allowed.</p>");
        }
    %>
</form>
</body>
</html>
