<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login Page</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-color:#6eebde;
            display: flex;
            height: 100vh;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }

        .container {
            display: flex;
            width: 80%;
            max-width: 1200px;
            height: 80%;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
        }

        .image-section {
            flex: 1;
            background: url('d3.jpg') no-repeat center center;
            background-size: cover;
        }

        .form-section {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #fff;
            padding: 20px;
        }

        #login-form {
            max-width: 300px;
            width: 100%;
            padding: 20px;
            border: 2px solid #0f8a89;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        #login-form h2 {
            margin-top: 0;
            text-align: center;
            color: #0f8a89;
        }

        label {
            display: block;
            margin-bottom: 10px;
            color: #0f8a89;
        }

        input[type="text"], input[type="password"], select {
            width: 100%;
            height: 40px;
            margin-bottom: 20px;
            padding: 10px;
            border: 1px solid #0fbab9;
            border-radius: 5px;
            box-sizing: border-box;
        }

        input[type="submit"] {
            width: 100%;
            height: 40px;
            background-color: #0f8a89;
            color: #fff;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 1em;
            transition: background-color 0.3s ease;
        }

        input[type="submit"]:hover {
            background-color: #0fbab9;
            
        }

        form a {
            text-decoration: none;
            color: #0f8a89;
            font-weight: bold;
        }

        form a:hover {
        
            text-decoration: underline;
        }
         .npbutton{
    font-size: 30px;
    text-align: center;
    margin-top: 40px;
    margin-bottom: 0px;
}
.npbutton a{
    text-decoration: none;
    color: darkblue;
    text-align: left;
    padding-left:75px;
}

.npbutton a:hover span{
    color: darkblue;
    box-shadow: 0 0 10px darkblue,
        0 0 20px darkblue,
        0 0 40px darkblue,
        0 0 80px darkblue,
        0 0 120px darkblue,
        0 0 160px darkblue;
    border-radius: 30%;
}
.mes{
margin-top:-670px;
margin-left:0;
}

    </style>
</head>
<body>
<h3 class="mes">${Mes}</h3>
    <div class="container">
    
        <div class="image-section"></div>
        <div class="form-section">
            <form id="login-form" action="userLogin10" method="get">
                <h2>Login</h2>
                <label for="username">Username:</label>
                <input type="text" id="username" name="name" placeholder="Enter your username">
                
                <label for="password">Password:</label>
                <input type="password" id="password" name="pass" placeholder="Enter your password">
                
                <label for="charity">Type Of Charity:</label>
                <select id="charity" name="charity">
                    <option value="DONATE">DONATE</option>
                    <option value="REQUEST">REQUEST</option>
                </select>
                
                <input type="submit" value="Login">
                <h3>Don't have an account?</h3>
                <a href="usercreateacc.jsp">Create Account</a>
         
            </form>
             <div class="npbutton">
        <a href="Home.jsp"><span>Back</span></a>
        </div> 
        </div>
        
    </div>
   
</body>
</html>
