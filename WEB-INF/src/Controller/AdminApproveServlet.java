package Controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class AdminApproveServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int Id = Integer.parseInt(request.getParameter("Id"));
        int mId = Integer.parseInt(request.getParameter("mId"));
        String donationAmount =request.getParameter("donationAmount");

        AdminDonationDAO donationDAO = new AdminDonationDAO();
		 String totalAmount = donationDAO.getTotalAmountByDonorId(mId); 
        

        int remainingAmount =Integer.parseInt(totalAmount) - Integer.parseInt(donationAmount);
        

        if (remainingAmount >= 0) {
            donationDAO.saveDonationHistory(Id, donationAmount);
            request.setAttribute("message", "Donation approved successfully.");
        } else {
            request.setAttribute("message", "Insufficient funds. Cannot approve donation.");
        }

        request.getRequestDispatcher("result.jsp").forward(request, response);
    }
}
