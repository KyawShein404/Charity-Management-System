<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page import="java.util.*" %>
<%@page import="DAO.*" %>
<%@page import="Model.*" %>
<%@page import="java.sql.*" %>
<%@page import="Util.*" %>
<html>
<head>
<title>Request List</title>
<style>
   <style>
    body {
        background-image: url('#');
        background-size: cover;
        background-position: center;
        font-family: 'Poppins', sans-serif;
        margin: 0;
        padding: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        flex-direction: column;
        min-height: 100vh;
    }

    .main {
        background-color: rgba(255, 255, 255, 0.9);
        border-radius: 15px;
        padding: 20px;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        width: 90%;
        max-width: 1200px;
    }

    h1 {
        text-align: center;
        color: #333;
        margin-bottom: 20px;
        font-size: 2rem;
        text-transform: uppercase;
        letter-spacing: 2px;
    }

    .styled-table {
        border-collapse: collapse;
        margin: 25px 0;
        font-size: 1rem;
        width: 100%;
        box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
        border-radius: 12px;
        overflow: hidden;
    }

    .styled-table thead tr {
        background-color: #009879;
        color: #ffffff;
        text-align: left;
        font-weight: bold;
    }

    .styled-table th, .styled-table td {
        padding: 12px 15px;
        text-align: center;
    }

    .styled-table tbody tr {
        border-bottom: 1px solid #dddddd;
        background-color: #f3f3f3;
    }

    .styled-table tbody tr:nth-of-type(even) {
        background-color: #f9f9f9;
    }

    .styled-table tbody tr:last-of-type {
        border-bottom: 2px solid #009879;
    }

    .styled-table tbody tr.active-row {
        font-weight: bold;
        color: #009879;
    }

    .styled-table tbody tr:hover {
        background-color: #f1f1f1;
        cursor: pointer;
    }

    /* Add styling to the image for hover effect */
    .styled-table td img {
        border-radius: 10px;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
    }

    .styled-table td img:hover {
        transform: scale(1.05);
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
    }

    #submit {
        margin-left: 10px;
        border-radius: 10px;
        width: 100px;
        height: 40px;
        border: none;
        background-color: #009879;
        color: #fff;
        font-size: 1rem;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }

    #submit:hover {
        background-color: #007961;
    }

    @media screen and (max-width: 768px) {
        body {
            padding: 10px;
        }

        .main {
            padding: 15px;
        }

        h1 {
            font-size: 1.5rem;
        }

        .styled-table th,
        .styled-table td {
            padding: 8px 10px;
        }

        .styled-table td img {
            width: 150px;
            height: 150px;
        }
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
</style>

</head>
<body>
<%@include file="requestheader.jsp"%>
<center>
<div class="main">
   

<%
User user=(User)session.getAttribute("user");
String name=user.getName();
String email=user.getEmail();
String ph=user.getPhone();
System.out.println("Request Name in viewUserRequest="+name+"Phone="+ph+"Email="+email);
Connection conn=DBConnection.getConnection();
Statement stmt=conn.createStatement();
ResultSet rs=stmt.executeQuery("select * from requestregister where name='"+name+"' and email='"+email+"' and phone='"+ph+"'");
String address=""; String nrc=""; String rphoto="";String why="";int status=0;
if(rs.next()){
	address=rs.getString(5);
	nrc=rs.getString(7);
	rphoto=rs.getString(10);
	why=rs.getString(6);
	status=rs.getInt(11);
%>
 <h1>Requester List</h1>
  
	<table class="styled-table" border="1">
            <thead>
                <tr>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Address</th>
                    <th>NRC</th>
                    <th>Request Photo</th>
                    <th>Description</th>
                    
                </tr>
            </thead>
            <tbody>
                       <tr>
                       <td><%=name%></td>
                        <td><%=email%></td>
                        <td><%=ph%></td>
                        <td><%=address%></td>
                        <td><%=nrc%></td>
                        <td><image src="<%=rphoto%>" width="230px" height="200px"></td>
                        <td><%=why%></td>
                        
                        </td>
                        
                    </tr>
                
            </tbody>
        </table>
	
<%
}else{
%>
<h1>You does not have any request!</h1>
<%
}
%>
</div>
</center>
             <div class="npbutton">
        <a href="requestform.jsp"><span>Back</span></a>
        </div> 

</body>
</html>
