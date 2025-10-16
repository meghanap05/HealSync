package com.src.model;


import com.src.annotations.NewColumn;
import com.src.annotations.NewEntity;

@NewEntity(tableName = "doctors")
public class Doctor {
	
	@NewColumn(name = "doctor_id", primaryKey = true, nullable = false)
    private int doctorId;
	
	@NewColumn(name = "name", primaryKey = false, nullable = false)
    private String name;
	
	@NewColumn(name = "specialization", primaryKey = false, nullable = false)
    private String specialization;

    public Doctor() {}

    public Doctor(int doctorId, String name, String specialization) {
        this.doctorId = doctorId;
        this.name = name;
        this.specialization = specialization;
    }

    public int getDoctorId() { return doctorId; }
    public void setDoctorId(int doctorId) { this.doctorId = doctorId; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getSpecialization() { return specialization; }
    public void setSpecialization(String specialization) { this.specialization = specialization; }
}
