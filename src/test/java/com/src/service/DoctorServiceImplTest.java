package com.src.service;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.junit.jupiter.api.Assertions.fail;

import java.util.List;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import com.src.model.Doctor;

class DoctorServiceImplTest {

	DoctorService dser;
	
	@BeforeEach
    public void setUp() {
        dser = new DoctorServiceImpl(); 
    }
	
	@Test
	void testAddDoctor() {
		String name = "Meghana";
        String specialization = "Testing";

        boolean result = dser.addDoctor(name, specialization);

        assertTrue(result, "Doctor should be added successfully");
	}

	@Test
	void testGetAllDoctors() {
		List<Doctor> doctors = dser.getAllDoctors();
		 assertNotNull(doctors);
	     assertTrue(doctors.size() > 0, "Database should have doctors");
	}

	@Test
	void testGetDoctorById() {
		Doctor d = dser.getDoctorById(1001);
		assertEquals(d.getName(),"Dr. Ramesh Varma" , "Doctor name should match");
	}

}
