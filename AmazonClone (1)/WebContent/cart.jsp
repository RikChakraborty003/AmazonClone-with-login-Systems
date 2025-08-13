<%@ page import="java.util.*" %>
<%
  List<Map<String, String>> cart = (List<Map<String, String>>) session.getAttribute("cart");
  int total = 0;
  if (cart != null) {
    for (Map<String, String> item : cart) {
      total += Integer.parseInt(item.get("price"));
    }
  }
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Your Cart</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body>
  <div class="container">
    <h2>Your Cart</h2>
    <ul class="cart-list">
    <% if (cart != null && !cart.isEmpty()) { %>
      <% for (Map<String, String> item : cart) { %>
        <li><%= item.get("name") %> — ₹ <%= item.get("price") %></li>
      <% } %>
    <% } else { %>
      <li>Cart is empty</li>
    <% } %>
    </ul>
    <h3>Total: ₹ <%= total %></h3>
    <a href="index.jsp">Continue Shopping</a>
  </div>
</body>
</html>
