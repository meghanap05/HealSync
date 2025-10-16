package com.src.model;

import com.src.annotations.NewColumn;
import com.src.annotations.NewEntity;

@NewEntity(tableName = "patients")
public class Patient {
	
	@NewColumn(name = "patient_id", primaryKey = true, nullable = false)
    private int patientId;
	
	@NewColumn(name = "name", primaryKey = false, nullable = false)
    private String name;
	
	@NewColumn(name = "email", primaryKey = false, nullable = false)
    private String email;
	
	@NewColumn(name = "phone", primaryKey = false, nullable = false)
    private String phone;
	
	@NewColumn(name = "gender", primaryKey = false, nullable = false)
    private String gender;

    public Patient() {}
    
    public Patient(String name, String email, String phone, String gender) {
        this.name = name;
        this.email = email;
        this.phone = phone;
        this.gender = gender;
    }

   

	public Patient(int patientId, String name, String email, String phone, String gender) {
        this.patientId = patientId;
        this.name = name;
        this.email = email;
        this.phone = phone;
        this.gender = gender;
    }

    public int getPatientId() { 
    	return patientId; 
    }
    public void setPatientId(int patientId) { 
    	this.patientId = patientId;
    }
    public String getName() { 
    	return name; 
    }
    public void setName(String name) { 
    	this.name = name; 
    }
    public String getEmail() { 
    	return email; 
    }
    public void setEmail(String email) { 
    	this.email = email; 
    }
    public String getPhone() { 
    	return phone; 
    }
    public void setPhone(String phone) { 
    	this.phone = phone; 
    }
    public String getGender() {
		return gender;
	}

	public void setGender(String gender) {
		this.gender = gender;
	}
}
