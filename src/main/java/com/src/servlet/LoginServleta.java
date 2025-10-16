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

/**
 * Servlet implementation class LoginServleta
 */
@WebServlet("/LoginServleta")
public class LoginServleta extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public LoginServleta() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.sendRedirect("login.jsp");
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String name = request.getParameter("username");
        String pass = request.getParameter("password");

        try (Connection con = DBConnection.getConn()) {
            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM users WHERE name=? AND pass=?");
            ps.setString(1, name);
            ps.setString(2, pass);

            ResultSet rs = ps.executeQuery();

            System.out.println("Username: '" + name + "', Password: '" + pass + "'");

           // System.out.println(rs.next());
            if (rs.next()) {
                // User exists — equal access for everyone
            	System.out.println("Exists");
                HttpSession session = request.getSession();
                session.setAttribute("user", name);          // matches JSP
                session.setAttribute("userId", rs.getInt("user_id"));  // store unique id
                session.setAttribute("role", rs.getString("role")); // optional

                response.sendRedirect(request.getContextPath() + "/dashboard_admin.jsp");
            } else {
                // Invalid login
            	System.out.println("Nooo");
            	HttpSession session = request.getSession();
            	request.setAttribute("msg", "Invalid username or password");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Login error occurred!");
            request.getRequestDispatcher("login_admin.jsp").forward(request, response);
        }
	}

}
