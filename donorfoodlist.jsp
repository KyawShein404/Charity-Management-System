<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page import="java.util.*" %>
<%@page import="DAO.*" %>
<%@page import="Model.*" %>
<html>
<head>
<title>Donate Food List</title>
<style>
    body {
        background-image: url('food.jpg');
        background-size: cover;
        background-repeat: no-repeat;
        background-position: center;
        font-family: 'Poppins', sans-serif;
        margin: 0;
        padding: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        flex-direction: column;
        min-height: 100vh;
    }

    .main {
        background-color: rgba(255, 255, 255, 0.9);
        border-radius: 15px;
        padding: 20px;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        width: 90%;
        max-width: 1200px;
    }

    h1 {
        text-align: center;
        color: #333;
        margin-bottom: 20px;
        font-size: 2rem;
        text-transform: uppercase;
    }

    .search {
        text-align: center;
        margin: 20px 0;
    }

    #search-box {
        width: 300px;
        height: 40px;
        padding: 10px;
        border-radius: 20px;
        border: 2px solid #009879;
        font-size: 1rem;
        outline: none;
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
    }

    #submit {
        margin-left: 10px;
        border-radius: 10px;
        width: 100px;
        height: 40px;
        border: none;
        background-color: #009879;
        color: #fff;
        font-size: 1rem;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }

    #submit:hover {
        background-color: #007961;
    }

    .styled-table {
        border-collapse: collapse;
        margin: 25px 0;
        font-size: 1rem;
        min-width: 100%;
        box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
        border-radius: 12px;
        overflow: hidden;
    }

    .styled-table thead tr {
        background-color: #009879;
        color: #ffffff;
        text-align: left;
        font-weight: bold;
    }

    .styled-table th,
    .styled-table td {
        padding: 12px 15px;
    }

    .styled-table tbody tr {
        border-bottom: 1px solid #dddddd;
        background-color: #f3f3f3;
    }

    .styled-table tbody tr:nth-of-type(even) {
        background-color: #f9f9f9;
    }

    .styled-table tbody tr:last-of-type {
        border-bottom: 2px solid #009879;
    }

    .styled-table tbody tr.active-row {
        font-weight: bold;
        color: #009879;
    }

    .styled-table tbody tr:hover {
        background-color: #f1f1f1;
        cursor: pointer;
    }

    @media screen and (max-width: 768px) {
        body {
            padding: 10px;
        }

        .main {
            padding: 15px;
        }

        h1 {
            font-size: 1.5rem;
        }

        .styled-table th,
        .styled-table td {
            padding: 8px 10px;
        }
    }
</style>
</head>
<body>
<%@ include file="adminheader.jsp" %>
<div class="main">
    <h1>User List</h1>
    <form action="run" method="get">
        <div class="search">
            <input type="text" id="search-box" placeholder="Search..." />
            <input type="submit" id="submit" value="Search" />
        </div>
        <table class="styled-table">
            <thead>
                <tr>
                    <th>Donate Food_ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Address</th>
                    <th>Phone</th>
                    <th>Donate_Date</th>
                    <th>NRC</th>
                    <th>NRC_Number</th>
                    <th>Type Of Food</th>
                    <th>Quantity</th>
                    <th>Description</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="donorfood" items="${DonorFoodList}">
                    <tr>
                        <td>${donorfood.id}</td>
                        <td>${donorfood.fullname}</td>
                        <td>${donorfood.email}</td>
                        <td>${donorfood.address}</td>
                        <td>${donorfood.phone}</td>
                        <td>${donorfood.donatedate}</td>
                        <td>${donorfood.nrc}</td>
                        <td>${donorfood.nrcno}</td>
                        <td>${donorfood.typeoffood}</td>
                        <td>${donorfood.quantity}</td>
                        <td>${donorfood.description}</td>
                        <td>
                            <%-- <a href="run1?action=EDIT&id=${donorfood.id}">Edit</a>  --%>
                            <%-- <a href="FooddeleteServlet?action=DELETE&id=${donorfood.id}">Delete</a>  --%>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </form>
</div>
</body>
</html>
