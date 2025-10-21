<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Donate Registeration&amp;Donate Registration</title>
<style>
@import url("https://fonts.googleapis.com/css?family=Poppins:400,500,600,700&display=swap");
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}
html,
body {
   min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 20px;
  background: #282a36;
}
::selection {
  background: #1a75ff;
  color: #fff;
}
.form-body{
width:10000%;
height:10000%;
}



.wrapper {
  overflow: hidden;
  max-width: 390px;
  background: #fff;
  padding: 30px;
  border-radius: 15px;
  box-shadow: 0px 15px 20px rgba(0, 0, 0, 0.1);
}
.wrapper .title-text {
  display: flex;
  width: 200%;
}
.wrapper .title {
  width: 50%;
  font-size: 35px;
  font-weight: 600;
  text-align: center;
  transition: all 0.6s cubic-bezier(0.68, -0.55, 0.265, 1.55);
}
.wrapper .slide-controls {
  position: relative;
  display: flex;
  height: 50px;
  width: 100%;
  overflow: hidden;
  margin: 30px 0 10px 0;
  justify-content: space-between;
  border: 1px solid lightgrey;
  border-radius: 15px;
}
.slide-controls .slide {
  height: 100%;
  width: 100%;
  color: #fff;
  font-size: 18px;
  font-weight: 500;
  text-align: center;
  line-height: 48px;
  cursor: pointer;
  z-index: 1;
  transition: all 0.6s ease;
}
.slide-controls label.signup {
  color: #000;
}
.slide-controls .slider-tab {
  position: absolute;
  height: 100%;
  width: 50%;
  left: 0;
  z-index: 0;
  border-radius: 15px;
  background: -webkit-linear-gradient(left, #003366, #004080, #0059b3, #0073e6);
  transition: all 0.6s cubic-bezier(0.68, -0.55, 0.265, 1.55);
}
input[type="radio"] {
  display: none;
}
#signup:checked ~ .slider-tab {
  left: 50%;
}
#signup:checked ~ label.signup {
  color: #fff;
  cursor: pointer;
  user-select: none;
}
#signup:checked ~ label.login {
  color: #000;
}
#login:checked ~ label.signup {
  color: #000;
}
#login:checked ~ label.login {
  cursor: default;
  user-select: none;
}
.wrapper .form-container {
  width: 100%;
  overflow: hidden;

}
.form-container .form-inner {
  display: flex;
  width: 200%;

}
.form-container .form-inner form {
  width: 50%;
  transition: all 0.6s cubic-bezier(0.68, -0.55, 0.265, 1.55);

}
.form-inner form .field {
  height: 50px;
  width: 100%;
  margin-top: 20px;
    align-items: center;
column-gap: 50px;
  flex-wrap: wrap;


}
.form-inner form .field input {
  height: 100%;
  width: 300%;
  outline: none;
  padding-left: 15px;
  border-radius: 15px;
  border: 1px solid lightgrey;
  border-bottom-width: 2px;
  font-size: 17px;
  transition: all 0.3s ease;
    align-items: center;
column-gap: 50px;
  flex-wrap: wrap;

}
.form-inner form .field input:focus {
  border-color: #1a75ff;

  /* box-shadow: inset 0 0 3px #fb6aae; */
}
.form-inner form .field input::placeholder {
  color: #999;
  transition: all 0.3s ease;

}
form .field input:focus::placeholder {
  color: #1a75ff;

}
.form-inner form .pass-link {
  margin-top: 5px;

}
.form-inner form .signup-link {
  text-align: center;
  margin-top: 30px;

}
.form-inner form .pass-link a,
.form-inner form .signup-link a {
  color: #1a75ff;
  text-decoration: none;
  
}
.form-inner form .pass-link a:hover,
.form-inner form .signup-link a:hover {
  text-decoration: underline;

}
form .btn {
  height: 50px;
  width: 100%;
  border-radius: 15px;
  position: relative;
  overflow: hidden;
        

}
form .btn .btn-layer {
  height: 100%;
  width: 300%;
  position: absolute;
  left: -100%;
  background: -webkit-linear-gradient(
    right,
    #003366,
    #004080,
    #0059b3,
    #0073e6
  );
  border-radius: 15px;
  transition: all 0.4s ease;

}
form .btn:hover .btn-layer {
  left: 0;
}
form .btn input[type="submit"] {
  height: 100%;
  width: 100%;
  z-index: 1;
  position: relative;
  background: none;
  border: none;
  color: #fff;
  padding-left: 0;
  border-radius: 15px;
  font-size: 20px;
  font-weight: 500;
  cursor: pointer;

}
</style>

