package com.src.service;

import java.util.List;

import com.src.dao.AppointmentDAO;
import com.src.dao.DoctorSlotDAO;
import com.src.dao.PatientDAO;
import com.src.model.Appointment;
import com.src.model.DoctorSlot;
import com.src.model.Patient;

public class AppointmentServiceImpl implements AppointmentService {
	DoctorSlotDAO slotDAO = new DoctorSlotDAO();
    AppointmentDAO appointmentDAO = new AppointmentDAO();
    PatientDAO patientDAO = new PatientDAO();

	@Override
	public Appointment bookAppointment(Patient patient, int doctorId, int slotId) {
		try {
	        // 1️⃣ Check and reserve the slot
//	        boolean booked = slotDAO.markSlotAsBooked(slotId);
//	        if (!booked) {
//	            System.out.println("⚠️ Slot already taken!");
//	            return null;
//	        }

	        // 2️⃣ Get slot details (already reserved)
	        DoctorSlot slot = slotDAO.getSlotById(slotId);
	        if (slot == null) return null;

	        // 3️⃣ Get or create patient
	        int patientId = patientDAO.getPatientid(patient);
	        if (patientId == -1) {
	            patientId = patientDAO.addPatient(patient);
	            System.out.println(patientId);
	        }

	        // 4️⃣ Book appointment using your DAO
	        Appointment appointment = new Appointment(patientId, doctorId, slotId, slot.getSlotDateTime());
	        int appointmentId = appointmentDAO.bookAppointment(appointment);

	        if (appointmentId == -1) {
	            System.out.println("⚠️ Appointment slot conflict detected in DAO!");
	            // Optionally, roll back slot booking if desired
	            return null;
	        }

	        appointment.setAppointmentId(appointmentId);
	        System.out.println("✅ Appointment booked successfully: ID " + appointmentId);
	        return appointment;

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
		    return null;
	}


	@Override
	public boolean cancelAppointment(int appointmentId) {
		return appointmentDAO.cancelAppointment(appointmentId);
	}

	@Override
	public Appointment getAppointmentById(int appointmentId) {
		return appointmentDAO.getAppointmentById(appointmentId);
	}

	@Override
	public List<Appointment> getAppointmentsByPatient(int patientId) {
		return appointmentDAO.getAppointmentsByPatient(patientId);
	}

	@Override
	public List<Appointment> getAllAppointments() {
		return appointmentDAO.getAllAppointments();
	}


	@Override
	public boolean archiveAppointment(int appointmentId) {
		// TODO Auto-generated method stub
		return appointmentDAO.archiveAppointment(appointmentId);
	}


	@Override
	public List<Appointment> getPreviousAppointmentsByPatient(int patientId) {
		// TODO Auto-generated method stub
		return appointmentDAO.getPreviousAppointmentsByPatient(patientId);
	}


	@Override
	public List<Appointment> getAllPreviousAppointments() {
		// TODO Auto-generated method stub
		return appointmentDAO.getAllPreviousAppointments();
	}
	
}