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
    background-color: lightcyan;
        color:#f7f7f7;
        padding: 1em;
        text-align: center;
    border-radius: 20px;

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
        background-color: skyblue;
        text-decoration: none;
    border-radius: 50px;
    }
.nav-item {
    position: relative;
}

.nav-item > a {
    color: darkblue;
    text-decoration: none;
    padding: 10px 20px;
    display: block;
    font-weight: bold;
}

.nav-item:hover > a {
    background-color: dodgerblue;
}

.dropdown-menu {
    display: none;
    position: absolute;
    background-color: skyblue;
    list-style-type: none;
    padding: 0;
    margin: 0;
    top: 100%;
    left: 0;
    z-index: 1;
}

.dropdown-menu li {
    padding: 5px 5px;
}

.dropdown-menu li a {
    color: darkblue;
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
        
        <li class="nav-item dropdown"><a href="viewUserRequestList.jsp">Request List</a></li> 
        <li class="nav-item dropdown"><a href='LogOut1'>LogOut</a></li>
        
       
        
        </li>
    </ul>
</nav>
</header>
</body>
</html>
