package com.amazonclone;
import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class LoginServlet extends HttpServlet {
  protected void doPost(HttpServletRequest request, HttpServletResponse response)
      throws ServletException, IOException {
    String user = request.getParameter("username");
    String pass = request.getParameter("password");
    try {
      Class.forName("com.mysql.cj.jdbc.Driver");
      Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/amazonclone?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC",
        "root", "root");

      PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE username=? AND password=?");
      ps.setString(1, user);
      ps.setString(2, pass);
      ResultSet rs = ps.executeQuery();

      if (rs.next()) {
        HttpSession session = request.getSession();
        session.setAttribute("username", user);
        response.sendRedirect("index.jsp");
      } else {
        response.sendRedirect("login.jsp?error=1");
      }
      con.close();
    } catch (Exception e) {
      e.printStackTrace();
      response.getWriter().println("Error: " + e.getMessage());
    }
  }
}
