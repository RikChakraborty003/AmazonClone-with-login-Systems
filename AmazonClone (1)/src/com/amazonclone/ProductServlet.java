package com.amazonclone;
import java.io.IOException;
import java.util.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class ProductServlet extends HttpServlet {
  protected void doPost(HttpServletRequest request, HttpServletResponse response)
      throws ServletException, IOException {

    String product = request.getParameter("product");
    String price = request.getParameter("price");

    HttpSession session = request.getSession();
    List<Map<String, String>> cart = (List<Map<String, String>>) session.getAttribute("cart");
    if (cart == null) cart = new ArrayList<>();

    Map<String, String> item = new HashMap<>();
    item.put("name", product);
    item.put("price", price);
    cart.add(item);

    session.setAttribute("cart", cart);
    response.sendRedirect("cart.jsp");
  }
}
