package com.amazonclone;
import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class RegisterServlet extends HttpServlet {
  protected void doPost(HttpServletRequest request, HttpServletResponse response)
      throws ServletException, IOException {
    String user = request.getParameter("username");
    String pass = request.getParameter("password");
    try {
      Class.forName("com.mysql.cj.jdbc.Driver");
      Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/amazonclone?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC",
        "root", "root");

      PreparedStatement ps = con.prepareStatement("INSERT INTO users(username, password) VALUES(?, ?)");
      ps.setString(1, user);
      ps.setString(2, pass); // NOTE: For demo only. Use hashing in real apps.
      ps.executeUpdate();
      con.close();
      response.sendRedirect("login.jsp");
    } catch (Exception e) {
      e.printStackTrace();
      response.getWriter().println("Error: " + e.getMessage());
    }
  }
}
