<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Login - Amazon Clone</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body>
  <div class="container auth-card">
    <h2>Login</h2>
    <form action="LoginServlet" method="post">
      <label>Username</label>
      <input type="text" name="username" required>
      <label>Password</label>
      <input type="password" name="password" required>
      <button type="submit">Login</button>
    </form>
    <p>New here? <a href="register.jsp">Create account</a></p>
  </div>
</body>
</html>
