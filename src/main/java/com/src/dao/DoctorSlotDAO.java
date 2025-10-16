package com.src.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

import com.src.model.DoctorSlot;

public class DoctorSlotDAO {

    // Get all available slots for a doctor (not yet booked)
    public List<DoctorSlot> getAvailableSlots(int doctorId) throws SQLException {
        List<DoctorSlot> slots = new ArrayList<>();
        String sql = "SELECT * FROM doctor_slots WHERE doctor_id = ? AND TRIM(is_booked) = 'N' ORDER BY slot_datetime";

        try (Connection con = DBConnection.getConn();
        	
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, doctorId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                DoctorSlot slot = new DoctorSlot(
                        rs.getInt("slot_id"),
                        rs.getInt("doctor_id"),
                        rs.getTimestamp("slot_datetime").toLocalDateTime(),
                        rs.getString("is_booked").trim().charAt(0)
                );
                slots.add(slot);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return slots;
    }
    
    public List<DoctorSlot> getAvailableSlotsByDate(int doctorId, LocalDate date) {
        List<DoctorSlot> slots = new ArrayList<>();

        String sql = "SELECT * FROM doctor_slots " +
                     "WHERE doctor_id = ? " +
                     "AND TRIM(is_booked) = 'N' " +
                     "AND slot_datetime >= ? " +
                     "AND slot_datetime < ? " +
                     "ORDER BY slot_datetime";

        try (Connection con = DBConnection.getConn();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, doctorId);

            LocalDateTime startOfDay = date.atStartOfDay();
            LocalDateTime endOfDay = startOfDay.plusDays(1);

            ps.setTimestamp(2, Timestamp.valueOf(startOfDay));
            ps.setTimestamp(3, Timestamp.valueOf(endOfDay));

            System.out.println("Querying slots for doctorId=" + doctorId + " between " + startOfDay + " and " + endOfDay);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Timestamp ts = rs.getTimestamp("slot_datetime");
                    LocalDateTime slotTime = ts.toLocalDateTime();

                    System.out.println("Found slot: " + slotTime);

                    slots.add(new DoctorSlot(
                            rs.getInt("slot_id"),
                            rs.getInt("doctor_id"),
                            slotTime,
                            rs.getString("is_booked").charAt(0)
                    ));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return slots;
    }

    
    //Get a slot by slot id

    public DoctorSlot getSlotById(int slotId) {
        DoctorSlot slot = null;
        String sql = "SELECT * FROM doctor_slots WHERE slot_id = ?";

        try (Connection con = DBConnection.getConn();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, slotId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                slot = new DoctorSlot(
                        rs.getInt("slot_id"),
                        rs.getInt("doctor_id"),
                        rs.getTimestamp("slot_datetime").toLocalDateTime(),
                        rs.getString("is_booked").charAt(0)
                );
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return slot;
    }
    
    // Mark a slot as booked
    public boolean markSlotAsBooked(int slotId) {
    	 String sql = "UPDATE doctor_slots " +
                 "SET is_booked = 'Y' " +
                 "WHERE slot_id = ? " +
                 "AND UPPER(TRIM(is_booked)) = 'N'";

    try (Connection con = DBConnection.getConn();
         PreparedStatement ps = con.prepareStatement(sql)) {
        ps.setInt(1, slotId);
        int updated = ps.executeUpdate();
        if (updated > 0) {
            System.out.println("✅ Slot marked as booked for slot_id=" + slotId);
            return true;
        } else {
            System.out.println("⚠️ No rows updated — slot_id=" + slotId + " may already be booked or not found.");
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return false;
    }

    // Add new slots for a doctor
    public void addSlot(int doctorId, LocalDateTime slotTime) {
        String sql = "INSERT INTO doctor_slots(doctor_id, slot_datetime, is_booked) VALUES (?, ?, 'N')";
        try (Connection con = DBConnection.getConn();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, doctorId);
            ps.setTimestamp(2, Timestamp.valueOf(slotTime));
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
