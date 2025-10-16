package com.src.service;

import java.util.List;

import com.src.dao.DoctorDAO;
import com.src.model.Doctor;

public class DoctorServiceImpl implements DoctorService {

	DoctorDAO dao = new DoctorDAO();
	
	@Override
	public boolean addDoctor(String name, String specialization) {
		// TODO Auto-generated method stub
		return dao.addDoctor(name, specialization);
	}

	@Override
	public List<Doctor> getAllDoctors() {
		// TODO Auto-generated method stub
		return dao.getAllDoctors();
	}

	@Override
	public Doctor getDoctorById(int doctorId) {
		// TODO Auto-generated method stub
		return dao.getDoctorById(doctorId);
	}

	
	
}
