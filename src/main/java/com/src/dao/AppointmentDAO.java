package com.src.dao;

import java.sql.*;
import java.util.*;
import com.src.model.Appointment;

public class AppointmentDAO {

    // ✅ Book appointment with 30-min conflict prevention (Oracle compatible)
	   public int bookAppointment(Appointment a) {
	        int generatedId = -1;

	        String checkSlot = "SELECT * FROM doctor_slots WHERE slot_id = ? AND TRIM(is_booked) = 'N'";
	        String insertSql = "INSERT INTO appointment (patient_id, doctor_id, appointment_datetime, slot_id) VALUES (?, ?, ?, ?)";
	        String updateSlot = "UPDATE doctor_slots SET is_booked = 'Y' WHERE slot_id = ?";

	        try (Connection con = DBConnection.getConn()) {
	            try (PreparedStatement psCheck = con.prepareStatement(checkSlot)) {
	                psCheck.setInt(1, a.getSlotId());
	                ResultSet rs = psCheck.executeQuery();
	                if (!rs.next()) {
	                    System.out.println("⚠️ Slot is already booked or does not exist.");
	                    return -1;
	                }

	            try (PreparedStatement psInsert = con.prepareStatement(insertSql, new String[] {"appointment_id"})) {
	                psInsert.setInt(1, a.getPatientId());
	                psInsert.setInt(2, a.getDoctorId());
	                psInsert.setTimestamp(3, rs.getTimestamp("slot_datetime"));
	                psInsert.setInt(4, a.getSlotId());

	                int rows = psInsert.executeUpdate();
	                if (rows > 0) {
	                    try (ResultSet rs1 = psInsert.getGeneratedKeys()) {
	                        if (rs1.next()) {
	                            generatedId = rs1.getInt(1);
	                            a.setAppointmentId(generatedId);
	                        }
	                    }
	                }
	            }
	                
	            }

	            try (PreparedStatement psUpdate = con.prepareStatement(updateSlot)) {
	                psUpdate.setInt(1, a.getSlotId());
	                psUpdate.executeUpdate();
	            }

	            System.out.println("✅ Appointment booked successfully! ID: " + generatedId);

	        } catch (SQLException e) {
	            e.printStackTrace();
	        }

	        return generatedId;
	    }
    //  Cancel appointment
    public boolean cancelAppointment(int appointmentId) {
    	Appointment a = getAppointmentById(appointmentId);
        String sql = "DELETE FROM appointment WHERE appointment_id = ?";
        String sql1 = "UPDATE doctor_slots SET is_booked='N' WHERE slot_id=?";
        try (Connection con = DBConnection.getConn();
             PreparedStatement ps = con.prepareStatement(sql);
        	 PreparedStatement ps1 = con.prepareStatement(sql1)) {

        	con.setAutoCommit(false);
        	
            ps.setInt(1, appointmentId);
            int rows = ps.executeUpdate();
            System.out.println(a.getSlotId());
            ps1.setInt(1, a.getSlotId());
            int rows1 = ps1.executeUpdate();
            if(rows1>0) System.out.println("Updated!!!");
            if (rows > 0 && rows1 > 0) {
                con.commit();   
                return true;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public boolean archiveAppointment(int appointmentId) {
    	Appointment a = getAppointmentById(appointmentId);
    	if(a == null) return false;
        String getAppnt = "SELECT * FROM appointment WHERE appointment_id=?";
        String insertPrev = "INSERT INTO previous_appointments " +
                            "(appointment_id, patient_id, doctor_id, slot_id, appointment_datetime) " +
                            "VALUES (?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConn();
        	PreparedStatement getVal = con.prepareStatement(getAppnt)
             ) {
        	getVal.setInt(1, appointmentId);
        	ResultSet rs = getVal.executeQuery();
        	if(rs.next()) {
        		try(PreparedStatement psInsert = con.prepareStatement(insertPrev)){
        	    psInsert.setInt(1, rs.getInt("appointment_id"));
        		psInsert.setInt(2, a.getPatientId());
                psInsert.setInt(3, a.getDoctorId());
                psInsert.setInt(4, a.getSlotId());
                psInsert.setTimestamp(5, rs.getTimestamp("appointment_datetime"));
                
                int rows = psInsert.executeUpdate();
                return rows > 0;
        		}
        		catch (SQLException e) {
        			e.printStackTrace();
				}
        	}
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }


    //  Get appointment by ID
    public Appointment getAppointmentById(int appointmentId) {
        String sql = "SELECT * FROM appointment WHERE appointment_id = ?";
        try (Connection con = DBConnection.getConn();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, appointmentId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return new Appointment(
                        rs.getInt("appointment_id"),
                        rs.getInt("patient_id"),
                        rs.getInt("doctor_id"),
                        rs.getInt("slot_id"),
                        rs.getTimestamp("appointment_datetime").toLocalDateTime()
                );
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    //  Get all appointments by a specific patient
    public List<Appointment> getAppointmentsByPatient(int patientId) {
        List<Appointment> list = new ArrayList<>();
        String sql = "SELECT * FROM appointment WHERE patient_id = ? ORDER BY appointment_datetime";

        try (Connection con = DBConnection.getConn();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, patientId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Appointment a = new Appointment(
                        rs.getInt("appointment_id"),
                        rs.getInt("patient_id"),
                        rs.getInt("doctor_id"),
                        rs.getInt("slot_id"),
                        rs.getTimestamp("appointment_datetime").toLocalDateTime()
                );
                list.add(a);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
    
//  Get all previous appointments by a specific patient
    public List<Appointment> getPreviousAppointmentsByPatient(int patientId) {
        List<Appointment> list = new ArrayList<>();
        String sql = "SELECT * FROM Previous_appointments WHERE patient_id = ? ORDER BY appointment_datetime";

        try (Connection con = DBConnection.getConn();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, patientId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Appointment a = new Appointment(
                        rs.getInt("appointment_id"),
                        rs.getInt("patient_id"),
                        rs.getInt("doctor_id"),
                        rs.getInt("slot_id"),
                        rs.getTimestamp("appointment_datetime").toLocalDateTime()
                );
                list.add(a);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // ✅ Get all appointments in the system
    public List<Appointment> getAllAppointments() {
        List<Appointment> list = new ArrayList<>();
        String sql = "SELECT * FROM appointment ORDER BY appointment_datetime";

        try (Connection con = DBConnection.getConn();
             Statement stmt = con.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Appointment a = new Appointment(
                        rs.getInt("appointment_id"),
                        rs.getInt("patient_id"),
                        rs.getInt("doctor_id"),
                        rs.getInt("slot_id"),
                        rs.getTimestamp("appointment_datetime").toLocalDateTime()
                );
                list.add(a);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
    
 // ✅ Get all previous appointments in the system
    public List<Appointment> getAllPreviousAppointments() {
        List<Appointment> list = new ArrayList<>();
        String sql = "SELECT * FROM previous_appointments ORDER BY appointment_datetime";

        try (Connection con = DBConnection.getConn();
             Statement stmt = con.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Appointment a = new Appointment(
                        rs.getInt("appointment_id"),
                        rs.getInt("patient_id"),
                        rs.getInt("doctor_id"),
                        rs.getInt("slot_id"),
                        rs.getTimestamp("appointment_datetime").toLocalDateTime()
                );
                list.add(a);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
