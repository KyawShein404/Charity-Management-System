<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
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
        }

        h1 {
            text-align: center;
            color: #333;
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
            background-color: #009879;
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
    </style>

    <script type="text/javascript">
        function confirmDelete(mid) {
            var confirmation = confirm("Are you sure you want to delete this record?");
            if (confirmation) {
                window.location.href = "MoneyDeleteServlet?action=Delete&mid=" + mid;
            }
        }
    </script>
</head>
<body>
    <%@ include file="adminheader.jsp" %>
    <h1>Money Donation List</h1>
    <div class="search">
        <form action="MoneySearchServlet" method="get">
            <input type="text" id="search-box" name="search" placeholder="Search by Name or NRC">
            <input type="submit" id="submit" value="Search">
        </form>
    </div>
    <form action="run" method="get">
        <table class="styled-table" border="1">
            <thead>
                <tr>
                    <th>ID</th>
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
                <c:forEach var="mon" items="${moneyList}">
                    <tr>
                        <td>${mon.mid}</td>
                        <td>${mon.name}</td>
                        <td>${mon.email}</td>
                        <td>${mon.address}</td>
                        <td>${mon.phone}</td>
                        <td>${mon.donateDate}</td>
                        <td>${mon.nrc}</td>
                        <td>${mon.amount}</td>
                        <td><img src="${mon.recPart}" width="100px" height="100px"></td>
                        <td>${mon.description}</td>
                        <td>
                            <c:choose>
                                <c:when test="${mon.status == 1}">
                                    Approved
                                </c:when>
                                <c:otherwise>
                                    Pending
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <c:choose>
                                <c:when test="${mon.status == 0}">
                                    <a href="UpdateMoneyServlet?action=Update&mid=${mon.mid}">Approve</a>
                                </c:when>
                                <c:otherwise>
                                    <a href="javascript:void(0);" style="color:grey; cursor:default;">Approved</a>
                                </c:otherwise>
                            </c:choose>
                            <a href="javascript:void(0);" onclick="confirmDelete(${mon.mid})">Delete</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </form>
</body>
</html>
