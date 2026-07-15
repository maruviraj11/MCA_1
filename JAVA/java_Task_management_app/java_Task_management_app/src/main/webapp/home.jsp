
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home - Task Manager</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
    <link href="assets/css/style.css" rel="stylesheet">
</head>
<body>
    <div class="container">
        <header>
            <h1>Task Manager</h1>
        </header>
        <div class="nav-links">
            <a href="add_task.jsp">Add Task</a>
            <a href="logout">Logout</a>
        </div>
        <h2>My Tasks</h2>
        <%@ page import="java.util.*, com.taskmanager.model.Task" %>
        <%
        List<Task> tasks = (List<Task>) request.getAttribute("tasks");
        if (tasks != null && !tasks.isEmpty()) {
        %>
        <table>
            <tr>
                <th>Title</th>
                <th>Description</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
            <% for(Task t : tasks){ %>
            <tr>
                <td><%=t.getTitle()%></td>
                <td><%=t.getDescription()%></td>
                <td><%=t.getStatus()%></td>
                <td>
                    <a href="update_task.jsp?id=<%=t.getId()%>">Edit</a> |
                    <a href="deleteTask?id=<%=t.getId()%>">Delete</a>
                </td>
            </tr>
            <% } %>
        </table>
        <%
        } else {
        %>
        <p style="color: #fff; text-align: center;">No tasks found. <a href="add_task.jsp">Add your first task</a>.</p>
        <%
        }
        %>
    </div>
</body>
</html>
