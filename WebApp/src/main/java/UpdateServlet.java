package com;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/update")
public class UpdateServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Check for valid session
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("login.jsp?message=Session expired. Please login again.");
            return;
        }

        String role = (String) session.getAttribute("role");
  

        String oldUsername = (String) session.getAttribute("username");
        String newUsername = request.getParameter("username");
        String newEmail = request.getParameter("email");
        String newPassword = request.getParameter("password");

        if (newUsername == null || newUsername.isEmpty() ||
            newEmail == null || newEmail.isEmpty() ||
            newPassword == null || newPassword.isEmpty()) {

            request.setAttribute("message", "All fields are required!");
            request.getRequestDispatcher("profile.jsp").forward(request, response);
            return;
        }

        try (Connection conn = DatabaseConnection.getConnection()) {
            // Generate new salt and hash the password
            String salt = PasswordUtil.getSalt();
            String hashedPassword = PasswordUtil.hashPassword(newPassword, salt);

            // Update user in database
            String sql = "UPDATE users SET username=?, email=?, password=?, salt=? WHERE username=?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, newUsername);
            stmt.setString(2, newEmail);
            stmt.setString(3, hashedPassword);
            stmt.setString(4, salt);
            stmt.setString(5, oldUsername);

            int updatedRows = stmt.executeUpdate();

            if (updatedRows > 0) {
                // Update session attributes
                session.setAttribute("username", newUsername);
                session.setAttribute("email", newEmail);
                // role stays the same
                session.setAttribute("role", role);
                request.setAttribute("message", "Profile updated successfully!");
            } else {
                request.setAttribute("message", "Profile update failed!");
            }

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("message", "Error updating profile: " + e.getMessage());
        }

        request.getRequestDispatcher("profile.jsp").forward(request, response);
    }
}
