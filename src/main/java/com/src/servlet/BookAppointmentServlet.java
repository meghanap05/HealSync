package com.src.servlet;

import com.src.dao.*;
import com.src.model.*;
import com.src.service.AppointmentService;
import com.src.service.AppointmentServiceImpl;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.*;

@WebServlet("/BookAppointmentServlet")

public class BookAppointmentServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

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
                out.println("setTimeout(function(){ window.location.href = 'dashboard_patient.jsp'; }, 3000);");
                out.println("</script>");
            } else {
                out.println("<h3 style='color:red'>Failed to book appointment!</h3>");
                out.println("<p>Returning to booking page...</p>");
                out.println("<script>");
                out.println("setTimeout(function(){ window.location.href = 'book_appointment.jsp'; }, 3000);");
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
