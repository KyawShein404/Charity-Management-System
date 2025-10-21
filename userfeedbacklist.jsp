<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
    <head>
        <style>
            body {
                font-family: Arial, sans-serif;
                background-color: #f4f4f4;
                margin: 0;
                padding: 0;
            }

            h1 {
                text-align: center;
                color: #333;
                margin-top: 20px;
                font-size: 2em;
            }

            .feedback-table {
                border-collapse: collapse;
                width: 90%;
                margin: 20px auto;
                box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
                background-color: #ffffff;
            }

            .feedback-table th, .feedback-table td {
                border: 1px solid #ddd;
                padding: 12px 15px;
                text-align: left;
            }

            .feedback-table th {
                background-color: #009879;
                color: #ffffff;
                font-weight: bold;
            }

            .feedback-table td {
                background-color: #ffffff;
            }

            .feedback-table tr:nth-child(even) {
                background-color: #f9f9f9;
            }

            .feedback-table tr:hover {
                background-color: #f1f1f1;
            }

            .feedback-table td.message {
                width: 50%;
            }

            .feedback-table a {
                color: #007bff;
                text-decoration: none;
                font-weight: bold;
            }

            .feedback-table a:hover {
                text-decoration: underline;
            }

            @media (max-width: 768px) {
                .feedback-table {
                    width: 100%;
                }
                .feedback-table th, .feedback-table td {
                    padding: 10px;
                }
            }
        </style>
        <script type="text/javascript">
            function confirmDelete(id) {
                var confirmation = confirm("Are you sure you want to delete this record?");
                if (confirmation) {
                    window.location.href = "UserFeedback1?action=DELETE&id=" + id;
                }
            }
        </script>
    </head>
    <body>
        <%@include file="adminheader.jsp" %>
        <h1>User Feedback List</h1>
        <form>
            <table class="feedback-table">
                <thead>
                    <tr>
                       
                        <th>Name</th>
                        <th>Email</th>
                        <th>Feedback Message</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${feedbackList}" var="feedback">
                        <tr>
                            
                            <td>${feedback.name}</td>
                            <td>${feedback.email}</td>
                            <td class="message">${feedback.message}</td>
                            <td>
                                <a href="javascript:void(0);" onclick="confirmDelete(${feedback.id})">Delete</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </form>
    </body>
</html>
