<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@page import="Model.*"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Donor Table</title>
    <style>
        @import url("https://fonts.googleapis.com/css2?family=Poppins:wght@200;300;400;500;600;700&display=swap");

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Poppins", sans-serif;
        }

        body {
            min-height: 100vh;
            //display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            background: linear-gradient(135deg, #ff9a9e 0%, #fad0c4 100%);
        }

        .container {
            max-width: 700px;
            width: 100%;
            background: #fff;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
            border: 2px solid #ff6f61;
             margin-top:5%;
            
        }

        .container header {
            font-size: 1.8rem;
            color: #333;
            font-weight: 600;
            text-align: center;
            margin-bottom: 20px;
            text-transform: uppercase;
            
            
        }

        .form {
            margin-top: 10px;
            
        }

        .input-box {
            width: 100%;
            margin-top: 15px;
        }

        .input-box label {
            color: #555;
            font-weight: 500;
            margin-bottom: 5px;
            display: block;
        }

        .form .input-box input,
        .form .select-box select {
            width: 100%;
            padding: 10px;
            border: 2px solid #ff6f61;
            border-radius: 8px;
            font-size: 1rem;
            color: #333;
            background-color: #f9f9f9;
            transition: border-color 0.3s;
        }

        .form .input-box input:focus,
        .form .select-box select:focus {
            border-color: #ff3d00;
        }

        .form .select-box {
            margin-top: 15px;
            
        }

        .form button {
            height: 55px;
            width: 100%;
            color: #fff;
            font-size: 1.1rem;
            font-weight: 600;
            margin-top: 30px;
            border: none;
            cursor: pointer;
            border-radius: 8px;
            background: #ff6f61;
            transition: background 0.3s ease;
        }

        .form button:hover {
            background: #ff3d00;
        }

        .form-group {
            margin-top: 15px;
        }

        .form-group label {
            color: #555;
            font-weight: 500;
            display: block;
            margin-bottom: 5px;
        }

        .form-group select,
        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 10px;
            border: 2px solid #ff6f61;
            border-radius: 8px;
            font-size: 1rem;
            color: #333;
            background-color: #f9f9f9;
            transition: border-color 0.3s;
        }

        .form-group textarea {
            height: 100px;
            resize: none;
        }

        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            border-color: #ff3d00;
        }

        /* Responsive Design */
        @media screen and (max-width: 500px) {
            .form .column {
                flex-wrap: wrap;
            }
            .form .gender-option {
                row-gap: 15px;
            }
            .form .input-box input,
            .form .select-box select,
            .form-group select,
            .form-group input,
            .form-group textarea {
                font-size: 0.9rem;
            }

            .container {
                padding: 15px;
            }

            .container header {
                font-size: 1.5rem;
            }

            .form button {
                font-size: 1rem;
            }
        }
        .npbutton{
    font-size: 30px;
    text-align: center;
    margin-top: 30px;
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
<%@include file="donateheader.jsp"%>
<%
User user=new User();
user=(User)session.getAttribute("user");
%>
<center>
    <section class="container">
        <header>Registration Form</header>
        <p><font color="red">${message}</font></p>
        <form action="Food1" class="form" method="post">
            <div class="input-box">
                <label>Full Name</label>
                <input type="text" placeholder="Enter full name" name="name" required value="${user.name}">
            </div>
            <div class="input-box">
                <label>Email Address</label>
                <input type="email" placeholder="Enter email address" name="email" required value="${user.email}">
            </div>
            <div class="input-box">
                <label>Phone</label>
                <input type="text" name="phone" pattern="\d{6,11}" title="Phone number must be between 6 and 11 digits." placeholder="Enter phone number" required value="${user.phone}">
            </div>
            <div class="input-box">
                <label>Address</label>
                <input type="text" placeholder="Enter Your address" name="address" required value="${fo.address}">
            </div>
            <div class="input-box">
                <label>Donate Date</label>
                <input type="date" placeholder="Enter birth date" name="donateDate" required value="${fo.donateDate}">
            </div>

            <div class="form-group">
                <label for="nrc">NRC:</label>
                <select id="nrc1" name="nrc1" required value="${fo.nrc}">
                    <option value="1/BaMaNa(Naing)">1/BaMaNa(Naing)</option>
                <option value="1/MaKaNa(Naing)">1/MaKaNa(Naing)</option>
                <option value="1/MaNyaNa(Naing)">1/MaNyaNa(Naing)</option>
                <option value="1/MaKaNa(Naing)">1/MaKaNa(Naing)</option>
                <option value="1/YaKaNa(Naing)">1/YaKaNa(Naing)</option>
                <option value="1/WaMaNa(Naing)">1/WaMaNa(Naing)</option>
                <option value="1/KhaPhaNa(Naing)">1/KhaPhaNa(Naing)</option>
                <option value="1/KhaLaPha(Naing)">1/KhaLaPha(Naing)</option>
                <option value="1/SaLaNa(Naing)">1/SaLaNa(Naing)</option>
                <option value="1/TaNaNa(Naing)">1/TaNaNa(Naing)</option>
                <option value="1/NaMaNa(Naing)">1/NaMaNa(Naing)</option>
                <option value="1/PaTaAh(Naing)">1/PaTaAh(Naing)</option>
                <option value="1/PhaKaNa(Naing)">1/PhaKaNa(Naing)</option>
                <option value="1/MaSaNa(Naing)">1/MaSaNa(Naing)</option>
                <option value="1/MaKhaBa(Naing)">1/MaKhaBa(Naing)</option>
                <option value="1/MaMaNa(Naing)">1/MaMaNa(Naing)</option>
                <option value="1/AhGaYa(Naing)">1/AhGaYa(Naing)</option>
                <option value="1/SaPaBa(Naing)">1/SaPaBa(Naing)</option>
                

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
                <option value="5/MaMaNa(Naing)">5/MaMaNa(Naing)</option>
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
                
                
                <option value="7/PaKhaNa(Naing)">7/PaKhaNa(Naing)</option> 
                <option value="7/KaTaKha(Naing)">7/KaTaKha(Naing)</option>
                <option value="7/ZaKaNa(Naing)">7/ZaKaNa(Naing)</option>
                <option value="7/NyaLaPa(Naing)">7/NyaLaPa(Naing)</option>
                <option value="7/TaNgaNa(Naing)">7/TaNgaNa(Naing)</option>
                <option value="7/NaTaLa(Naing)">7/TaNgaNa(Naing)</option>
                <option value="7/KaWaNa(Naing)">7/KaWaNa(Naing)</option>
                <option value="7/PaMaNa(Naing)">7/PaMaNa(Naing)</option>
                <option value="7/PaTaNa(Naing)">7/PaTaNa(Naing)</option>
                <option value="7/PhaMaNa(Naing)">7/PhaMaNa(Naing)</option>
                <option value="7/MaLaNa(Naing)">7/MaLaNa(Naing)</option>
                <option value="7/YaTaYa(Naing)">7/YaTaYa(Naing)</option>
                <option value="7/LaPaTa(Naing)">7/LaPaTa(Naing)</option>
                <option value="7/WaMaNa(Naing)">7/WaMaNa(Naing)</option>
                <option value="7/ThaWaTa(Naing)">7/ThaWaTa(Naing)</option>
                <option value="7/ThaKaNa(Naing)">7/ThaKaNa(Naing)</option>
                <option value="7/AhPhaNa(Naing)">7/AhPhaNa(Naing)</option>
                <option value="7/MaNyaNa(Naing)">7/MaNyaNa(Naing)</option>
                <option value="7/PaKhaNa(Naing)">7/PaKhaNa(Naing)</option>
                <option value="7/DaOoNa(Naing)">7/DaOoNa(Naing)</option>
                <option value="7/ThaNaPa(Naing)">7/ThaNaPa(Naing)</option>
                <option value="7/HtaTaPa(Naing)">7/HtaTaPa(Naing)</option>
                <option value="7/AhTaNa(Naing)">7/AhTaNa(Naing)</option>
                <option value="7/KaKaNa(Naing)">7/KaKaNa(Naing)</option>
                <option value="7/YaKaNa(Naing)">7/YaKaNa(Naing)</option>
                <option value="7/KaPaKa(Naing)">7/KaPaKa(Naing)</option>
                <option value="7/YaTaNa(Naing)">7/YaTaNa(Naing)</option>
                <option value="7/PaTaNa(Naing)">7/PaTaNa(Naing)</option>
                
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
                
                
                <option value="10/ThaHtaNa(Naing)">10/ThaHtaNa(Naing)</option>
                <option value="10/MaLaNa(Naing)">10/MaLaNa(Naing)</option>
                <option value="10/KaMaYa(Naing)">10/KaMaYa(Naing)</option>
                <option value="10/KaHtaNa(Naing)">10/KaHtaNa(Naing)</option>
                <option value="10/KhaSaNa(Naing)">10/KhaSaNa(Naing)</option>
                <option value="10/PaMaNa(Naing)">10/PaMaNa(Naing)</option>
                <option value="10/BaLaNa(Naing)">10/BaLaNa(Naing)</option>
                <option value="10/MaDaNa(Naing)">10/MaDaNa(Naing)</option>
                <option value="10/YaMaNa(Naing)">10/YaMaNa(Naing)</option>
                <option value="10/ThaPhaNa(Naing)">10/ThaPhaNa(Naing)</option>
                
                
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
             
                
                <option value="14/PaThaNa(Naing)">14/PaThaNa(Naing)</option>
                <option value="14/HaThaTa(Naing)">14/HaThaTa(Naing)</option>
                <option value="14/MaAhPa(Naing)">14/MaAhPa(Naing)</option>
                <option value="14/MaMaNa(Naing)">14/MaMaNa(Naing)</option>
                <option value="14/PhaPaNa(Naing)">14/PhaPaNa(Naing)</option>
                <option value="14/LaPaTa(Naing)">14/LaPaTa(Naing)</option>
                <option value="14/KaKaHta(Naing)">14/KaKaHta(Naing)</option>
                <option value="14/NgaPaTa(Naing)">14/NgaPaTa(Naing)</option>
                <option value="14/ThaPaNa(Naing)">14/ThaPaNa(Naing)</option>
                <option value="14/KaKaNa(Naing)">14/KaKaNa(Naing)</option>
                <option value="14/KaPaNa(Naing)">14/KaPaNa(Naing)</option>
                <option value="14/YaKaNa(Naing)">14/YaKaNa(Naing)</option>
                <option value="14/ZaLaNa(Naing)">14/ZaLaNa(Naing)</option>
                <option value="14/LaMaNa(Naing)">14/LaMaNa(Naing)</option>
                <option value="14/MaAhNa(Naing)">14/MaAhNa(Naing)</option>
                <option value="14/KaKhaNa(Naing)">14/KaKhaNa(Naing)</option>
                <option value="14/AhGaPa(Naing)">14/AhGaPa(Naing)</option>
                <option value="14/AhMaNa(Naing)">14/AhMaNa(Naing)</option>
                <option value="14/WaKhaMa(Naing)">14/WaKhaMa(Naing)</option>
                <option value="14/PaTaNa(Naing)">14/WaKhaMa(Naing)</option>
                <option value="14/NyaTaNa(Naing)">14/NyaTaNa(Naing)</option>
                <option value="14/DaNaPha(Naing)">14/DaNaPha(Naing)</option>
                <option value="14/BaKaLa(Naing)">14/BaKaLa(Naing)</option> 
                <option value="14/KaLaNa(Naing)">14/KaLaNa(Naing)</option>
                <option value="14/DaDaYa(Naing)">14/DaDaYa(Naing)</option>
                <option value="14/MaMaKa(Naing)">14/MaMaKa(Naing)</option>
                </select>
                 <label for="nrc">NRC_Number:</label>
                <input type="text"  pattern="\d{6}" title="Phone number must be 6 digits." id="nrc2" name="nrc2" required>
            </div>

            <div class="form-group">
                <label for="food">Type of Food:</label>
                <select name="foodType" id="foodType" required value="${fo.foodType}">
                    <option value="Rice">Rice</option>
                    <option value="Bread">Bread</option>
                    <option value="Eggs">Vegetable</option>
                    <option value="Dry beans">Dry beans</option>
                    <option value="Dry_Noodles">Dry_Nodles</option>
                    <option value="Salt">Salt</option>
                    <option value="Oil">Oil</option>
                    <option value="Onion">Onion</option>
                    <option value="Clothes">Clothes</option>
                </select>
            </div>

            <div class="form-group">
                <label for="amount">Food Amount:</label>
                <input type="text" name="amount" placeholder="Enter Your Food Amount" required value="${fo.amount}">
            </div>

            <div class="form-group">
                <label for="desc">Description:</label>
                <textarea name="description" required>${fo.description}</textarea>
            </div>

            <input type="hidden" name="id" value="${fo.foodid}">
            <button type="submit">Submit</button>
            
            <div class="npbutton">
        <a href="donateform.jsp"><span>Cancel</span></a>
        </div> 
            
        </form>
    </section>
    </center>
</body>

</html>
