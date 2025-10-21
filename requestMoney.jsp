<%@ page import="your.package.Requester, your.package.RequesterDAO" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    Requester requester = RequesterDAO.getRequesterById(id);
%>

<h2>Requester Details</h2>
<p>Name: ${requester.name}</p>
<p>Phone: ${requester.phone}</p>
<p>Email: ${requester.email}</p>
<p>Address: ${requester.address}</p>



<form action="ApproveServlet" method="post">
    <input type="hidden" name="id" value="${requester.id}">
    <label for="donateAmount">Donation Amount:</label>
    <input type="number" id="donateAmount" name="donateAmount" min="1" required>
    <button type="submit">Approve</button>
</form>