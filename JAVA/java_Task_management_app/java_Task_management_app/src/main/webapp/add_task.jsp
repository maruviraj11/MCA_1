<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Task - Task Manager</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
    <link href="assets/css/style.css" rel="stylesheet">
</head>
<body>
    <div class="container">
        <header>
            <h1>Task Manager</h1>
        </header>
        <div class="nav-links">
            <a href="home.jsp">Back to Home</a>
            <a href="logout">Logout</a>
        </div>
        <form action="addTask" method="post">
            <h2>Add New Task</h2>
            <input type="text" name="title" placeholder="Task Title" required>
            <textarea name="description" placeholder="Description"></textarea>
            <button type="submit">Add Task</button>
        </form>
        <%
            String error = (String) request.getAttribute("error");
            if (error != null) {
        %>
        <p style="color: #ff6b6b; text-align: center; margin-top: 20px;"><%= error %></p>
        <%
            }
        %>
    </div>
</body>
</html>
