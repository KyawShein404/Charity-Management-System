<!DOCTYPE html>
<%@page import="Model.*"%>
<html>
<head>
    <title>Registration Form</title>
    <style>
    @import url("https://fonts.googleapis.com/css2?family=Poppins:wght@200;300;400;500;600;700&display=swap");
    
        body {
            background-color: lightcyan;
            font-family: Arial, sans-serif;
        }

        form {
            width: 50%;
            margin: 40px auto;
            padding: 20px;
            background-color: #fdfdfd;
            border: 1px solid #ccc;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
        }

        h1 {
            text-align: center;
            color: #333;
            font-size: 24px;
            margin-bottom: 20px;
        }

        label {
            display: block;
            font-size: 18px;
            margin-bottom: 5px;
            color: #555;
        }

        input[type="text"], input[type="email"], input[type="tel"], select, textarea {
            width: calc(100% - 20px);
            padding: 10px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
            font-size: 16px;
            background-color: #fafafa;
        }
          input[type="file"] {
            width: 100%;
            margin-bottom: 20px;
        }
       
      

        input[type="submit"] {
            width: 30%;
            height: 45px;
            background-color: #4CAF50;
            color: white;
            font-size: 16px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-top: 20px;
        }

        input[type="submit"]:hover {
            background-color: #45a049;
        }

        .image-upload, .message-box {
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 10px;
            background-color: #f0f0f0;
            border: 1px solid #ccc;
            border-radius: 5px;
            margin-bottom: 0px;
        }

        table {
            width: 100%;
            margin-bottom: 20px;
        }

        td {
            width: 50%;
            padding: 10px;
        }
        .width{
        width:50%;
        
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
    padding-left:30px;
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
<%
User user=new User();
user=(User)session.getAttribute("user");
%>

    <form action="userrequest1" method="post"  enctype="multipart/form-data">
        <h1>Request Register</h1>
        
        <label for="name">Name:</label>
        <input type="text" id="name" name="name" required value="${user.name}"> 
        
        <label for="address">Address:</label>
        <input type="text" id="address" name="address" required>
        
        <label for="phone">Phone:</label>
        <input type="tel" name="phone" pattern="\d{7,11}" title="Phone number must be between 7 and 11 digits." required value="${user.phone}">
        
        <label for="email">Email:</label>
        <input type="email" id="email" name="email" required value="${user.email}">
        
        <label for="nrc">NRC:</label>
        <select id="nrc1" name="nrc1" required>
            <label for="NRC">NRC:</label>
                
              	 <option value="1/BaMaNa(Naing)">1/BaMaNa(Naing)</option>
                <option value="1/MaKaNa(Naing)">1/MaKaNa(Naing)</option>
                <option value="1/MaNyaNa(Naing)">1/MaNyaNa(Naing)</option>
                <option value="1/MaKaNa(Naing)">1/MaKaNa(Naing)</option>
                <option value="1/YaKaNa(Naing)">1/YaKaNa(Naing)</option>
                <option value="1/WaMaNa(Naing)">1/WaMaNa(Naing)</option>
                
                
                
                
                
                <option value="2/LaKaNa(Naing)">2/LaKaNa(Naing)</option>
                <option value="2/DaMaSa(Naing)">2/DaMaSa(Naing)</option>  
                <option value="2/PhaYaSa(Naing)">2/PhaYaSa(Naing)</option>
                <option value="2/YaTaNa(Naing)">2/YaTaNa(Naing)</option>
                <option value="2/BaLaKha(Naing)">2/BaLaKha(Naing)</option>
                <option value="2/YaThaNa(Naing)">2/YaThaNa(Naing)</option>
                <option value="2/PhaSaNa(Naing)">2/PhaSaNa(Naing)</option>
                <option value="2/MaSaNa(Naing)">2/MaSaNa(Naing)</option>
                
                <option value="3/BaAhNa(Naing)">3/BaAhNa(Naing)</option>
                <option value="3/MaWaTa(Naing)">3/MaWaTa(Naing)</option>
                <option value="3/KaKaYa(Naing)">3/KaKaYa(Naing)</option>
                <option value="3/PhaPaNa(Naing)">3/PhaPaNa(Naing)</option>
                <option value="3/KaSaKa(Naing)">3/KaSaKa(Naing)</option>
                <option value="3/LaBaNa(Naing)">3/LaBaNa(Naing)</option>
                <option value="3/ThaTaNa(Naing)">3/ThaTaNa(Naing)</option>
                
                <option value="4/PhaLaNa(Naing)">4/PhaLaNa(Naing)</option>
                <option value="4/HaKhaNa(Naing)">4/HaKhaNa(Naing)</option>
                <option value="4/MaTaNa(Naing)">4/MaTaNa(Naing)</option>
                <option value="4/PaLaWa(Naing)">4/PaLaWa(Naing)</option>
                <option value="4/TaTaNa(Naing)">4/TaTaNa(Naing)</option>
                <option value="4/MaTaPa(Naing)">4/MaTaPa(Naing)</option>
                <option value="4/TaZaNa(Naing)">4/TaZaNa(Naing)</option>
                <option value="4/HtaTaLa(Naing)">4/HtaTaLa(Naing)</option>
                <option value="4/KaPaLa(Naing)">4/KaPaLa(Naing)</option>
                
                <option value="5/KhaNaTa(Naing)">5/KhaNaTa(Naing)</option>
                <option value="5/KaLaNa(Naing)">5/KaLaNa(Naing)</option>
                <option value="5/KaThaNa(Naing)">5/KaThaNa(Naing)</option>
                <option value="5/KaBaLa(Naing)">5/KaBaLa(Naing)</option>
                <option value="5/MaLaNa(Naing)">5/MaLaNa(Naing)</option>
                <option value="5/MaYaNa(Naing)">5/MaYaNa(Naing)</option>
                <option value="5/YaBaNa(Naing)">5/YaBaNa(Naing)</option>
                <option value="5/TaMaNa(Naing)">5/TaMaNa(Naing)</option>
                <option value="5/YaMaPa(Naing)">5/YaMaPa(Naing)</option>
                <option value="5/AhYaTa(Naing)">5/AhYaTa(Naing)</option>
                <option value="5/BaTaLa(Naing)">5/BaTaLa(Naing)</option>
                <option value="5/KhaOoNa(Naing)">5/KhaOoNa(Naing)</option>
                <option value="5/DaPaYa(Naing)">5/DaPaYa(Naing)</option>
                <option value="5/HaMaLa(Naing)">5/HaMaLa(Naing)</option>
                <option value="5/AhTaNa(Naing)">5/AhTaNa(Naing)</option>
                <option value="5/KaLaWa(Naing)">5/KaLaWa(Naing)</option>
                <option value="5/KaNaNa(Naing)">5/KaNaNa(Naing)</option>
                <option value="5/KaLaNa(Naing)">5/KaLaNa(Naing)</option>
                <option value="5/KhaOoNa(Naing)">5/KhaOoNa(Naing)</option>
                <option value="5/KaLaNa(Naing)">5/KaLaNa(Naing)</option>
                <option value="5/MaLaNa(Naing)">5/MaLaNa(Naing)</option>
                <option value="5/MaMaNa(Naing)">5/MaMaNa(Naing)</option>
                <option value="5/PaLaNa(Naing)">5/PaLaNa(Naing)</option>
                <option value="5/PhaPaNa(Naing)">5/PhaPaNa(Naing)</option>
                <option value="5/PaLaBa(Naing)">5/PaLaBa(Naing)</option>
                <option value="5/SaLaKa(Naing)">5/SaLaKa(Naing)</option>
                <option value="5/SaKaNa(Naing)">5/SaKaNa(Naing)</option>
                <option value="5/TaSaNa(Naing)">5/TaSaNa(Naing)</option>
                <option value="5/HtaKhaNa(Naing)">5/HtaKhaNa(Naing)</option>
                <option value="5/WaLaNa(Naing)">5/WaLaNa(Naing)</option>
                <option value="5/WaThaNa(Naing)">5/WaThaNa(Naing)</option>
                <option value="5/BaMaNa(Naing)">5/BaMaNa(Naing)</option>
                <option value="5/NaYaNa(Naing)">5/NaYaNa(Naing)</option>
                <option value="5/YaOoNa(Naing)">5/YaOoNa(Naing)</option>
                <option value="5/MaKaNa(Naing)">5/MaKaNa(Naing)</option>
                <option value="5/LaYaNa(Naing)">5/LaYaNa(Naing)</option>
                <option value="5/LaHaNa(Naing)">5/LaHaNa(Naing)</option>

                
                <option value="6/HtaWaNa(Naing)">6/HtaWaNa(Naing)</option>
                <option value="6/MaMaNa(Naing)">6/MaMaNa(Naing)</option>
                <option value="6/KaThaNa(Naing)">6/KaThaNa(Naing)</option>
                <option value="6/LaLaNa(Naing)">6/LaLaNa(Naing)</option>
                <option value="6/ThaYaKha(Naing)">6/ThaYaKha(Naing)</option>
                <option value="6/YaPhaNa(Naing)">6/YaPhaNa(Naing)</option>
                <option value="6/KaSaNa(Naing)">6/KaSaNa(Naing)</option>
                <option value="6/PaLaNa(Naing)">6/PaLaNa(Naing)</option>
                <option value="6/BaPaNa(Naing)">6/BaPaNa(Naing)</option>
                <option value="6/PaLaNa(Naing)">6/PaLaNa(Naing)</option>
                
                
               
                
                <option value="8/MaKaNa(Naing)">8/MaKaNa(Naing)</option> 
                <option value="8/KhaMaNa(Naing)">8/KhaMaNa(Naing)</option> 
                <option value="8/PaKhaKa(Naing)">8/PaKhaKa(Naing)</option> 
                <option value="8/ThaYaNa(Naing)">8/ThaYaNa(Naing)</option> 
                <option value="8/GaGaNa(Naing)">8/GaGaNa(Naing)</option> 
                <option value="8/NaMaNa(Naing)">8/NaMaNa(Naing)</option> 
                <option value="8/MaThaNa(Naing)">8/MaThaNa(Naing)</option> 
                <option value="8/YaNaKha(Naing)">8/YaNaKha(Naing)</option> 
                <option value="8/TaTaKa(Naing)">8/TaTaKa(Naing)</option> 
                <option value="8/MaBaNa(Naing)">8/MaBaNa(Naing)</option> 
                <option value="8/PaPhaNa(Naing)">8/PaPhaNa(Naing)</option> 
                <option value="8/SaLaNa(Naing)">8/SaLaNa(Naing)</option> 
                <option value="8/NgaPhaNa(Naing)">8/NgaPhaNa(Naing)</option> 
                <option value="8/SaTaYa(Naing)">8/SaTaYa(Naing)</option> 
                <option value="8/SaPhaNa(Naing)">8/SaPhaNa(Naing)</option> 
                <option value="8/YaSaKa(Naing)">8/YaSaKa(Naing)</option> 
                <option value="8/MaMaNa(Naing)">8/MaMaNa(Naing)</option> 
                <option value="8/PaMaNa(Naing)">8/PaMaNa(Naing)</option> 
                <option value="8/HtaLaNa(Naing)">8/HtaLaNa(Naing)</option> 
                <option value="8/SaMaNa(Naing)">8/SaMaNa(Naing)</option> 
                <option value="8/AhLaNa(Naing)">8/AhLaNa(Naing)</option> 
                <option value="8/SaPaWa(Naing)">8/SaPaWa(Naing)</option> 
                <option value="8/MaTaNa(Naing)">8/MaTaNa(Naing)</option> 
                <option value="8/MaLaNa(Naing)">8/MaLaNa(Naing)</option> 
                <option value="8/KaMaNa(Naing)">8/KaMaNa(Naing)</option> 
                
                
                <option value="9/KaSaNa(Naing)">9/KaSaNa(Naing)</option> 
                <option value="9/MaHtaLa(Naing)">9/MaHtaLa(Naing)</option> 
                <option value="9/MaKhaNa(Naing)">9/MaKhaNa(Naing)</option> 
                <option value="9/NyaOoNa(Naing)">9/NyaOoNa(Naing)</option> 
                <option value="9/PaOoLa(Naing)">9/PaOoLa(Naing)</option> 
                <option value="9/YaMaTha(Naing)">9/YaMaTha(Naing)</option> 
                <option value="9/AhMaZa(Naing)">9/AhMaZa(Naing)</option> 
                <option value="9/KhaAhZa(Naing)">9/KhaAhZa(Naing)</option> 
                <option value="9/MaHaMa(Naing)">9/MaHaMa(Naing)</option> 
                <option value="9/KhaMaSa(Naing)">9/KhaMaSa(Naing)</option> 
                <option value="9/PaKaPha(Naing)">9/PaKaPha(Naing)</option> 
                <option value="9/AhMaYa(Naing)">9/AhMaYa(Naing)</option> 
                <option value="9/PaThaKa(Naing)">9/PaThaKa(Naing)</option> 
                <option value="9/MaTaYa(Naing)">9/MaTaYa(Naing)</option> 
                <option value="9/SaKaNa(Naing)">9/SaKaNa(Naing)</option> 
                <option value="9/MaKaNa(Naing)">9/MaKaNa(Naing)</option> 
                <option value="9/ThaPaKa(Naing)">9/ThaPaKa(Naing)</option> 
                <option value="9/SaKaNa(Naing)">9/SaKaNa(Naing)</option> 
                <option value="9/MaThaNa(Naing)">9/MaThaNa(Naing)</option> 
                <option value="9/TaTaOo(Naing)">9/TaTaOo(Naing)</option> 
                <option value="9/TaThaNa(Naing)">9/TaThaNa(Naing)</option> 
                <option value="9/NaHtaKa(Naing)">9/NaHtaKa(Naing)</option> 
                <option value="9/KaPaTa(Naing)">9/KaPaTa(Naing)</option> 
                <option value="9/NgaZaNa(Naing)">9/NgaZaNa(Naing)</option> 
                <option value="9/PaBaNa(Naing)">9/PaBaNa(Naing)</option> 
                <option value="9/MaLaNa(Naing)">9/MaLaNa(Naing)</option> 
                <option value="9/ThaSaNa(Naing)">9/ThaSaNa(Naing)</option> 
                <option value="9/WaTaNa(Naing)">9/WaTaNa(Naing)</option> 
                
                
               
                
                
                <option value="11/GaMaNa(Naing)">11/GaMaNa(Naing)</option>
                <option value="11/AhMaNa(Naing)">11/AhMaNa(Naing)</option>
                <option value="11/KaTaNa(Naing)">11/KaTaNa(Naing)</option>
                <option value="11/MaPaNa(Naing)">11/MaPaNa(Naing)</option>
                <option value="11/PaTaNa(Naing)">11/PaTaNa(Naing)</option>
                <option value="11/PaNaKa(Naing)">11/PaNaKa(Naing)</option>
                <option value="11/YaBaNa(Naing)">11/YaBaNa(Naing)</option>
                <option value="11/YaThaTa(Naing)">11/YaThaTa(Naing)</option>
                <option value="11/TaKaNa(Naing)">11/TaKaNa(Naing)</option>
                <option value="11/SaTaNa(Naing)">11/SaTaNa(Naing)</option>
                <option value="11/BaThaTa(Naing)">11/BaThaTa(Naing)</option>
                <option value="11/MaTaNa(Naing)">11/MaTaNa(Naing)</option>
                <option value="11/KaPhaNa(Naing)">11/KaPhaNa(Naing)</option>
                <option value="11/ThaTaNa(Naing)">11/ThaTaNa(Naing)</option>
                
                <option value="12/TaMaNa(Naing)">12/TaMaNa(Naing)</option>  
                <option value="12/OoKaTa(Naing)">12/OoKaTa(Naing)</option>  
                <option value="12/DaGaTa(Naing)">12/DaGaTa(Naing)</option>  
                <option value="12/DaGaMa(Naing)">12/DaGaMa(Naing)</option>  
                <option value="12/DaGaYa(Naing)">12/DaGaYa(Naing)</option>
                <option value="12/DaPaNa(Naing)">12/DaPaNa(Naing)</option>
                <option value="12/PaZaTa(Naing)">12/PaZaTa(Naing)</option>
                <option value="12/BaTaHta(Naing)">12/BaTaHta(Naing)</option>
                <option value="12/MaGaTa(Naing)">12/MaGaTa(Naing)</option>
                <option value="12/OoKaPa(Naing)">12/OoKaPa(Naing)</option>
                <option value="12/YaKaNa(Naing)">12/YaKaNa(Naing)</option>
                <option value="12/ThaYaKa(Naing)">12/ThaYaKa(Naing)</option>
                <option value="12/ThaKaTa(Naing)">12/ThaKaTa(Naing)</option>
                <option value="12/KaMaYa(Naing)">12/KaMaYa(Naing)</option>
                <option value="12/KaTaTa(Naing)">12/KaTaTa(Naing)</option>
                <option value="12/SaKaTa(Naing)">12/SaKaTa(Naing)</option>
                <option value="12/KaMaTa(Naing)">12/KaMaTa(Naing)</option>
                <option value="12/SaKhaNa(Naing)">12/SaKhaNa(Naing)</option>
                <option value="12/DaGaNa(Naing)">12/DaGaNa(Naing)</option>
                <option value="12/PaBaTa(Naing)">12/PaBaTa(Naing)</option>
                <option value="12/BaHaNa(Naing)">12/BaHaNa(Naing)</option>
                <option value="12/MaYaKa(Naing)">12/MaYaKa(Naing)</option>
                <option value="12/LaMaTa(Naing)">12/LaMaTa(Naing)</option>
                <option value="12/LaThaNa(Naing)">12/LaThaNa(Naing)</option>
                <option value="12/LaMaNa(Naing)">12/LaMaNa(Naing)</option>
                <option value="12/AhLaNa(Naing)">12/AhLaNa(Naing)</option>
                 <option value="12/TaKaNa(Naing)">12/TaKaNa(Naing)</option>  
                <option value="12/HtaTaPa(Naing)">12/HtaTaPa(Naing)</option>  
                <option value="12/MaGaNa(Naing)">12/MaGaNa(Naing)</option>  
                <option value="12/MaBaNa(Naing)">12/MaBaNa(Naing)</option>  
                <option value="12/YaPaTha(Naing)">12/YaPaTha(Naing)</option>
                <option value="12/LaKaNa(Naing)">12/LaKaNa(Naing)</option>
                <option value="12/LaThaYa(Naing)">12/LaThaYa(Naing)</option>
                <option value="12/AhSaNa(Naing)">12/AhSaNa(Naing)</option>
                <option value="12/KaTaNa(Naing)">12/KaTaNa(Naing)</option>
                <option value="12/KaKhaNa(Naing)">12/KaKhaNa(Naing)</option>
                <option value="12/KaKaKa(Naing)">12/KaKaKa(Naing)</option>
                <option value="12/KaMaNa(Naing)">12/KaMaNa(Naing)</option>
                <option value="12/KhaYaNa(Naing)">12/KhaYaNa(Naing)</option>
                <option value="12/SaKaKha(Naing)">12/SaKaKha(Naing)</option>
                <option value="12/TaTaNa(Naing)">12/TaTaNa(Naing)</option>
                <option value="12/DaLaNa(Naing)">12/DaLaNa(Naing)</option>
                <option value="12/ThaLaNa(Naing)">12/ThaLaNa(Naing)</option>
                <option value="12/TaKhaNa(Naing)">12/TaKhaNa(Naing)</option>
             
                

                
                
                            
        </select>
        <label for="nrc">NRC_NUMBER:</label>
        <input type="text" id="nrc2" name="nrc2" pattern="\d{6}" title="NRC number must be exactly 6 digits." required">
        
        <table>
            <tr>
                <td>
                    <label for="nrcFront">Your NRC-Front Photo:</label>
                    <div class="image-upload">
                        <input type="file" id="nrcFront" name="nrcFront" required>
                    </div>
                </td>
                <td>
                    <label for="nrcBack">Your NRC-Back Photo:</label>
                    <div class="image-upload">
                        <input type="file" id="nrcBack" name="nrcBack" required>
                    </div>
                </td>
            </tr>
        </table>
        <center>
        <table class="width">
            <tr>
                <td>
                    <label for="reqPhoto">Photo of Requester:</label>
                    <div class="image-upload">
                        <input type="file" id="reqPhoto" name="reqPhoto" required>
                    </div>
                </td>
            </tr>
        </table>
        </center>
        <label for="message">Description:</label>
        <% String diff = request.getParameter("diff");%>
        <input type="text" class="message-box" id="message" name="message" value="<%=diff%>">

        <input type="hidden" name="id" value="${user.id}">
        <center>
            <input type="submit" value="Register">
        </center>
        <div class="npbutton">
        <a href="requestform.jsp"><span>Cancel</span></a>
        </div> 
    </form>
   
</body>
</html>
