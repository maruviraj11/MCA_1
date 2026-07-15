<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Register - Task Manager</title>
<link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
<style>
    /* Reset */
    * {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
    }

    body {
        font-family: 'Roboto', sans-serif;
        background: linear-gradient(135deg, #6C63FF, #3F3D56);
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .register-container {
        background: rgba(255, 255, 255, 0.1);
        padding: 40px 30px;
        border-radius: 15px;
        box-shadow: 0 8px 30px rgba(0,0,0,0.3);
        width: 100%;
        max-width: 400px;
        color: #fff;
        text-align: center;
    }

    h2 {
        margin-bottom: 25px;
        font-size: 2rem;
        font-weight: 700;
    }

    form input {
        width: 100%;
        padding: 12px 15px;
        margin-bottom: 20px;
        border-radius: 30px;
        border: none;
        outline: none;
        font-size: 1rem;
        transition: all 0.3s ease;
    }

    form input:focus {
        box-shadow: 0 0 5px 2px #6C63FF;
    }

    form button {
        width: 100%;
        padding: 12px 15px;
        border: none;
        border-radius: 30px;
        background: #fff;
        color: #6C63FF;
        font-weight: 700;
        font-size: 1rem;
        cursor: pointer;
        transition: all 0.3s ease;
        box-shadow: 0 5px 15px rgba(0,0,0,0.2);
    }

    form button:hover {
        background: #6C63FF;
        color: #fff;
        transform: translateY(-3px);
        box-shadow: 0 8px 20px rgba(0,0,0,0.3);
    }

    .login-link {
        margin-top: 15px;
        display: block;
        color: #fff;
        text-decoration: none;
        font-size: 0.9rem;
        transition: all 0.3s ease;
    }

    .login-link:hover {
        text-decoration: underline;
        color: #FFD700;
    }

    @media (max-width: 480px) {
        h2 {
            font-size: 1.5rem;
        }

        form input, form button {
            padding: 10px 12px;
            font-size: 0.9rem;
        }
    }
</style>
</head>
<body>
    <div class="register-container">
        <h2>Register</h2>
        <%
            String error = request.getParameter("error");
            if ("1".equals(error)) {
        %>
        <p style="color: #ff6b6b; text-align: center; margin-bottom: 20px;">Registration failed. Email might already be in use.</p>
        <%
            }
        %>
        <form action="register" method="post">
            <input type="text" name="name" placeholder="Full Name" required>
            <input type="email" name="email" placeholder="Email" required>
            <input type="password" name="password" placeholder="Password" required>
            <button type="submit">Register</button>
        </form>
        <a class="login-link" href="login.jsp">Already have an account? Login</a>
    </div>
</body>
</html>
