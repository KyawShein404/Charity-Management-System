<!DOCTYPE html>
<html lang="en">
<head>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #fff;
        margin: 0;
        padding: 0;
    }

    header {
        background-color: #33fff5;
        color: #333;
        padding: 1em;
        text-align: center;
        border-bottom-left-radius: 20px;
        border-bottom-right-radius: 20px;
    }

    nav {
        max-width: 1200px;
        margin: 0 auto;
    }

    .nav-menu {
        list-style-type: none;
        margin: 0;
        padding: 0;
        display: flex;
        justify-content: space-around;
    }

    nav ul li a {
        background-color: #0f8a89;
        text-decoration: none;
        border-radius: 50px;
        padding: 10px 20px;
        color: #fff;
        font-weight: bold;
        font-style: italic;
        transition: background-color 0.3s ease, color 0.3s ease;
    }

    .nav-item {
        position: relative;
    }

    .nav-item:hover > a {
        background-color: #0f8a89;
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
        z-index: 1;
        border-radius: 5px;
    }

    .dropdown-menu li {
        padding: 10px;
    }

    .dropdown-menu li a {
        color: darkblue;
        text-decoration: none;
        transition: background-color 0.3s ease, color 0.3s ease;
    }

    .dropdown-menu li a:hover {
        background-color: #575757;
        color: #fff;
    }

    .nav-item:hover .dropdown-menu {
        display: block;
    }

    main {
        padding: 20px;
        text-align: center;
    }

    footer {
        background-color: #333;
        color: white;
        text-align: center;
        padding: 10px 0;
        position: fixed;
        bottom: 0;
        width: 100%;
    }
</style>
</head>
<body>
    <header>
        <nav>
            <ul class="nav-menu">
                <li class="nav-item dropdown"><a href="adminlogin.jsp">Admin</a></li>
                <li class="nav-item dropdown"><a href="userlogin.jsp">Donate And Request</a></li>
                <li><a href="${pageContext.request.contextPath}/volunteer4">Our Volunteers</a></li>
                <li class="nav-item dropdown"><a href="contactus.jsp">Contact Us</a></li>
                <li class="nav-item dropdown"><a href="aboutus.jsp">About Us</a></li>
                <li class="nav-item dropdown"><a href="userlogin.jsp">Login</a></li>
            </ul>
        </nav>
    </header><br>
</body>
</html>
