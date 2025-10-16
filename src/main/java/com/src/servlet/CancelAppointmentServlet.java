package com.src.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.src.dao.AppointmentDAO;

/**
 * Servlet implementation class CancelAppointmentServlet
 */
@WebServlet("/CancelAppointmentServlet")
public class CancelAppointmentServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public CancelAppointmentServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        String idParam = request.getParameter("id");  // ⚡ correct way
        if (idParam == null || idParam.isEmpty()) {
            response.getWriter().println("❌ Appointment ID missing!");
            return;
        }

        int id = Integer.parseInt(idParam);

        AppointmentDAO adao = new AppointmentDAO();
        if (adao.cancelAppointment(id)) {
            System.out.println("Cancelled!!!");
            response.sendRedirect(request.getContextPath() + "/view_appointment.jsp?msg=cancelled");
        } else {
            System.out.println("Not cancelled!!!");
            response.sendRedirect(request.getContextPath() + "/view_appointment.jsp?msg=Failed to cancel");
        }
    }


}
