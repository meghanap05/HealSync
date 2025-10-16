package com.src.dao;

import com.src.model.*;
import java.sql.*;
import java.util.ArrayList;

public class PatientDAO {
   
    public int addPatient(Patient p) {
    	System.out.println(p.getName() + " " + p.getEmail() + " " + p.getPhone() + " " + p.getGender());
        String sql = "INSERT INTO patients(name, email, phone, gender) VALUES(?, ?, ?, ?)";
        int generatedId = -1; 
        try (Connection con = DBConnection.getConn();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, p.getName());
            ps.setString(2, p.getEmail());
            ps.setString(3, p.getPhone());
            ps.setString(4, p.getGender());

            int rows = ps.executeUpdate();
            System.out.println(rows);
            if (rows > 0) {
            	PreparedStatement ps1 = con.prepareStatement("SELECT * FROM patients WHERE name = ? AND email = ? AND phone = ? AND gender = ?");
            	ps1.setString(1, p.getName());
                ps1.setString(2, p.getEmail());
                ps1.setString(3, p.getPhone());
                ps1.setString(4, p.getGender());
                ResultSet rs = ps1.executeQuery();
                if (rs.next()) {
                    generatedId = rs.getInt(1); 
                }
            }
            System.out.println(generatedId);

        } catch (SQLException e) {
            e.printStackTrace();
        }
        System.out.println(generatedId);
        return generatedId;
    }
    
    public boolean removePatient(int id) {
        String sql = "DELETE FROM patient WHERE patient_id = ?";
        try (Connection con = DBConnection.getConn();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            int rows = ps.executeUpdate();
            return rows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public ArrayList<Patient> getAllPatients() {
        ArrayList<Patient> list = new ArrayList<>();
        String sql = "SELECT * FROM patient ORDER BY patient_id";

        try (Connection con = DBConnection.getConn();
             Statement stmt = con.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Patient p = new Patient(
                        rs.getInt("patient_id"),
                        rs.getString("name"),
                        rs.getString("email"),
                        rs.getString("phone"),
                        rs.getString("gender")
                );
                list.add(p);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
    
    public Patient getPatientById(int id) {
        String sql = "SELECT * FROM patient WHERE patient_id = ?";
        try (Connection con = DBConnection.getConn();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return new Patient(
                        rs.getInt("patient_id"),
                        rs.getString("name"),
                        rs.getString("email"),
                        rs.getString("phone"),
                        rs.getString("gender")
                );
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public boolean isPatientExists(Patient p) {
    	Connection con = DBConnection.getConn();
    	PreparedStatement ps1;
		try {
			ps1 = con.prepareStatement("SELECT * FROM patients WHERE name = ? AND email = ? AND phone = ? AND gender = ?");
			ps1.setString(1, p.getName());
	        ps1.setString(2, p.getEmail());
	        ps1.setString(3, p.getPhone());
	        ps1.setString(4, p.getGender());
	        ResultSet rs = ps1.executeQuery();
	        if (rs.next()) {
	        	return true;
	        }
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
    	
    	
		return false;
    	
    }
    
    public int getPatientid(Patient p) {
    	Connection con = DBConnection.getConn();
    	PreparedStatement ps1;
		try {
			ps1 = con.prepareStatement("SELECT * FROM patients WHERE name = ? AND email = ? AND phone = ? AND gender = ?");
			ps1.setString(1, p.getName());
	        ps1.setString(2, p.getEmail());
	        ps1.setString(3, p.getPhone());
	        ps1.setString(4, p.getGender());
	        ResultSet rs = ps1.executeQuery();
	        if (rs.next()) {
	        	return rs.getInt("patient_id");
	        }
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
    	
    	
		return -1;
    	
    }
}
