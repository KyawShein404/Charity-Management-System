<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Money Donation List</title>
    <style>
        body {
            background-color: #f5f5f5;
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }

        h1 {
            text-align: center;
            color: #333;
            margin-top: 20px;
            font-size: 2em;
        }

        .main {
            background-color: #f5f5f5;
            margin: 0 auto;
            padding: 20px;
            width: 90%;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.15);
            background-color: #ffffff;
        }

        .styled-table {
            border-collapse: collapse;
            margin: 25px 0;
            font-size: 1em;
            min-width: 100%;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.15);
        }

        .styled-table thead tr {
            background-color: #009879;
            color: #ffffff;
            text-align: left;
        }

        .styled-table th,
        .styled-table td {
            padding: 12px 15px;
            text-align: center;
        }

        .styled-table tbody tr {
            border-bottom: 1px solid #dddddd;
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
            color: #009879;
            font-weight: bold;
        }

        a:hover {
            color: #005f5f;
        }
    </style>
</head>
<%@include file="donateheader.jsp"%>
<body>
    <div class="main">
        <h1>Food Donation List</h1>
        <table class="styled-table">
            <thead>
                <tr>
                    <th>Food_Donor Name</th>
                    <th>Food_Donor Address</th>
                    <th>Donate Date</th>
                    <th>Food Amount</th>
                    <th>Food_Donor Description</th>
                    
                </tr>
            </thead>
            <tbody>
                <c:forEach var="food" items="${fooddonorList}">
                    <tr>
                        <td>${food.name}</td>
                        <td>${food.address}</td>
                        <td>${food.donateDate}</td>
                        <td>${food.amount}</td>
                        <td>${food.description}</td>
                        
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>
