package com.src.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.src.dao.AppointmentDAO;

/**
 * Servlet implementation class DeleteAppoint
 */
@WebServlet("/DeleteAppointmentServlet")
public class DeleteAppointmentServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DeleteAppointmentServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		try {
            int appointmentId = Integer.parseInt(request.getParameter("appointmentId"));

            AppointmentDAO dao = new AppointmentDAO();
            boolean deleted = dao.cancelAppointment(appointmentId);

            if (deleted) {
                System.out.println("Appointment deleted successfully!");
                response.sendRedirect(request.getContextPath() + "/viewAllAppointments.jsp?msg=cancelled");
            } else {
                System.out.println("Failed to delete appointment!");
                response.sendRedirect(request.getContextPath() + "/viewAllAppointments.jsp?msg=Failed to cancel");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

       
	}

}
