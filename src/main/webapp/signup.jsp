<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sign-up</title>

<link rel="stylesheet" href="css/auth.css">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;600&display=swap" rel="stylesheet">

</head>

<body>

<div class="auth-box">
    <h2>Sign-up</h2>

    <form action="signup" method="post">
        <input type="text" name="name" placeholder="Enter Name" required>
        <input type="email" name="email" placeholder="Enter Email" required>
        <input type="password" name="password" placeholder="Enter Password" required>

        <button type="submit">Sign-up</button>
    </form>

    <p>Already have an account?</p>
    <a href="login.jsp">Login</a>
</div>

</body>
</html>