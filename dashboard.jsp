<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.sql.*, javax.servlet.*, javax.servlet.http.*,Util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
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
            margin-top: 20px;
        }
        .chart {
            background-color: #f7f7f7;
            padding: 20px;
            margin: 10px;
            width: 400px;
            text-align: center;
            border: 1px solid #ddd;
            border-radius: 10px;
        }
        .chart h2 {
            margin-top: 0;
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
    <main>
        <section class="dashboard-section">
            <div class="charts-container">
                <%
                int totalFoodDonor = 0;
                int totalMoneyDonor = 0;
                int totalRequester = 0;
                int totalVolunteers = 0;

                try {
                    Connection connection = DBConnection.getConnection();
                    PreparedStatement statement;
                    ResultSet resultSet;

                    // Query for food donors
                    String foodQuery = "SELECT COUNT(foodid) AS totalfooddonor FROM fooddonor WHERE status = 1";
                    statement = connection.prepareStatement(foodQuery);
                    resultSet = statement.executeQuery();
                    if (resultSet.next()) {
                        totalFoodDonor = resultSet.getInt("totalfooddonor");
                    }

                    // Query for money donors
                    String moneyQuery = "SELECT COUNT(mid) AS totalmoneydonor FROM moneydonor WHERE status = 1";
                    statement = connection.prepareStatement(moneyQuery);
                    resultSet = statement.executeQuery();
                    if (resultSet.next()) {
                        totalMoneyDonor = resultSet.getInt("totalmoneydonor");
                    }

                    // Query for requesters (with status = 1)
                    String requestQuery = "SELECT COUNT(id) AS totalrequester FROM requestregister WHERE status = 0";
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
                    int totalDonors = totalFoodDonor + totalMoneyDonor;

                } catch (Exception e) {
                    e.printStackTrace();
                }
                %>

                <div class="chart">
                    <h2>Total Donors</h2>
                    <p><%= totalFoodDonor + totalMoneyDonor %></p>
                </div>

                <div class="chart">
                    <h2>Requesters</h2>
                    <p><%= totalRequester %></p>
                </div>

                <div class="chart">
                    <h2>Volunteers</h2>
                    <p><%= totalVolunteers %></p>
                </div>
            </div>
        </section>
    </main>
    <footer>
        <p>&copy; Charity Registration Program</p>
    </footer>
</body>
</html>
