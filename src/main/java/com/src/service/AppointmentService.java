package com.src.service;

import java.util.List;

import com.src.model.Appointment;
import com.src.model.Patient;

public interface AppointmentService {
	
	public Appointment bookAppointment(Patient patient, int doctorId, int slotId);
    public boolean cancelAppointment(int appointmentId);
    public boolean archiveAppointment(int appointmentId);
    public Appointment getAppointmentById(int appointmentId);
    public List<Appointment> getAppointmentsByPatient(int patientId);
    public List<Appointment> getPreviousAppointmentsByPatient(int patientId);
    public List<Appointment> getAllAppointments();
    public List<Appointment> getAllPreviousAppointments();
}

