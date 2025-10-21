<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Food Donation System - Admin Page</title>
    <style>
        /* Global Styles */
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #33fff5;
            color: #333;
        }

        header {
            background-color: #33fff5;
            color: #333;
            padding: 1.5em;
            text-align: center;
            border-bottom-left-radius: 15px;
            border-bottom-right-radius: 15px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        header h1 {
            margin: 0;
            font-size: 2em;
            color: #0f8a89;
        }

        /* Navigation Styles */
        nav {
            margin-top: 1em;
        }

        nav ul {
            list-style: none;
            display: flex;
            justify-content: center;
            padding: 0;
            margin: 0;
        }

        nav ul li {
            margin: 0 15px;
            position: relative;
        }

        nav ul li a {
            text-decoration: none;
            font-size: 1em;
            padding: 10px 15px;
            color: #333;
            background-color:  #0fbab9 ;
            border-radius: 20px;
            transition: background-color 0.3s ease, color 0.3s ease;
        }

        nav ul li a:hover {
            background-color:  #0f8a89;
            color: #fff;
        }

       
        .dropdown-menu {
            display: none;
            position: absolute;
            background-color: #0f8a89;
            list-style-type: none;
            padding: 0;
            margin: 0;
            top: 100%;
            left: 0;
            border-radius: 5px;
            z-index: 1;
        }

        .dropdown-menu li {
            width: 100%;
        }

        .dropdown-menu li a {
            padding: 10px 15px;
            display: block;
            color: #333;
            text-decoration: none;
            transition: background-color 0.3s ease, color 0.3s ease;
        }

        .dropdown-menu li a:hover {
            background-color: #;
            color: #fff;
        }

        .nav-item:hover .dropdown-menu {
            display: block;
        }

        /* Main Content Styles */
        main {
            padding: 2em;
            text-align: center;
        }

        .content-link {
            text-decoration: none;
            font-size: 1.5em;
            background-color: #0f8a89;
            color: #333;
            padding: 15px 30px;
            border-radius: 10px;
            display: inline-block;
            margin-top: 2em;
            transition: background-color 0.3s ease, color 0.3s ease;
        }

        .content-link:hover {
            background-color: #2d6d6c2;
            color: #fff;
        }
    </style>
</head>
<body>
    <header>
        <h1>Admin Dashboard</h1>
        <nav>
            <ul>
                <li><a href="adminpage.jsp">Home</a></li>
                <li><a href="${pageContext.request.contextPath}/requestList">Request Lists</a></li>
                
                <li><a href="${pageContext.request.contextPath}/foodList">Food Donation Lists</a></li>
                <li><a href="moneyList.jsp">Money Donation Lists</a></li>
                <li class="nav-item">
                    <a href="#">Volunteer</a>
                    <ul class="dropdown-menu">
                        <li><a href="${pageContext.request.contextPath}/volunteer2">Volunteer Lists</a></li>
                        <li><a href="volunteerregister.jsp">Add New Volunteer</a></li>
                    </ul>
                </li>
                <li><a href="${pageContext.request.contextPath}/acclist1">User Lists</a></li>
                <li><a href="${pageContext.request.contextPath}/feedbacklist2">Feedback Lists</a></li>
                <li><a href='LogOut1'>LogOut</a></li>
            </ul>
        </nav>
    </header>
    <main>
        <!-- Main content goes here -->
    </main>
</body>
</html>
