<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page import="DAO.*"%>
<%@page import="Model.*"%>
<%@page import="java.util.*"%>

<html>
<head>
<title>Volunteer List</title>
<style>
    body {
        background-image: url('#');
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

    .main {
        background-color: #f5f5f5;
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

    .styled-table thead tr {
        background-color: #0f8a89;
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

    a {
        text-decoration: none;
        color: #009879;
        font-weight: bold;
    }

    a:hover {
        color: #005f5f;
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
        }
    }
</style>
<script type="text/javascript">
        function confirmDelete(id) {
            var confirmation = confirm("Are you sure you want to delete this record?");
            if (confirmation) {
                window.location.href = "volunteer3?action=DELETE&id=" + id;
            }
        }
    </script>
</head>
<body>
<%@ include file="adminheader.jsp" %>

<h1>Volunteers List</h1>
<form action="run" method="get">
    <table class="styled-table" border="1">
        <thead>
            <tr>
                <th>Name</th>
                <th>Email</th>
                <th>Phone</th>
                <th>NRC</th>
                <th>City</th>
                <th>Image</th>
                <th>Volunteer's Experience</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="vol" items="${VolunteerList}">
                <tr>
                    
                    <td>${vol.name}</td>
                    <td>${vol.email}</td>
                    <td>${vol.phone}</td>
                    <td>${vol.nrc}</td>
                    <td>${vol.city}</td>
                    <td><img src="${vol.image}" width="120px" height="120px"/></td>
                    <td>${vol.performance}</td>
                   
                    <td>
                    <a href="javascript:void(0);" onclick="confirmDelete(${vol.id})">Delete</a>
                        
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</form>
</body>
</html>
