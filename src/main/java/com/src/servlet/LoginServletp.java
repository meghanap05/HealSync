package com.src.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.src.dao.DBConnection;

@WebServlet("/LoginServletp")
public class LoginServletp extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("username");
        String pass = request.getParameter("password");

        try (Connection con = DBConnection.getConn()) {
            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM users WHERE name=? AND pass=?");
            ps.setString(1, name);
            ps.setString(2, pass);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                HttpSession session = request.getSession();
                session.setAttribute("user", name);               // username
                session.setAttribute("userId", rs.getInt("user_id"));  // store unique id
                session.setAttribute("role", rs.getString("role"));

                response.sendRedirect(request.getContextPath() + "/dashboard_patient.jsp");
            } else {
                request.setAttribute("msg", "Invalid username or password");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("msg", "Login error occurred!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
