<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%@ page import="java.sql.*, javax.servlet.*, javax.servlet.http.*,Util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Food Donation System - Admin Page</title>
  <style>
    body {
    	background-image:url(home.jpg);
        background-size: cover;
        background-repeat: no-repeat;
        background-position: cover;
  font-family: Arial, sans-serif;
  margin: 0;
  padding: 0;
}
.dashboard-section {
            display: flex;
            flex-direction: column;
            align-items: center;
            padding: 20px;
        }
        .stats-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
        }
        .stat {
            background-color: #f7f7f7;
            padding: 20px;
            margin: 10px;
            width: 200px;
            text-align: center;
            border: 1px solid #ddd;
            border-radius: 10px;
        }
        .stat h2 {
            margin-top: 0;
        }
        .charts-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            margin-top: 50px;
        }
        .chart {
            background-color: #33fff5;
            color:#333;
            padding: 20px;
            margin: 10px;
            width: 400px;
            text-align: center;
            border: 1px solid #ddd;
            border-radius: 10px;
        }
        .charts-container:hover{
        transform: scale(1.05); /* Zoom effect on hover */
  box-shadow: 0 0 20px rgba(0, 0, 0, 0.5); /* Adds shadow around the image on hover */
        }
        .chart:hover{
        transform: scale(1.05); /* Zoom effect on hover */
  box-shadow: 0 0 20px rgba(0, 0, 0, 0.5); /* Adds shadow around the image on hover */
        }
        .chart h2 {
            margin-top: 0;
        }
        .chart h2 p{
            font-size:40px;
        }
        footer {
            background-color: #333;
            color: #fff;
            padding: 10px;
            text-align: center;
            clear: both;
        }
  </style>
  
</head>
<body>
<%@include file="adminheader.jsp" %>  
<br><br>

<main>
        <section class="dashboard-section">
            <div class="charts-container">
                <%
                int totalFeedback = 0;
                int totalUser = 0;
                int totalFoodDonor = 0;
                int totalMoneyDonor = 0;
                int totalRequester = 0;
                int totalVolunteers = 0;

                try {
                    Connection connection = DBConnection.getConnection();
                    PreparedStatement statement;
                    ResultSet resultSet;
                    
                                        // Query for food donors
                    String userQuery = "SELECT COUNT(id) AS totaluser FROM user_table ";
                    statement = connection.prepareStatement(userQuery);
                    resultSet = statement.executeQuery();
                    if (resultSet.next()) {
                        totalUser = resultSet.getInt("totaluser");
                    }
                    
                    
                                        // Query for food donors
                    String feedbackQuery = "SELECT COUNT(id) AS totalfeedback FROM userfeedback ";
                    statement = connection.prepareStatement(feedbackQuery);
                    resultSet = statement.executeQuery();
                    if (resultSet.next()) {
                        totalFeedback = resultSet.getInt("totalfeedback");
                    }
                    
                    
                    // Query for food donors
                    String foodQuery = "SELECT COUNT(foodid) AS totalfooddonor FROM fooddonor ";
                    statement = connection.prepareStatement(foodQuery);
                    resultSet = statement.executeQuery();
                    if (resultSet.next()) {
                        totalFoodDonor = resultSet.getInt("totalfooddonor");
                    }

                    // Query for money donors
                    String moneyQuery = "SELECT COUNT(mid) AS totalmoneydonor FROM moneydonor";
                    statement = connection.prepareStatement(moneyQuery);
                    resultSet = statement.executeQuery();
                    if (resultSet.next()) {
                        totalMoneyDonor = resultSet.getInt("totalmoneydonor");
                    }

                    // Query for requesters (with status = 1)
                    String requestQuery="SELECT COUNT(id) AS totalrequester FROM requestregister";

                    statement = connection.prepareStatement(requestQuery);
                    resultSet = statement.executeQuery();
                    if (resultSet.next()) {
                        totalRequester = resultSet.getInt("totalrequester");
                    }

                    // Query for volunteers
                    String volQuery = "SELECT COUNT(Volunteerid) AS totalvolunteer FROM volunteers";
                    statement = connection.prepareStatement(volQuery);
                    resultSet = statement.executeQuery();
                    if (resultSet.next()) {
                        totalVolunteers = resultSet.getInt("totalvolunteer");
                    }

                    // Calculate the total donors
                   

                } catch (Exception e) {
                    e.printStackTrace();
                }
                %>
                
                
                
                
                
                <div class="chart">
                    <h2>Total Food_Donors</h2>
                    <p><%= totalFoodDonor %></p>
                </div>
                
                 <div class="chart">
                    <h2>Total Money_Donors</h2>
                    <p><%= totalMoneyDonor %></p>
                </div>

                <div class="chart">
                    <h2>Requesters</h2>
                    <p><%= totalRequester %></p>
                </div>

                <div class="chart">
                    <h2>Volunteers</h2>
                    <p><%= totalVolunteers %></p>
                </div>
                
                
                <div class="chart">
                    <h2>Total User</h2>
                    <p><%= totalUser %></p>
                </div>
                
                
                <div class="chart">
                    <h2>Total Feedback</h2>
                    <p><%= totalFeedback %></p>
                </div>
                
                
            </div>
        </section>
    </main>
    <footer>
        <p>Charity Registration Program</p>
    </footer>
    

</body>
</html>