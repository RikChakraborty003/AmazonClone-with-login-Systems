<%@ page import="java.util.*" %>
<% 
   String username = (String) session.getAttribute("username");
   Map<String, Integer> priceMap = new HashMap<>();
   priceMap.put("iPhone 15", 79999);
   priceMap.put("Samsung Galaxy S24", 74999);
   priceMap.put("OnePlus 12", 64999);
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Amazon Clone</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body>
  <header class="header">
    <div class="brand">Amazon Clone</div>
    <nav class="nav">
      <% if (username == null) { %>
        <a href="login.jsp">Login</a>
        <a href="register.jsp">Register</a>
      <% } else { %>
        <span>Welcome, <%= username %></span>
        <a href="LogoutServlet">Logout</a>
      <% } %>
      <a href="cart.jsp">Cart</a>
    </nav>
  </header>

  <main class="container products">
    <div class="product">
      <h3>iPhone 15</h3>
      <p>₹ <%= priceMap.get("iPhone 15") %></p>
      <form action="ProductServlet" method="post">
        <input type="hidden" name="product" value="iPhone 15">
        <input type="hidden" name="price" value="<%= priceMap.get("iPhone 15") %>">
        <button type="submit">Add to Cart</button>
      </form>
    </div>
    <div class="product">
      <h3>Samsung Galaxy S24</h3>
      <p>₹ <%= priceMap.get("Samsung Galaxy S24") %></p>
      <form action="ProductServlet" method="post">
        <input type="hidden" name="product" value="Samsung Galaxy S24">
        <input type="hidden" name="price" value="<%= priceMap.get("Samsung Galaxy S24") %>">
        <button type="submit">Add to Cart</button>
      </form>
    </div>
    <div class="product">
      <h3>OnePlus 12</h3>
      <p>₹ <%= priceMap.get("OnePlus 12") %></p>
      <form action="ProductServlet" method="post">
        <input type="hidden" name="product" value="OnePlus 12">
        <input type="hidden" name="price" value="<%= priceMap.get("OnePlus 12") %>">
        <button type="submit">Add to Cart</button>
      </form>
    </div>
  </main>
</body>
</html>
