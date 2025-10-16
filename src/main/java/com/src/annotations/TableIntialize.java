package com.src.annotations;

import java.sql.Connection;

import com.src.dao.DBConnection;
import com.src.model.Appointment;
import com.src.model.Doctor;
import com.src.model.Patient;
import com.src.model.User;

public class TableIntialize {

	public static void initialize() {
        try (Connection conn = DBConnection.getConn()) {
            TableCreate.createTable(User.class, conn);
            TableCreate.createTable(Patient.class, conn);
            TableCreate.createTable(Doctor.class, conn);
            TableCreate.createTable(Appointment.class, conn);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
	
}
