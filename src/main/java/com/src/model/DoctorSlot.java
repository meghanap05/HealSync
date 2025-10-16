package com.src.model;

import java.time.LocalDateTime;

public class DoctorSlot {
    private int slotId;
    private int doctorId;
    private LocalDateTime slotDateTime;
    private char isBooked;

    public DoctorSlot() {
    	
    }
    
    public DoctorSlot(int slotId, int doctorId, LocalDateTime slotDateTime, char isBooked) {
        this.slotId = slotId;
        this.doctorId = doctorId;
        this.slotDateTime = slotDateTime;
        this.isBooked = isBooked;
    }

    public int getSlotId() { return slotId; }
    public int getDoctorId() { return doctorId; }
    public LocalDateTime getSlotDateTime() { return slotDateTime; }
    public char getIsBooked() { return isBooked; }

    public void setSlotId(int slotId) {
		this.slotId = slotId;
	}

	public void setDoctorId(int doctorId) {
		this.doctorId = doctorId;
	}

	public void setSlotDateTime(LocalDateTime slotDateTime) {
		this.slotDateTime = slotDateTime;
	}

	public void setIsBooked(char isBooked) { this.isBooked = isBooked; }
}
