package Controller;

import java.io.IOException;
import java.sql.*;
import java.util.List;
/*import java.util.ArrayList;
import java.util.List;*/

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import DAO.FeedbackDAO;
import Model.Userfeedback;
@WebServlet("/UserFeedback1")
public class UserFeedbackController extends HttpServlet {
	FeedbackDAO fbdao;
	Connection con=null;
	public UserFeedbackController(){
		fbdao=new FeedbackDAO();
	}
	RequestDispatcher rd;
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {
		String id=req.getParameter("id");
		String name=req.getParameter("name");
		String email=req.getParameter("email");
		String message=req.getParameter("message");
		Userfeedback ufb=new Userfeedback();
		ufb.setName(name);
		ufb.setEmail(email);
		ufb.setMessage(message);
		System.out.print(id+" "+name+" "+email+" "+message);
		if(id.isEmpty()||id==null){
			if(fbdao.save(ufb)){
				req.setAttribute("MSG","Successfully Send!");
				rd=req.getRequestDispatcher("/contactus.jsp");
				rd.forward(req,resp);
			}else {
				req.setAttribute("MSG", "You Id not correct");
				rd=req.getRequestDispatcher("/error.jsp");
				rd.include(req, resp);
			}
		}
	}
	protected void doGet(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {
		String action=req.getParameter("action");
		String id=req.getParameter("id");
		if(action.equals("DELETE")){
			if(fbdao.delete(Integer.parseInt(id)))
				req.setAttribute("MSG","Successfully Deleted!");
			listUser(req,resp);
		}
	}
	private void listUser(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		List<Userfeedback>userfeedbackList=fbdao.get();
		req.setAttribute("feedbackList",userfeedbackList);
		rd=req.getRequestDispatcher("/userfeedbacklist.jsp");
		rd.forward(req,resp);
}
}

