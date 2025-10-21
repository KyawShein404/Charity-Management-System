<!DOCTYPE html>
<html lang="en">
<head>
<style>body {
    font-family: Arial, sans-serif;
    background-color: #50747e;
    margin: 0;
    padding: 0;
    
}

header {
    background-color: #333;
    
    color: #c0d91afc;
    padding: 10px 0;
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

.nav-item {
    position: relative;
}

.nav-item > a {
    color: #1ad9cffc;
    text-decoration: none;
    padding: 10px 20px;
    display: block;
    font-weight: bold;
}

.nav-item:hover > a {
    background-color: #575757;
}

.dropdown-menu {
    display: none;
    position: absolute;
    background-color: #333;
    list-style-type: none;
    padding: 0;
    margin: 0;
    border-radius: 5px;
    top: 100%;
    left: 0;
    z-index: 1;
}

.dropdown-menu li {
    padding: 10px 20px;
}

.dropdown-menu li a {
    color:#1ad9cffc;
    text-decoration: none;
}

.dropdown-menu li a:hover {
    background-color: #575757;
}

.nav-item:hover .dropdown-menu {
    display: block;
}

main {
    padding: 20px;
    text-align: center;
    text-decoration: solid;
    
}
.main p{
    text-decoration: solid #0c1206ec;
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
                <li class="nav-item dropdown">
                    <a href="#">Profile</a>
                    <ul class="dropdown-menu">
                        <li><a href="viewEmployee.jsp">View Employee</a></li>
                        <li><a href="insertEmployee.jsp">Insert Employee</a></li>
                       
                    </ul>
                </li>
                <li class="nav-item dropdown"><a href="volunteering.jsp">Volunteer</a></li>
                <li class="nav-item dropdown"><a href="contactus.jsp">Contact Us</a></li>
                <li class="nav-item dropdown"><a href="aboutus.jsp">About Us</a></li>
                <li class="nav-item dropdown"><a href="Home.jsp">Log Out</a></li>
            </ul>
        </nav>
    </header>
</body>
</html>
