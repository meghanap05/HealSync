package com.src.service;

import java.util.List;

import com.src.model.Doctor;

public interface DoctorService {

	public boolean addDoctor(String name, String specialization);
	public List<Doctor> getAllDoctors();
	public Doctor getDoctorById(int doctorId);
	
}
