<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <style>
        body {
            background-image: url('#');
            background-size: cover;
            background-repeat: no-repeat;
            background-position: center;
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }
       
        .main {
            background-color: #f5f5f5;
            padding: 20px;
            margin: 20px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        .styled-table {
            border-collapse: collapse;
            margin: 25px 0;
            font-size: 0.9em;
            font-family: sans-serif;
            min-width: 100%;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.15);
        }

        .styled-table thead tr {
            background-color: #0f8a89;
            color: #ffffff;
            text-align: left;
        }

        .styled-table th,
        .styled-table td {
            padding: 12px 15px;
        }

        .styled-table tbody tr {
            border-bottom: 4px solid #fff;
        }

        .styled-table tbody tr:nth-of-type(even) {
            background-color: #fff;
        }

        .styled-table tbody tr:last-of-type {
            border-bottom: 4px solid 07bab9 ;
        }

        .styled-table tbody tr.active-row {
            font-weight: bold;
            color: #009879;
        }
    </style>
    <script type="text/javascript">
            function confirmDelete(id) {
                var confirmation = confirm("Are you sure you want to delete this record?");
                if (confirmation) {
                    window.location.href = "UserdeleteServlet?action=Delete&id=" + id;
                }
            }
        </script>
</head>
<body>
    <%@ include file="adminheader.jsp" %>
    <center>
     <h1>User List</h1>
     </center>
    <div class="main">
        <form action="run" method="get">
            	 
            
            <table class="styled-table">
                <thead>
                    <tr>
                       
                        <th>User Name</th>
                        <th>User_Phone</th>
                        <th>User_Email</th>
                        <th>User Login Password</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="user" items="${userList}">
                        <tr>
                          
                            <td>${user.name}</td>
                            <td>${user.phone}</td>
                            <td>${user.email}</td>
                            <td>${user.password}</td> 
                            <td>
                                <a href="javascript:void(0);" onclick="confirmDelete(${user.id})">Delete</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </form>
   
</body>
</html>
