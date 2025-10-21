<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.sql.*, javax.servlet.*, javax.servlet.http.*" %>
<html>
<head>
    <title>User Request List</title>
    <style>
        body {
            background-image: url('#');
            background-size: cover;
            background-repeat: no-repeat;
            background-position: center;
            background-color:#0f8a89;
        }

        h1 {
            text-align: center;
            color: #0f8a89;
            margin-top: 10px;
            font-size: 2em;
        }

        .main {
            background-color: #6eebde;
        }

        #search-box {
            width: 25%;
            height: 40px;
            border-radius: 20px;
            padding-left: 10px;
            font-size: 1em;
            border: 1px solid #ccc;
        }

        #submit {
            border-radius: 10px;
            width: 100px;
            height: 40px;
            background-color: #009879;
            color: white;
            font-size: 1em;
            border: none;
            cursor: pointer;
        }

        .search {
            margin-bottom: 30px;
            text-align: center;
            margin-top: 15px;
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
        .style-table{
        
        background-color: #0f8a89;
        }

        .styled-table thead tr {
            background-color: #0f8a89;
            color: #ffffff;
            text-align: center;
        }

        .styled-table th,
        .styled-table td {
            padding: 12px 15px;
            text-align: center;
        }

        .styled-table tbody tr {
            border-bottom: 2px solid #dddddd;
        }

        .styled-table tbody tr:nth-of-type(even) {
            background-color: #f3f3f3;
        }

        .styled-table tbody tr:last-of-type {
            border-bottom: 2px solid #009879;
        }

        .styled-table tbody tr.active-row {
            font-weight: bold;
            color: #009879;
        }

        a {
            text-decoration: none;
            color: #0f8a89;
            font-size: 12px;
        }

        a:hover {
            color: #0f8a89;
        }

      
        .styled-table th, 
        .styled-table td {
            padding: 9px 13px;
            text-align: center;
            vertical-align: middle;
            font-size: 15px;
        }

        .styled-table tbody tr:hover {
            background-color: #f1f1f1;
        }

   
        .styled-table img {
            border-radius: 10px;
            border: 2px solid #ddd;
            padding: 5px;
            background-color: #f9f9f9;
        }

       
        @media (max-width: 768px) {
            .styled-table {
                font-size: 0.8em;
            }

            h1 {
                font-size: 1.5em;
                color: #0f8a89;
            
        }
        
         .font {
        font-size: 50%; /* Increase the font size */
        font-weight: bold;
        color: #333; /* Optionally, you can also adjust the color */
    }
        
    </style>
    <script type="text/javascript">
        function confirmDelete(id) {
            var confirmation = confirm("Are you sure you want to delete this record?");
            if (confirmation) {
                window.location.href = "requestList?action=Delete&id=" + id;
            }
        }
    </script>
</head>
<body>

    <%@ include file="adminheader.jsp" %>
    <h1>User Request List</h1>

  <%
    Connection conn = null;
    PreparedStatement ps = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost/Project", "root", "root");
       
        String sql = "select sum(amount) from moneydonor where status=1";
        String sql2 = "select sum(status) from requestregister";
        ps = conn.prepareStatement(sql);
        ResultSet rs=ps.executeQuery();
        int totalAmount=0;
        int remain=0;
        if(rs.next()) {
        	totalAmount=rs.getInt(1);
        	System.out.println("Total1="+totalAmount);
        }
        ps = conn.prepareStatement(sql2);
        ResultSet rs2=ps.executeQuery();
        int totalAmountReq=0;
        if(rs2.next()) {
        	totalAmountReq=rs2.getInt(1);
        	System.out.println("Total2="+totalAmountReq);
        }
    
        remain=totalAmount-totalAmountReq;
        System.out.println("Remain="+remain);
    %>
    <td><h2><strong class="font">Remain Amount:<%=remain%></strong></h2></td>
    <%} catch (Exception e) {
        e.printStackTrace();
        out.println("<p>Error updating request: " + e.getMessage() + "</p>");
    }
   %>


    <form action="run" method="get">
        <table class="styled-table" border="1">
            <thead>
                <tr>
                    
                    <th>Name</th>
                    <th>Address</th>
                    <th>Phone</th>
                    <th>Email</th>
                    <th>Nrc</th>
                    <th>Nrc_Front</th>
                    <th>Nrc_Back</th>
                    <th>Request About Photo</th>
                    <th>Description</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:set var="totalAmount" value="0" />
                <c:forEach var="req" items="${requestList}">
                    <tr>
                        
                        <td>${req.name}</td>
                        <td>${req.address}</td>
                        <td>${req.phone}</td>
                        <td>${req.email}</td>
                        <td>${req.nrc}</td>
                        <td><img src="${req.nrceast}" width="100px" height="100px"></td>
                        <td><img src="${req.nrcwest}" width="100px" height="100px"></td>
                        <td><img src="${req.reqphoto}" width="100px" height="100px"></td>
                        <td>${req.message}</td>
                        <td>
                            ${req.status}
                            <c:set var="totalAmount" value="${totalAmount + req.status}" />
                        </td>
                        <td>
                            <a href="approach.jsp?action=Update&id=${req.id}">Approve</a>
                            <a href="javascript:void(0);" onclick="confirmDelete(${req.id})">Delete</a>
                        </td>
                    </tr>
                </c:forEach>
                <tr>
                    <td colspan="10" style="text-align:right;"><h2><strong class="strong">Total Amount:</strong></h2></td>
                    <td><h2><strong class="strong">${totalAmount}</strong></h2></td>
                 
                </tr>
            </tbody>
        </table>
    </form>

    <% 
    
    
    
    String action = request.getParameter("action");

    // Store the id in session if it's passed in the request
    String id = request.getParameter("id");
    if (id != null) {
        session.setAttribute("requestId", id);
    }

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost/Project", "root", "root");

        if (action != null && action.equals("Delete")) {
            // Use the id from the session if available
            id = (String) session.getAttribute("requestId");

            if (id != null) {
                // Handle deletion logic
                String deleteSQL = "DELETE FROM requestregister WHERE id = ? and status=0";
                ps = conn.prepareStatement(deleteSQL);
                ps.setInt(1, Integer.parseInt(id));

                int rowsAffected = ps.executeUpdate();
                if (rowsAffected > 0) {
                    out.println("<p>Record with ID " + id + " was successfully deleted.</p>");
                } else {
                    out.println("<p>No record found with ID " + id + ".</p>");
                }
            } else {
                out.println("<p>Error: No request ID found in session.</p>");
            }
        }

        // Calculate remaining amount
        String sql = "SELECT SUM(amount) FROM moneydonor WHERE status=1";
        String sql2 = "SELECT SUM(status) FROM requestregister";
        ps = conn.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();
        int totalAmount = 0;
        int remain = 0;
        if (rs.next()) {
            totalAmount = rs.getInt(1);
        }
        
        
        ps = conn.prepareStatement(sql2);
        ResultSet rs2 = ps.executeQuery();
        int totalAmountReq = 0;
        if (rs2.next()) {
            totalAmountReq = rs2.getInt(1);
        }

        remain = totalAmount - totalAmountReq;
        
    %>
    
   <h2> <strong class="font">Remaining Balance: <%= remain %></strong><h2>
 
    <% 
    } catch (Exception e) {
        e.printStackTrace();
        out.println("<p>Error retrieving data: " + e.getMessage() + "</p>");
    } finally {
        if (ps != null) ps.close();
        if (conn != null) conn.close();
    }
    %>
</body>
</html>


