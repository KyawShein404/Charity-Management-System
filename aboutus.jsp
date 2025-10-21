<!DOCTYPE html>
<html> 
    <head>
    <title>About Us Section</title>
    <meta charset="utf-8">
   <meta name="viewport" content="width=device-width, initial-scales=1.0">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" >
<style>
        
     
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@200;300;400&display=swap')

*{
margin: 0px;
    padding: 0px;
    box-sizing: border-box;
    font-family: 'Popins', sans-serif;
}
.section{
    width: 100%;
    min-height: 100vh;
    background-image: linear-gradient(#90e0ef,#3792bc);
;
}
*.container{
    width: 80%;
    display: block;
    margin: auto;
    padding-top: 100px;
}
.content-section{
    float: left;
    width: 55%;
}
.image-section{
    float: right;
    width: 44%;
    height: 90%;
    padding-top: 100px;

}
.image-section img{
    width: 100%;
    height: 400%;
    border-radius: 200px;
}


.content-section .title{
    text-transform: uppercase;
    font-size: 28px;
    color:#02367b;

}
.content-section .content h2{
    margin-top: 20px;
    color: #02367b;

}
.content-section .content p{
    margin-top: 10px;
    font-family: sans-serif;
    font-size: 20px;
    line-height: 1.5;
    float: left;
    color: #02367b;
}


 
@media screen and (max-width: 768px){
    


    .content-section .title{
        text-align: center;
        font-size: 19px;
}

.content-section .content .button{
   text-align: center;
}
.content-section .content .button a{
    padding: 9px 30px;
}
.content-section .social{
    text-align: center;
    }
}


.npbutton{
    font-size: 30px;
    text-align: left;
    margin-top: -70px;
    margin-bottom: 30px;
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

<%@include file="userheader.jsp"%>
    <div class="section">
    <div class="container">
    <div class="content-section">
        <div class="title">
        <h1> About Us</h1>
        </div>
        <div class="content">
        <h2>We believe that together, we can achieve more than we can alone.</h2>
            <p>Behind our Charity Management System is a team of dedicated individuals driven by a shared vision of creating a better world. We believe that technology can be a powerful catalyst for social good, and we're committed to harnessing its potential to help charities and non-profits streamline their operations, maximize their impact, and drive meaningful change in the lives of those they serve.</p>
            
            
        </div>
       
      </div>
        <div class="image-section">
        <img src="hh1.jpg"  width="300px" height="500px">
        </div>
            
       
     </div>
     </div>
        
        <div class="npbutton">
        <a href="Home.jsp"><span>Back</span></a>
        </div> 
        
    
    </body>




</html>