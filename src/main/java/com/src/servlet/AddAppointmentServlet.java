package com.src.servlet;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.src.dao.PatientDAO;
import com.src.model.Appointment;
import com.src.model.Patient;
import com.src.service.AppointmentService;
import com.src.service.AppointmentServiceImpl;

/**
 * Servlet implementation class AddAppointmentServlet
 */
@WebServlet("/AddAppointmentServlet")
public class AddAppointmentServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AddAppointmentServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String doctorParam = request.getParameter("doctorId");
        String slotParam = request.getParameter("slotId");

        if (doctorParam == null || doctorParam.isEmpty() ||
            slotParam == null || slotParam.isEmpty()) {
            out.println("<h3 style='color:red'>Please select both Doctor and Slot before booking!</h3>");
            return;
        }

        int doctorId = Integer.parseInt(doctorParam);
        int slotId = Integer.parseInt(slotParam);

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String gender = request.getParameter("gender");
        

        try {
            Patient p = new Patient(name, email, phone, gender);
            PatientDAO pdao = new PatientDAO();
            if(! pdao.isPatientExists(p)) {
            	System.out.println("After: " + pdao.addPatient(p));
            }
            
            AppointmentService aser = new AppointmentServiceImpl();
            Appointment appointment = aser.bookAppointment(p, doctorId, slotId);
            System.out.println(appointment);
            
            if (appointment != null) {
                out.println("<h3 style='color:green'>Appointment booked successfully!</h3>");
                out.println("<p>You will be redirected to your dashboard shortly...</p>");
                out.println("<script>");
                out.println("setTimeout(function(){ window.location.href = 'dashboard_admin.jsp'; }, 3000);");
                out.println("</script>");
            } else {
                out.println("<h3 style='color:red'>Failed to book appointment!</h3>");
                out.println("<p>Returning to booking page...</p>");
                out.println("<script>");
                out.println("setTimeout(function(){ window.location.href = 'addAppointment.jsp'; }, 3000);");
                out.println("</script>");
            }

            
//            int success = adao.bookAppointment(appointment);
//            if (success != -1)
//            
        } catch (Exception e) {
            e.printStackTrace(out);
        }
	}

}