</head>
<body>
<main class="form-body">
	<!-- No Change -->

	<div class="wrapper">
		<div class="title-text">
			<div class="title login">Donate Registeration</div>
			<div class="title signup">Donate Registeration</div>
		</div>
		<div class="form-container">
			<div class="slide-controls">
				 
				<label for="login" class="slide login" name="money">Money Donate</label>
				<label for="signup" class="slide signup" name="food">Food Donate</label>
				<div class="slider-tab"></div>
			</div>

			<!--  -->

			<div class="form-inner">
			
			
				<form action="money" class="login">

					<table>
						<tr>
							<div class="input-box">
								<td><label>Full Name</label>
								</td>
								<td><input type="text" placeholder="Enter full name"
									required />
								</td>

							</div>
						</tr>

						<tr>
							<div class="input-box">
								<td><label>Email Address</label>
								</td>
								<td><input type="text" placeholder="Enter email address"
									required />
								</td>
							</div>
						</tr>


						<tr>
							<td><label for="phone">Phone:</label>
							</td>
							<td><input type="tel" id="phone" name="phone" required>
							</td>
						</tr>

						<tr>
							<td><label for="addr">Address:</label>
							</td>
							<td><input type="addr" id="addr" name="addr" required><br>
							</td>
						</tr>



						<tr>
							<div class="input-box">
								<td><label>Today Date</label>
								</td>
								<td><input type="date" placeholder="Enter  date" required />
								</td>
							</div>
						</tr>

						<tr>
							<div>
								<td><label for="nrc">NRC:</label>
								</td>
								<td><select id="nrc" name="nrc" required>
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
        
                
                <option value="8/MaKaNa(Naing)">8/MaKaNa(Naing)</option> 
                <option value="8/KhaMaNa(Naing)">8/KhaMaNa(Naing)</option> 
                <option value="8/PaKhaKa(Naing)">8/PaKhaKa(Naing)</option> 
                <option value="8/ThaYaNa(Naing)">8/ThaYaNa(Naing)</option> 
                <option value="8/GaGaNa(Naing)">8/GaGaNa(Naing)</option> 
                <option value="8/NaMaNa(Naing)">8/NaMaNa(Naing)</option> 
                <option value="8/MaThaNa(Naing)">8/MaThaNa(Naing)</option> 
      

                
                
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
               
    
									</select>
								</td>
								<tr>
									<td><label for="nrcc"> </label>
									</td>
									<td>
									<input type="nrc" id="nrc" name="nrcnumber" required>
									</td>
							</div>
						</tr>
						
						<tr>
							<td><label for="amount">Amount:</label>
							</td>
							<td><input type="amo" id="amo" name="amo" required>
							</td>
						</tr>
						<tr>
						<div class="input-box">
							<label>Font of Payment Photo</label>
							<input type="file" name="image" accept="image/*">
						</div></tr>
						<tr>
							<td><label for="desc">Description:</label></td>
							<td><textarea name="description"></textarea>
							</td>
						</tr>
					</table>
					<!-- No Change -->
					<div class="field btn">
						<div class="btn-layer"></div>
						<input type="submit" value="Donate" name="donate">
					</div>

		</form>
				
				
				
				
				
				
		<form action="food1" class="Donate" method="post">
					<table>
            <tr>
              <div class="input-box">
                <td><label>Full Name</label>
                </td>
                <td><input type="text" placeholder="Enter full name" name="fullname" required />
                </td>

              </div>
            </tr>
			<tr>
              <div class="input-box">
                <td><label>Email Address</label>
                </td>
                <td><input type="text" placeholder="Enter email address" name="email" required />
                </td>
              </div>
            </tr>


            <tr>
              <td><label for="phone">Phone:</label>
              </td>
              <td><input type="tel" id="phone" name="phone" required>
              </td>
            </tr>

            <tr>
              <td><label for="addr">Address:</label>
              </td>
              <td><input type="addr" id="addr" name="address" required><br>
              </td>
            </tr>



            <tr>
              <div class="input-box">
                <td><label>Donate Date</label>
                </td>
                <td><input type="date" placeholder="Enter date" name="donatedate" required />
                </td>
              </div>
            </tr>

            <tr>
              <div>
                <td><label for="nrc">NRC:</label>
                </td>
                <td><select id="nrc" name="nrc" required>
                    <option value="5/MaYaNa(Naing)">5/MaYaNa(Naing)</option>
                    <option value="5/BaTaLa(Naing)">5/BaTaLa(Naing)</option>
                    <option value="5/MaMaNa(Naing)">5/MaMaNa(Naing)</option>
                    <option value="5/MaMaTa(Naing)">5/MaMaTa(Naing)</option>
                    <option value="5/MaKaNa(Naing)">5/MaKaNa(Naing)</option>
                    <option value="5/HaMaLa(Naing)">5/HaMaLa(Naing)</option>
                    <option value="5/KaTaNa(Naing)">5/KaTaNa(Naing)</option>
                </select>
                </td>
                <tr>
                  <td><label for="nrcc"> </label>
                  </td>
                  <td><input type="nrc" id="nrc" name="nrcno" required>
                  </td>
              </div>
            </tr>
              

            <tr>
              <td><label for="Type of Food">Type of Food:</label>
              </td>
              <td><select id="food"  max="100" name="typeoffood" required>
                  <option value="Bread">Bread</option>
                  <option value="Rice">Rice</option>
                  <option value="Pured Water">Pured Water</option>
                  <option value="Noodles">Noodles</option>
                  <option value="Canned Food">Canned Food</option>
              </select>
              </td>
            </tr>

            <tr>
              <td><label for="qua">Quantity:</label>
              </td>
              <td><input type="number" id="qua" name="quantity" max="300" required>
              </td>
            </tr>
			<tr>
              <td><label for="desc">Description:</label></td>
              <td><textarea name="description" value="description"></textarea>
              </td>
				</tr>
          	</table>
          	<td><input type="hidden" name="id" value="${donorfood.id}"></td>
					</tr>
					<div class="field btn">
						<div class="btn-layer">
					</div>
						<input type="submit" value="Donate">
				</form>
				
				</main>
	<script src="registration1.jsp"></script>
</body>
</html>
<!-- -->