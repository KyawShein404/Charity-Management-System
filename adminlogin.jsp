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
            background-color: #6eebde;
            display: flex;
            height: 100vh;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }

        .container {
            display: flex;
            width: 80%;
            height: 80%;
            max-width: 1200px;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 2px;
            color: #0f8a89;
        }

        .image-section {
            flex: 1;
            background: url('d1.jpg') no-repeat center center;
            background-size: cover;
            position: relative;
        }

        .form-section {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            background: rgba(255, 255, 255, 0.9);
            
        }

        #login-form {
            width: 100%;
            max-width: 400px;
            padding: 20px;
            border: 1px solid #ccc;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            background: #fff;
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

        input[type="text"], input[type="password"] {
            width: 90%;
            height: 40px;
            margin-bottom: 20px;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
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
            background-color:#0fbab9;
        }

        .social {
            margin-top: 30px;
            display: flex;
            justify-content: space-between;
        }

        .social div {
            width: 48%;
            padding: 10px;
            background-color: #4CAF50;
            color: #fff;
            text-align: center;
            border-radius: 30px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .social div:hover {
            background-color: #3e8e41;
        }

        .social i {
            margin-right: 4px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="image-section"></div>
        <div class="form-section">
            <form id="login-form" action="adLogin1" method="post">
                <h2>Admin Login</h2>
                <label for="username">Username:</label>
                <input type="text" id="username" name="name" placeholder="Enter your username">
                
                <label for="password">Password:</label>
                <input type="password" id="password" name="pass" placeholder="Enter your password">
                <input type="submit" value="Login">
                
                
            </form>
        </div>
    </div>
</body>
</html>
