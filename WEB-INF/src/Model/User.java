package Model;

public class User {
		private int id;
		private String name;
		private String email;
		private String phone;
		private String password;
		private String cpassword;
		private String charity;
		
			public int getId() {
			 return id;
			 }
			 public  void setId(Integer id) {
			 this.id = id;
			 }
			 public String getName() {
			 return name;
			 }
			 public void setName(String name) {
			 this.name = name;
			 }
			 public String getPhone() {
				 return phone;
				 }
				 public void setPhone(String phone) {
				 this.phone = phone;
				 }
			 public String getEmail() {
			 return email;
			 }
			 public void setEmail(String email) {
			 this.email = email;
			 }
			 
			 public String getPassword() {
				 return password;
			 }
			 public void setPassword(String password) {
				 this.password = password;
			 }
			 public String getCPassword() {
				 return cpassword;
			 }
			 public void setCPassword(String cpassword) {
				 this.cpassword = cpassword;
			 }
			 
			 public String getCharity() {
				 return charity;
				 }
				 public void setCharity(String charity) {
				 this.charity = charity;
				 }
	}

