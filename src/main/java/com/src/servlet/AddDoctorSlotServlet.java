package com.src.servlet;

import com.src.dao.DoctorSlotDAO;
import com.src.model.DoctorSlot;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;

@WebServlet("/AddDoctorSlotServlet")
public class AddDoctorSlotServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        Integer adminId = (Integer) session.getAttribute("userId");
        if (adminId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            // Parse form parameters
            int doctorId = Integer.parseInt(request.getParameter("doctorId"));
            LocalDate date = LocalDate.parse(request.getParameter("date"));
            LocalTime time = LocalTime.parse(request.getParameter("time"));

            LocalDateTime slotDateTime = LocalDateTime.of(date, time);

            // Use DAO to add the slot
            DoctorSlotDAO dao = new DoctorSlotDAO();
            dao.addSlot(doctorId, slotDateTime); // slot automatically 30 min (no duration needed)

            // Redirect back with success message
            response.sendRedirect("addDoctorSlot.jsp?msg=Slot added successfully");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("addDoctorSlot.jsp?msg=Invalid input");
        }
    }
}
