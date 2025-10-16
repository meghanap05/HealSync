package com.src.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.sql.Date;
import java.time.LocalDate;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.src.dao.DBConnection;
import com.src.dao.PatientDAO;
import com.src.model.Patient;

@WebServlet("/PatientRegisterServlet")
public class PatientRegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public PatientRegisterServlet() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String gender = request.getParameter("gender");
        String phone = request.getParameter("phone");

        HttpSession session = request.getSession();

        try (Connection con = DBConnection.getConn()) {
            // Check if username/email already exists in users
            PreparedStatement checkUser = con.prepareStatement("SELECT * FROM users WHERE name=?");
            checkUser.setString(1, email);
            ResultSet rsUser = checkUser.executeQuery();
            if(rsUser.next()) {
                session.setAttribute("msg", "User already exists!");
                response.sendRedirect("register.jsp");
                return;
            }
            
            Patient patient = new Patient(name, email, phone, gender);
            PatientDAO pdao = new PatientDAO();
            
            int patient_id = pdao.addPatient(patient);
            System.out.println(patient_id);
             
            // Insert into users table using same ID
            PreparedStatement psUser = con.prepareStatement(
                "INSERT INTO users(user_id, name, pass, role) VALUES (?, ?, ?, ?)"
            );
            psUser.setInt(1, patient_id);
            psUser.setString(2, name); 
            psUser.setString(3, password); 
            psUser.setString(4, "patient");
            psUser.executeUpdate();

            session.setAttribute("msg", "Registration successful! Please login.");
            response.sendRedirect("login.jsp");

        } catch(Exception e) {
            e.printStackTrace();
            session.setAttribute("msg", "Error occurred: " + e.getMessage());
            response.sendRedirect("register.jsp");
        }
    }
}
