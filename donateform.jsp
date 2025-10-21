<!DOCTYPE html>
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
  border: 1px solid #0f8a89;
  border-radius: 10px;
  color: #0f8a89;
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
  box-shadow: 0 0 10px #0fbab9;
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
  background-color: #0f8a89;
  color: #fff;
  padding: 10px 20px;
  border: none;
  border-radius: 20px;
  cursor: pointer;
}

.bt a {
  text-decoration: none;
  color: #fff;
}

.bt:hover {
  background-color: #0fbab9;
  color: #fff;
}

.buttons {
  margin-top: 20px;
}

.back-btn:hover {
  background-color: #0fbab9;
}

.img {
  padding: 2em;
  border-radius: 40px; /* Smooth border around the image container */
  margin: 20px;
  height: 560px;
  width: 600px;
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
  background-color: #0f8a89;
  color: #fff;
  padding: 20px 30px;
  border: none;
  border-radius: 20px;
  cursor: pointer;
}

.dropdown {
  position: relative;
  display: inline-block;
}

.bt {
  background-color: #0f8a89;
  color: white;
  padding: 14px 22px;
  font-size: 16px;
  border: none;
  border-radius: 20px;
  cursor: pointer;
  transition: background-color 0.3s ease;
}

.bt:hover {
  background-color: #0fbab9;
}

.dropdown-content {
  display: none;
  position: absolute;
  background-color: #0f8a89;
  color: #fff;
  min-width: 160px;
  box-shadow: 0px 2px;
  font-size: 15px;
  z-index: 1;
  border-radius: 20px;
  overflow: hidden;
}

.dropdown-content a {
  color: #fff;
  padding: 10px 12px;
  text-decoration: none;
  display: block;
  transition: background-color 0.3s ease;
}

.dropdown-content a:hover {
  background-color: #0fbab9;
}

.dropdown:hover .dropdown-content {
  display: block;
}

  </style>
</head>
<body>
  <%@include file="donateheader.jsp"%>
  
  <main>
    <section class="donation-items">
      <h1>Donation Items</h1>
      
      <div class="boxes">
        <table>
            <tr>
                <td>
        <div class="box">
          <h1>Flood disaster</h1>
          <p>
            1.&nbsp;&nbsp;When floods strike, your donation helps to provide shelter, food and comfort to families.<br>
            2.&nbsp;&nbsp;Floods are among the most frequent and costly natural disasters.Your support helps those impacted by flooding in so many ways.<br>
            3.&nbsp;&nbsp;To help flood victims.<br><br>
        </p>
        <center>
        <div class="dropdown">
   		<button class="bt">Donate Now</button>
    	<div class="dropdown-content">
        <a href="moneyReg.jsp?type=money">Donate Money</a>
        <a href="foodReg.jsp?type=food">Donate Food</a>
    	</div>
		</div>
        </center>
        </div>
                </td>
            <td class="img">
                <img src="flood4.jfif" alt="" height="580px" width="600px" border-image-repeat="repeat" border-radius="15%";>
            </td>
            </tr>
            <tr><td>
        <div class="box">
          <h1>Wind Disaster</h1>
          <p>
            1.&nbsp;&nbsp;When Wind strike, your donation helps to provide shelter, food and comfort to families.<br>
            2.&nbsp;&nbsp;Wind are among the most frequent and costly natural disasters.Your support helps those impacted by winding in so many ways.<br>
            3.&nbsp;&nbsp;To help wind victims.<br><br>
        </p>
		 <center>
        <div class="dropdown">
   		<button class="bt">Donate Now</button>
    	<div class="dropdown-content">
        <a href="moneyReg.jsp?type=money">Donate Money</a>
        <a href="foodReg.jsp?type=food">Donate Food</a>
    	</div>
		</div>
        </center>
            </td>
            <td class="img">
                <img src=" fire2.jpg" alt="" height="580px" width="600px" border-image-repeat="repeat" border-radius="15%";>
            </td>
            </tr>
            <tr><td>
        <div class="box">
          <h1>Fire Hazard</h1>
          <p>
            1.&nbsp;&nbsp;Helping those in danger of fire is an act of courage and compassion that can save lives, restore hope, and strengthen communities.<br>            
            2.&nbsp;&nbsp;It embodies our duty to protect one another and creates a ripple effect of kindness and bravery that inspires others to act.<br>
            3.&nbsp;&nbsp;To help fire hazard.<br><br>
        </p>
        <center>
        <div class="dropdown">
   		<button class="bt">Donate Now</button>
    	<div class="dropdown-content">
        <a href="moneyReg.jsp?type=money">Donate Money</a>
        <a href="foodReg.jsp?type=food">Donate Food</a>
    	</div>
		</div>
        </center>
        </div>
            </td>
            <td class="img">
                <img src="wind1.jpg" alt="" height="580px" width="600px" border-image-repeat="repeat" border-radius="15%";>
            </td>
            </tr>
            <tr><td>
        <div class="box">
          <h1>Others</h1>
          <p>
            1.&nbsp;&nbsp;Helping those in danger of homelessness is a powerful act of empathy and social responsibility.<br>
            2.&nbsp;&nbsp;By offering support, you can provide essential resources and hope to individuals facing hardship.<br>
            3.&nbsp;&nbsp;Your actions contribute to a more compassionate society and can make a significant difference in improving lives and creating lasting positive change.<br>
        </p>
         <center>
        <div class="dropdown">
   		<button class="bt">Donate Now</button>
    	<div class="dropdown-content">
        <a href="moneyReg.jsp?type=money">Donate Money</a>
        <a href="foodReg.jsp?type=food">Donate Food</a>
    	</div>
		</div>
        </center>
        </div>
            </td>
            <td class="img">
                <img src="donation (2).jpg" alt="" height="580px" width="600px" border-image-repeat="repeat" border-radius="15%";>
            </td>
            </tr>
        </table>
      </div>
    </section>
    <center>
    
</center>
  </main>
</body>
</html>