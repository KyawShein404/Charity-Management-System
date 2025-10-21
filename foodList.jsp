<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.sql.*" %>

<html>
<head>
    <title>Food Donation List</title>
    <style>
        body {
            background-size: cover;
            background-repeat: no-repeat;
            background-position: center;
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            color: #333;
        }

        h1 {
            text-align: center;
            color: #0f8a89;
            margin-top: 20px;
            font-size: 2em;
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
            margin: 20px auto;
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
            padding: 10px 10px;
            text-align: center;
            vertical-align: middle;
        }

        .styled-table tbody tr:nth-of-type(even) {
            background-color: #f3f3f3;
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
        .search-box input[type="submit"]{
        background-color: greenyellow;
        font-size:18px;
        }
        
        .search-box input{
        width:20%;
        height:5%;
        border-radius:22px;
        
        font-size:16px;
        }
        .search-box select{
        width:5%;
        height:5%;
        border-radius:22px;
       
        font-size:16px;
        }
        .search-box label{
        font-size:18px;
        }
        
        
    </style>

    <script type="text/javascript">
        function confirmDelete(foodid) {
            var confirmation = confirm("Are you sure you want to delete this record?");
            if (confirmation) {
                window.location.href = "foodList.jsp?action=Delete&foodid=" + foodid;
            }
        }
    </script>
</head>
<body>
    <%@ include file="adminheader.jsp" %>
    <h1>Food Donation List</h1>

    <!-- Search Form -->
    <form action="foodList.jsp" method="get">
        <div class="search-box">
            <label for="searchField">Search By:</label>
            <select id="searchField" name="searchField">
                <option value="name">Name</option>
                <option value="email">Email</option>
                <option value="phone">Phone</option>
            </select>
            <input type="text" id="searchValue" name="searchValue" placeholder="Enter search term">
            <input type="submit" value="Search" id="submit">
        </div>
    </form>

    <%
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        String action = request.getParameter("action");
        String foodid = request.getParameter("foodid");  // Correct foodid parameter
        String searchField = request.getParameter("searchField");
        String searchValue = request.getParameter("searchValue");

        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost/Project", "root", "root");

            // Update the status if the action is "Update"
            if ("Update".equals(action) && foodid != null) {
                String updateQuery = "UPDATE fooddonor SET status = 1 WHERE foodid = ?";
                ps = conn.prepareStatement(updateQuery);
                ps.setInt(1, Integer.parseInt(foodid));
                ps.executeUpdate();
            }

            // Delete the record if the action is "Delete" and status is 0
            if ("Delete".equals(action) && foodid != null) {
                String deleteQuery = "DELETE FROM fooddonor WHERE foodid = ? AND status = 0";
                ps = conn.prepareStatement(deleteQuery);
                ps.setInt(1, Integer.parseInt(foodid));
                ps.executeUpdate();
            }

            // Prepare query based on search criteria
            String query = "SELECT * FROM fooddonor";
            if (searchField != null && searchValue != null && !searchValue.trim().isEmpty()) {
                query += " WHERE " + searchField + " LIKE ?";
            }
            ps = conn.prepareStatement(query);
            
            if (searchField != null && searchValue != null && !searchValue.trim().isEmpty()) {
                String searchPattern = "%" + searchValue + "%";
                ps.setString(1, searchPattern);
            }

            rs = ps.executeQuery();
    %>

    <table class="styled-table" border="1">
        <thead>
            <tr>
                <th>Donor Name</th>
                <th>Email</th>
                <th>Phone</th>
                <th>Address</th>
                <th>Donate Date</th>
                <th>Donor NRC</th>
                <th>Donate Food Type</th>
                <th>Donate Food Amount</th>
                <th>Donor Description</th>
                <th>Status</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <%
                while (rs.next()) {
                    int foodId = rs.getInt("foodid");
                    String name = rs.getString("name");
                    String email = rs.getString("email");
                    String phone = rs.getString("phone");
                    String address = rs.getString("address");
                    String donateDate = rs.getString("donateDate");
                    String nrc = rs.getString("nrc");
                    String foodType = rs.getString("foodType");
                    int amount = rs.getInt("amount");
                    String description = rs.getString("description");
                    int status = rs.getInt("status");
            %>
            <tr>
                <td><%= name %></td>
                <td><%= email %></td>
                <td><%= phone %></td>
                <td><%= address %></td>
                <td><%= donateDate %></td>
                <td><%= nrc %></td>
                <td><%= foodType %></td>
                <td><%= amount %></td>
                <td><%= description %></td>
                <td><%= (status == 1) ? "Successfully Accepted" : "Pending" %></td>
                <td>
                    <% if (status == 0) { %>
                        <a href="foodList.jsp?action=Update&foodid=<%= foodId %>">Approve</a>
                    <% } else { %>
                        <a href="javascript:void(0);" style="color:grey; cursor:default;">Approved</a>
                    <% } %>
                    <a href="javascript:void(0);" onclick="confirmDelete(<%= foodId %>)">Delete</a>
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
