<!DOCTYPE html>
<%@page import="Model.*"%>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Food Donation System Donation Items</title>
  <style>
body {
  font-family: Arial, sans-serif;
  margin: 0;
  padding: 0;

}
main {
  display: flex;
  flex-direction: column;
  padding: 2em;

}

.donation-items {
  background-color: lightcyan;
  padding: 2em;
    font-size: 20px;
  border: 1px solid #ddd;
  border-radius: 10px;
  box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
  text-align: left;
}


.boxes {
  display: flex;
  flex-wrap: wrap;
  justify-content: left;
    background-color: lightcyan;
}

.box {
  background-color: #fff;
  padding: 2em;
  border: 1px solid #ddd;
  border-radius: 10px;
  box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
  margin: 20px;
  height: 500px;
  width: 600px;
    background-color: lightcyan;

}

.box h1 {
  font-weight: bold;
  margin-bottom: 10px;
}

.box p {
  margin-bottom: 20px;
 font-size: 20px;
 line-height: 50px;
}
.bt {
	background-color: dodgerblue;
	color: #fff;
	padding: 10px 20px;
	border: none;
	border-radius: 10px;
	cursor: pointer;
}
.bt a{
text-decoration: none;
background-color: dodgerblue;
;
}

.bt:hover {
	background-color: dodgerblue;
        color:#000;
}
.buttons {
  margin-top: 20px;
}
.back-btn:hover{
    background-color: #444;
}
.p{
text-align:center;
color:blue;
font-size:20px;
}
.img {
  padding: 2em;
  border-radius: 40px; /* Smooth border around the image container */
  margin: 20px;
  height: 560px;
  width: 620px;
  position: relative; /* To manage overlay effects */
  overflow: hidden; /* Hide anything that overflows the image box */
}

.img img {
  width: 100%;
  height: 100%;
  object-fit: cover; /* Ensures the image maintains its aspect ratio and covers the container */
  border-radius: 15%; /* Adds a smooth rounded border to the image itself */
  transition: transform 0.3s ease, box-shadow 0.3s ease; /* Smooth hover transition */
}

.img:hover img {
  transform: scale(1.05); /* Zoom effect on hover */
  box-shadow: 0 0 20px rgba(0, 0, 0, 0.5); /* Adds shadow around the image on hover */
}
.back-btn {
  background-color: #ccc;
  color: #333;
  padding: 10px 20px;
  border: none;
  border-radius: 5px;
  cursor: pointer;
}
  </style>
</head>
<body>
<%
User user=(User)session.getAttribute("user");
String name=user.getName();
String email=user.getEmail();
String ph=user.getPhone();
System.out.println("Request Name="+name+"Phone="+ph+"Email="+email);
%>
  <%@include file="requestheader.jsp"%>
  <center>
  <p><font class="p"  >${message}</font></p>
  </center>
  <main>
    <section class="donation-items">
      <h1>Donation Items</h1>
      <div class="boxes">
        <table>
            <tr>
                <td>
        <div class="box">
          <h1>Flood Disaster</h1>
          <p>
            1.&nbsp;&nbsp;When floods strike, your donation helps to provide shelter, food and comfort to families.<br>
            2.&nbsp;&nbsp;Floods are among the most frequent and costly natural disasters.Your support helps those impacted by flooding in so many ways.<br>
            3.&nbsp;&nbsp;To help flood victims<br><br>
        </p>
        <center>
        <button type="submit" class="bt"><a href="requestregister.jsp?diff='Flood Disaster'">Request</a></button>
        </center>
        </div>
                </td>
            <td class="img">
                <img src="flood5.jpg" alt="" height="580px" width="600px" border-image-repeat="repeat" border-radius="15%">
            </td>
            </tr>
            <tr><td>
        <div class="box">
          <h1>Wind Disaster</h1>
          <p>
            1.&nbsp;&nbsp;When Wind strike, your donation helps to provide shelter, food and comfort to families.<br>
            2.&nbsp;&nbsp;Wind are among the most frequent and costly natural disasters.Your support helps those impacted by winding in so many ways.<br>
            3.&nbsp;&nbsp;To help wind victims<br><br>
        </p>
        <center>
        <button type="submit" class="bt"><a href="requestregister.jsp?diff='Wind Disaster'">Request</a></button>
        </center>
        </div>
            </td>
            <td class="img">
                <img src="wind4.jpg" alt="" height="580px" width="600px" border-image-repeat="repeat" border-radius="15%";>
            </td>
            </tr>
            <tr><td>
        <div class="box">
          <h1>Fire Hazard</h1>
          <p>
            1.&nbsp;&nbsp;Helping those in danger of fire is an act of courage and compassion that can save lives, restore hope, and strengthen communities.<br>            
            2.&nbsp;&nbsp;It embodies our duty to protect one another and creates a ripple effect of kindness and bravery that inspires others to act.<br>
            3.&nbsp;&nbsp;To help fire hazard<br><br>
        </p>
        <center>
        <button type="submit" class="bt"><a href="requestregister.jsp?diff='Fire Hazard'">Request</a></button>
        </center>
        </div>
            </td>
            <td class="img">
                <img src="fire.jpg" alt="" height="580px" width="600px" border-image-repeat="repeat" border-radius="15%">
            </td>
            </tr>
            <tr><td>
        <div class="box">
          <h1>Others</h1>
          <p>
            1.&nbsp;&nbsp;Natural disasters can strike at any moment, leaving families and communities in need of urgent support.<br>
            2.&nbsp;&nbsp;Disasters can be unpredictable, but with your generosity, we can help families recover and rebuild their lives.<br>
            3.&nbsp;&nbsp;To help refugees <br>
        </p>
        <center>
        <button type="submit" class="bt"><a href="requestregister.jsp?diff='Other'">Request</a></button>
        </center>
        </div>
            </td>
            <td class="img">
                <img src="other.jpg" alt="" height="580px" width="600px" border-image-repeat="repeat" border-radius="15%";>
            </td>
            </tr>
        </table>
      </div>
    </section>
   
  </main>
</body>
</html>