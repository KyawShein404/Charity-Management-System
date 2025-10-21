<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact Us - Food Donation System</title>
    <style>
body {
          font-family: Arial, sans-serif;


       }
.title{
        text-align:center ;  
    
     color: #02367b;

 }
        
 .container {
    display: flex;
    justify-content:center;
    /* align-items: center; */
    height: 70vh;
    margin: 0;
}

.contact-box {
    background-color: skyblue;
    padding: 20px;
    border: 1px solid #ddd;
    border-radius: 10px;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
    width: 400px;
}

.contact-box h2 {
    margin-top: 0;
    font-weight: bold;
    color: #02367b;
}

.contact-box label {
    display: block;
    margin-bottom: 10px;
    font-weight: bold;
    color: #02367b;
    
}

.contact-box input[type="text"], .contact-box input[type="email"] {
    width: 95%;
    height: 40px;
    margin-bottom: 20px;
    padding: 10px;
    border: 1px solid #ccc;
    border-radius: 5px;
        color: #02367b;


}

.contact-box textarea {
    width: 95%;
    height: 100px;
    margin-bottom: 20px;
    padding: 10px;
    border: 1px solid #ccc;
    border-radius: 5px;
    resize: vertical;

}

.contact-box input[type="submit"] {
    width: 100%;
    height: 40px;
    background-color: skyblue;
    color: #02367b;
    border: none;
    border-radius: 5px;
    cursor: pointer;

}
.contact-box input{
    margin-right: 50px;
         color: #02367b;

}

.contact-box input[type="submit"]:hover {
    background-color: skyblue;
}
.tablestyle {
  border-collapse: collapse;
  width: 100%;
  height: 400px;
  margin-left:0px;
            color: #02367b;

}

.tablestyle th, td {
  border: 3px solid #02367b;
  padding: 8px;
  text-align: left;
  background-color: skyblue;
}

.tablestyle th {
  background-color: skyblue;
  text-align: center;
}
center footer p{
    font-style: italic;
    font-size: 30px;
     color: #02367b;

}
.buttons {
  margin-top: 35px;
}
.home-btn:hover{
    background-color: dodgerblue;
}
.back-btn:hover{
    background-color: dodgerblue;
}
.home-btn {
  background-color: skyblue;
  color: #fff;
  padding: 10px 20px;
  border: none;
  border-radius: 5px;
  cursor: pointer;
}

.back-btn {
  background-color: #ccc;
  color: #fff;
  padding: 10px 20px;
  border: none;
  border-radius: 5px;
  cursor: pointer;
}
/* .2table{
display:flex;
} */
    </style>
</head>
<body>
<%@include file="userheader.jsp"%>
        <h1 class="title"> Charity Management System</h1>
    
    <main>
        <section>
            <h2 class="title">Contact Us  </h2>
            <p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Thank you for your interest in our Charity Registration Program! We're happy to hear from you and appreciate your support in helping us provide food to those in need. If you have any questions, comments, or would like to get involved, please don't hesitate to reach out to us.</p>
            <h3>Contact Information</h3>
            <ul>
                <strong>Phone:</strong> (09-884427271)(Monday to Friday, 9am to 5pm EST)&nbsp&nbsp&nbsp&nbsp
                <strong>Email:</strong> <a href="mailto:info@charityregistration.org">info@charityregistration.org</a>&nbsp&nbsp&nbsp&nbsp
                <strong>K-pay No:</strong>09-459282390&nbsp&nbsp&nbsp&nbsp
                <strong>Wave-pay No:</strong>09-884427271
            </ul>
        </section>
        <br><br>
        <div class="2table">
        <section>
            <table class="tablestyle">
                <tr>
                  <th>Name</th>
                  <th>Email</th>
                  <th>Phone</th>
                </tr>
                <tr>
                  <td>Mg Kyaw Shein</td>
                  <td>KyawShein@gmail.com</td>
                  <td>09-884427271</td>
                </tr>
                <tr>
                  <td>Mg Than Naing tun</td>
                  <td>thannaingtun@gmial.com</td>
                  <td>09-988851534</td>
                </tr>
                <tr>
                  <td>Ma Myo Yadanar</td>
                  <td>myoyadanar@gmial.com</td>
                  <td>09-459282390</td>
                </tr>
                <tr>
                  <td>Ma Shoon Lae Myo Min</td>
                  <td>shonelaemyomin@gmil.com</td>
                  <td>09-963956529</td>
                </tr>
                <tr>
                  <td>Ma Khin Myat Noe Oo</td>
                  <td>myatnoeook8@gmail.com</td>
                  <td>09-264890757</td>
                </tr>
                <tr>
                  <td>Ma Thet Mon Soe</td>
                  <td>thetmonsoe2112@gmail.com</td>
                  <td>09-264890757</td>
                </tr>
              </table>
        </section>
        <br><br>
      
        <div class="container">
            <div class="contact-box">
                <h2>Feedback</h2>
                <form action="feedback1" method="post">
                	<label for="name">Name:</label>
                    <input type="text" id="name" name="name" placeholder="Your Name" required>
                    <label for="email">Email:</label>
                    <input type="email" id="email" name="email" placeholder="Your Email" required>
                    <label for="message">Message:</label>
                    <textarea id="message" name="message" placeholder="Your Message" required></textarea>
                    <td><input type="hidden" name="id" value="${feedback.id}"></td>
                    <input type="submit" value="Send">
                </form>
            </div>
        </div>
        </div>
    </main>
    <center>
        <div class="buttons">
          <button class="home-btn"><a href="Home.jsp">Home</a></button>
          <button class="back-btn"><a href="Home.jsp">Back</a> </button>
        </div>
    </center>
</body>
</html>