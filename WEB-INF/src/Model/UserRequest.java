package Model;

public class UserRequest {
	private int id;
	private String name;
	private String address;
	private String email;
	private String phone;
	private String nrcwest;
	private String nrceast;
	private String reqphoto;
	private String video;
	private String message;
	private String nrc;
	
	private int status;
	
	
	public int getStatus() {
		return status;
	}
	public void setStatus(int status) {
		this.status = status;
	}
	public String getReqphoto() {
		return reqphoto;
	}
	public void setReqphoto(String reqphoto) {
		this.reqphoto = reqphoto;
	}
	public void setId(int id) {
		this.id = id;
	}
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
		 public String getAddress() {
			 return address;
		 }
		 public void setAddress(String address) {
			 this.address = address;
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
		 
		 
		 public String getNrceast() {
			 return nrceast;
		 }
		 public void setNrceast(String nrceast) {
			 this.nrceast = nrceast;
		 }
		 
		 public String getNrcwest(){
			 return nrcwest;
		 }
		 public void setNrcwest(String nrcwest){
			 this.nrcwest=nrcwest;
		 }
			public String getNrc() {
				return nrc;
			}
			public void setNrc(String nrc) {
				this.nrc = nrc;
			}
			
			public String getVideo() {
				 return video;
			 }
			 public void setVideo(String video) {
				 this.video = video;
			 }
		 public String getMessage() {
			 return message;
		 }
		 public void setMessage(String message) {
			 this.message = message;
		 }
		 
		 
		 
}

