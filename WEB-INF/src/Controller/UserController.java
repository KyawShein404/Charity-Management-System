package Controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.annotation.WebServlet;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import DAO.UserDAO;
import Model.User;
/*import Util.UserDBconnection;*/

@WebServlet("/UserdeleteServlet")
public class UserController extends HttpServlet {

	
	private static final long serialVersionUID = 1L;
	UserDAO udao;
	
	public UserController(){
		 udao=new UserDAO();
	}
	RequestDispatcher rd;

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {
		String id=req.getParameter("id");
		String name=req.getParameter("name");
		String phone=req.getParameter("phone");
		String email=req.getParameter("email");
		String pass=req.getParameter("password");
		String cpass=req.getParameter("cpassword");
		
		HttpSession session=req.getSession();
		
		
		User user=new User();
		user.setName(name);
		user.setPhone(phone);
		user.setEmail(email);
		user.setPassword(pass);
		user.setCPassword(cpass);
		
		System.out.print(id+" "+name+" "+phone+" "+email+" "+pass+" "+cpass+"");
		if(id.isEmpty()||id==null){
			if(pass.equals(cpass)){
				if(udao.save(user)){
				rd=req.getRequestDispatcher("/userlogin.jsp");
				rd.forward(req, resp);
				session.setAttribute("user", user);
				}			
			}
			else if(pass!=cpass){
				req.setAttribute("MSG","Check Your Confirm Pssword!");
				rd=req.getRequestDispatcher("/usercreateacc.jsp");
				rd.include(req, resp);
			}
	}
}
	protected void doGet(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {
		String action=req.getParameter("action");
		String id=req.getParameter("id");
		if(action!=null){
			if(udao.delete(Integer.parseInt(id)))
				req.setAttribute("MSG","Successfully Deleted!");
			listUser(req,resp);
		}
	}
	private void listUser(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		List<User> userList=udao.get();
		req.setAttribute("userList",userList);
		rd=req.getRequestDispatcher("/userlist.jsp");
		rd.forward(req, resp);
}
}
	
	

