<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Task - Task Manager</title>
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
        <%@ page import="com.taskmanager.dao.TaskDAO, com.taskmanager.model.Task, com.taskmanager.model.User" %>
        <%
            User user = (User) session.getAttribute("user");
            if (user == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            int taskId = Integer.parseInt(request.getParameter("id"));
            TaskDAO dao = new TaskDAO();
            Task task = dao.getTaskById(taskId);
            if (task != null && task.getUserId() == user.getId()) {
        %>
        <form action="updateTask" method="post">
            <h2>Update Task</h2>
            <input type="hidden" name="id" value="<%= task.getId() %>">
            <input type="text" name="title" placeholder="Task Title" value="<%= task.getTitle() %>" required>
            <textarea name="description" placeholder="Description"><%= task.getDescription() %></textarea>
            <select name="status">
                <option value="Pending" <%= "Pending".equals(task.getStatus()) ? "selected" : "" %>>Pending</option>
                <option value="In Progress" <%= "In Progress".equals(task.getStatus()) ? "selected" : "" %>>In Progress</option>
                <option value="Completed" <%= "Completed".equals(task.getStatus()) ? "selected" : "" %>>Completed</option>
            </select>
            <button type="submit">Update Task</button>
        </form>
        <%
            } else {
        %>
        <p style="color: #fff; text-align: center;">Task not found or access denied.</p>
        <%
            }
        %>
        <%
            String error = (String) request.getAttribute("error");
            if (error != null) {
        %>
        <p style="color: #ff6b6b; text-align: center;"><%= error %></p>
        <%
            }
        %>
    </div>
</body>
</html>
