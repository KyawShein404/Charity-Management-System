<%@ page import="java.sql.*" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>User Request List</title>
    <style>
        body {
            background-size: cover;
            background-repeat: no-repeat;
            background-position: center;
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #fff;
        }

        h1 {
            text-align: center;
            color: #0f8a89;
            margin-top: 20px;
            font-size: 2em;
        }

        .search-box {
            text-align: center;
            margin: 20px;
        }

        #submit {
            border-radius: 20px;
            width: 100px;
            height: 40px;
            background-color: #0fbab9;
            color: white;
            font-size: 1em;
            border: none;
            cursor: pointer;
        }

        .styled-table {
            border-collapse: collapse;
            margin: 25px auto;
            font-size: 1em;
            font-family: sans-serif;
            min-width: 90%;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.15);
            background-color: #ffffff;
        }

        .styled-table thead tr {
            background-color: #0fbab9;
            color: #ffffff;
            text-align: center;
        }

        .styled-table th,
        .styled-table td {
            padding: 11px 11px;
            text-align: center;
        }

        .styled-table tbody tr:nth-of-type(even) {
            background-color: #f3f3f3;
        }

        .styled-table tbody tr:last-of-type {
            border-bottom: 2px solid #009879;
        }

        .styled-table img {
            border-radius: 5px;
        }

        a {
            text-decoration: none;
            color: #009879;
            font-weight: bold;
        }

        a:hover {
            color: #005f5f;
        }
        
        
        .search-box {
            text-align: center;
            margin: 20px;
            margin-bottom:5%;
        }
        .search-box input{
        width:20%;
        height:5%;
        border-radius:22px;
        }
        .search-box label{
        font-size:18px;
        }
        
        
    </style>

    <script type="text/javascript">
        function confirmDelete(mid) {
            var confirmation = confirm("Are you sure you want to delete this record?");
            if (confirmation) {
                window.location.href = "moneyList.jsp?action=Delete&mid=" + mid;
            }
        }
    </script>
</head>
<body>
    <%@ include file="adminheader.jsp" %>
    <h1>Money Donation List</h1>

    <!-- Search Form -->
    <form action="moneyList.jsp" method="get">
        <div class="search-box">
            <label for="search">Search:</label>
            <input type="text" id="search" name="search" placeholder="Enter name, email or phone">
            <input type="submit" value="Search" id="submit">
        </div>
    </form>

    <%
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        String action = request.getParameter("action");
        String mid = request.getParameter("mid");
        String search = request.getParameter("search");

        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost/Project", "root", "root");

            // Update the status if the action is "Update"
            if ("Update".equals(action) && mid != null) {
                String updateQuery = "UPDATE moneydonor SET status = 1 WHERE mid = ?";
                ps = conn.prepareStatement(updateQuery);
                ps.setInt(1, Integer.parseInt(mid));
                ps.executeUpdate();
                ps.close(); // Close the statement
            }

            // Delete the record if the action is "Delete"
            if ("Delete".equals(action) && mid != null) {
                String deleteQuery = "DELETE FROM moneydonor WHERE mid = ? AND status = 0";
                ps = conn.prepareStatement(deleteQuery);
                ps.setInt(1, Integer.parseInt(mid));
                ps.executeUpdate();
                ps.close(); // Close the statement
            }

            // Prepare query based on search criteria
            String query = "SELECT * FROM moneydonor";
            if (search != null && !search.trim().isEmpty()) {
                query += " WHERE name LIKE ? OR email LIKE ? OR phone LIKE ?";
            }
            ps = conn.prepareStatement(query);
            
            if (search != null && !search.trim().isEmpty()) {
                String searchPattern = "%" + search + "%";
                ps.setString(1, searchPattern);
                ps.setString(2, searchPattern);
                ps.setString(3, searchPattern);
            }

            rs = ps.executeQuery();
    %>

    <table class="styled-table" border="1">
        <thead>
            <tr>
                <th>Name</th>
                <th>Email</th>
                <th>Address</th>
                <th>Phone</th>
                <th>Donate Date</th>
                <th>Donor NRC</th>
                <th>Pay Amount</th>
                <th>Receipt Photo</th>
                <th>Donor Description</th>
                <th>Status</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <%
                while (rs.next()) {
                    int donationId = rs.getInt("mid");
                    String name = rs.getString("name");
                    String email = rs.getString("email");
                    String address = rs.getString("address");
                    String phone = rs.getString("phone");
                    String donateDate = rs.getString("donateDate");
                    String nrc = rs.getString("nrc");
                    int amount = rs.getInt("amount");
                    String recPart = rs.getString("recPart");
                    String description = rs.getString("description");
                    int status = rs.getInt("status");
            %>
            <tr>
                <td><%= name %></td>
                <td><%= email %></td>
                <td><%= address %></td>
                <td><%= phone %></td>
                <td><%= donateDate %></td>
                <td><%= nrc %></td>
                <td><%= amount %></td>
                <td><img src="<%= recPart %>" width="100px" height="100px"></td>
                <td><%= description %></td>
                <td><%= (status == 1) ? "Successfully Accepted" : "Pending" %></td>
                <td>
                    <% if (status == 0) { %>
                        <a href="moneyList.jsp?action=Update&mid=<%= donationId %>">Approve</a>
                    <% } else { %>
                        <a href="javascript:void(0);" style="color:grey; cursor:default;">Approved</a>
                    <% } %>
                    <a href="javascript:void(0);" onclick="confirmDelete(<%= donationId %>)">Delete</a>
                </td>
            </tr>
            <%
                }
            %>
        </tbody>
    </table>

    <%
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    %>
</body>
</html>
