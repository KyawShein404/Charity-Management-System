<!DOCTYPE html>
<html lang="en">
<head>
<style>body {
    font-family: Arial, sans-serif;
    background-color: #fff;
    margin: 0;
    padding: 0;
    
}

header {
    background-color: #33fff5;
     color: #fff;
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



nav ul li a {
        background-color: #0f8a89;
        text-decoration: none;
    }

.nav-item {
    position: relative;
}

.nav-item > a {
    color: #fff;
    text-decoration: none;
    padding: 10px 20px;
    display: block;
    font-weight: bold;
    border-radius: 20px;
}

.nav-item:hover > a {
    background-color: #0fbab9;
}

.dropdown-menu {
    display: none;
    position: absolute;
    background-color: #0f8a89;
    list-style-type: none;
    padding: 10px 12px;
    border-radius: 20px;
    margin: 0;
    top: 100%;
    left: 0;
    z-index: 1;
}

.dropdown-menu li {
    padding: 10px 10px;
     
    
}

.dropdown-menu li a {
    color: #fff;
    text-decoration: none;
    
    
}

.dropdown-menu li a:hover {

 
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
    text-decoration: solid #444;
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
                    <a href="donateform.jsp">Donate</a>
                    <ul class="dropdown-menu">
                        <li><a href="moneyReg.jsp">Money</a></li>
                        <li><a href="foodReg.jsp">Food</a></li>
                    </ul>
                </li>
                <li class="nav-item dropdown"><a href="${pageContext.request.contextPath}/moneyList4">Money_Donor Lists</a></li>
                <li class="nav-item dropdown"><a href="${pageContext.request.contextPath}/FoodList1">Food_Donor Lists</a></li>
                <li class="nav-item dropdown"><a href='LogOut1'>Log Out</a></li>
            </ul>
        </nav>
    </header>
</body>
</html>
