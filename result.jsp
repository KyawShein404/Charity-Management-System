<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Detail</title>
</head>
<body>
    <h2>Requester Detail</h2>

    <form action="AdminApproveServlet" method="post">
        <input type="hidden" name="mId" value="${req.id}" />
        <input type="hidden" name="mId" value="1" /> <!-- Donor ID should be dynamically set -->

        <label>Name:</label>
        <input type="text" name="name" value="${name}" readonly /><br/>

        <label>Email:</label>
        <input type="email" name="email" value="${req.email}" readonly /><br/>

        <label>Donation Amount:</label>
        <input type="text" name="donationAmount" required /><br/>

        <button type="submit">Approve</button>
    </form>
</body>
</html>