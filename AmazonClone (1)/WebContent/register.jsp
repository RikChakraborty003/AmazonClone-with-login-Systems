<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Register - Amazon Clone</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body>
  <div class="container auth-card">
    <h2>Create Account</h2>
    <form action="RegisterServlet" method="post">
      <label>Username</label>
      <input type="text" name="username" required>
      <label>Password</label>
      <input type="password" name="password" required>
      <button type="submit">Register</button>
    </form>
    <p>Already have an account? <a href="login.jsp">Login</a></p>
  </div>
</body>
</html>
