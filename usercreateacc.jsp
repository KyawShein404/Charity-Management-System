<!DOCTYPE html>
<html>
<head>
<style>
body {
  background-color: 33fff5;
}

.container {
  background-color: #fff;
  padding: 20px;
  margin: 100px auto;
  font-size:16px;
  width: 300px;
  border-radius: 10px;
  box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.2);
}

h1 {
  text-align: center;
  margin-botton: 16px;
  color: #0f8a89;
}
.container input{
margin-button:10%;
}
input[type="text"], input[type="password"], input[type="email"], input[type="tel"], select {
  width: 100%;
  padding: 12px 20px;
  margin: 8px 0;
  display: inline-block;
  border: 1px solid #0f8a89;
  box-sizing: border-box;
  border-radius: 5px;
  margin-button:20%;
  
}

button {
  background-color: #0f8a89;
  color: black;
  padding: 12px 20px;
  margin: 8px 0;
  border: none;
  cursor: pointer;
  align: center;
  width: 50%;
  border-radius: 5px;
  font-size:16px;
  
}

button:hover {
  background-color: #0fbab9;
  align: center;
}
         .npbutton{
    font-size: 30px;
    text-align: center;
    margin-left:45%;
    margin-top: -50px;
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
</style>
</head>
<body>
<div class="container">
  <h1>Create Account</h1>
  <form action="usercreat3" method="post">
    <label for="name">Name:</label>
    <input type="text" id="name" name="name" placeholder="Enter your name" required>

    <label for="phone">Phone:</label>
    <input type="text" name="phone" pattern="\d{6,11}" title="Phone number must be between 6 and 11 digits." placeholder="Enter your phone number" required>

    <label for="email">Email:</label>
    <input type="email" id="email" name="email" placeholder="Enter your email" required>

    <label for="password">Password:</label>
    <input type="password" name="password" pattern=".{4,9}" title="Password must be between 4 and 9 characters." placeholder="Enter your password" required>

    <label for="confirm-password">Confirm Password:</label>
    <input type="password" id="confirm-password" name="cpassword" placeholder="Confirm your password" required>
    <td><input type="hidden" name="id" value="${user.id}"></td>
    <button type="submit" align="center">Sign Up</button>
    <div class="npbutton">
        <a href="userlogin.jsp"><span>Cancel</span></a>
        </div> 
  </form>
</div>
    
</body>
</html>