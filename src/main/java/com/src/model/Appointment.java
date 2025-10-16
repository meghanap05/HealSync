package com.src.model;

import java.time.LocalDateTime;


import com.src.annotations.NewColumn;
import com.src.annotations.NewEntity;

@NewEntity(tableName = "appointment")
public class Appointment {
	
	@NewColumn(name = "appointment_id",primaryKey = true, nullable = false)
    private int appointmentId;
	
	@NewColumn(name = "patientt_id",primaryKey = false, nullable = false)
    private int patientId;
	
	@NewColumn(name = "doctor_id",primaryKey = false, nullable = false)
    private int doctorId; 
	
	@NewColumn(name = "slot_id",primaryKey = false, nullable = false)
    private int slotId;
	
	@NewColumn(name = "appointment_datetime",primaryKey = false, nullable = false)
    private LocalDateTime appointmentDateTime;

    public Appointment() {}

    public Appointment(int patientId, int doctorId, int slotId, LocalDateTime appointmentDateTime) {
        this.patientId = patientId;
        this.doctorId = doctorId;
        this.slotId = slotId;
        this.appointmentDateTime = appointmentDateTime;
    }

    public Appointment(int appointmentId, int patientId, int doctorId, int slotId, LocalDateTime appointmentDateTime) {
        this.appointmentId = appointmentId;
        this.patientId = patientId;
        this.doctorId = doctorId;
        this.slotId = slotId;
        this.appointmentDateTime = appointmentDateTime;
    }

    public int getAppointmentId() {
        return appointmentId;
    }
    public void setAppointmentId(int appointmentId) {
        this.appointmentId = appointmentId;
    }
    public int getPatientId() {
        return patientId;
    }
    public void setPatientId(int patientId) {
        this.patientId = patientId;
    }
    public int getDoctorId() {
        return doctorId;
    }
    public void setDoctorId(int doctorId) {
        this.doctorId = doctorId;
    }
    
    public int getSlotId() {
		return slotId;
	}

	public void setSlotId(int slotId) {
		this.slotId = slotId;
	}

	public LocalDateTime getAppointmentDateTime() {
		return appointmentDateTime;
    }
    public void setAppointmentDateTime(LocalDateTime appointmentDateTime) {
        this.appointmentDateTime = appointmentDateTime;
    }
}
