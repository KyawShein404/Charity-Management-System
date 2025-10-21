<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>


<html>
<head>
    <title>Money Donation List</title>
    <style>
        body {
            background-size: cover;
            background-repeat: no-repeat;
            background-position: center;
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f5f5f5;
            color: #333;
        }

        h1 {
            text-align: center;
            color: #009879;
            margin-top: 20px;
            font-size: 2em;
        }

        .styled-table {
            border-collapse: collapse;
            margin: 25px auto;
            font-size: 1em;
            min-width: 90%;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.15);
            background-color: #ffffff;
        }

        .styled-table thead tr {
            background-color: #009879;
            color: #ffffff;
            text-align: center;
        }

        .styled-table th,
        .styled-table td {
            padding: 12px 15px;
            text-align: center;
            vertical-align: middle;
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

        .styled-table img {
            border-radius: 10px;
            border: 2px solid #ddd;
            padding: 5px;
            background-color: #f9f9f9;
        }

        h1 + h1 {
            color: #333;
            font-size: 1.5em;
            margin-top: 40px;
        }
        
        @media (max-width: 768px) {
            .styled-table {
                font-size: 0.9em;
            }
            h1 {
                font-size: 1.5em;
            }
        }
    </style>
</head>
<body>
    <%@ include file="adminheader.jsp" %>
    <h1>Money Donation List</h1>
    <form action="run" method="get">
        <table class="styled-table" border="1">
        <thead>
        <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Address</th>
        <th>Phone</th>
        <th>Email</th>
        <th>Nrc</th>
        <th>Nrc_Front</th>
        <th>Nrc_Back</th>
        <th>Request About Photo</th>
        <th>Information of Request</th>
        <th>Status</th>
        <th>Actions</th>
    </tr>
</thead>
<c:forEach var="req" items="${requestList}">
    <tr>
        <td>${req.id}</td>
        <td>${req.name}</td>
        <td>${req.address}</td>
        <td>${req.phone}</td>
        <td>${req.email}</td>
        <td>${req.nrc}</td>
        <td><img src="${req.nrceast}" width="100px" height="100px"></td>
        <td><img src="${req.nrcwest}" width="100px" height="100px"></td>
        <td><img src="${req.reqphoto}" width="100px" height="100px"></td>
        <td>${req.message}</td>
        <td>${req.status}</td>
        <td>
            </c:forEach>
        </tbody>
        </table>
    </form>
    
    <h1>Total Donation Amount: ${tolalAmount} Kyats</h1>
</body>
</html>
