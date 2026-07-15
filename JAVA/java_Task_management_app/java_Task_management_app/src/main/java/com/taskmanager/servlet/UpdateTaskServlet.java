package com.taskmanager.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.taskmanager.dao.TaskDAO;
import com.taskmanager.model.Task;
import com.taskmanager.model.User;

public class UpdateTaskServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int taskId = Integer.parseInt(request.getParameter("id"));
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String status = request.getParameter("status");

        TaskDAO dao = new TaskDAO();
        Task existingTask = dao.getTaskById(taskId);

        if (existingTask == null || existingTask.getUserId() != user.getId()) {
            response.sendRedirect("taskList");
            return;
        }

        Task task = new Task();
        task.setId(taskId);
        task.setTitle(title);
        task.setDescription(description);
        task.setStatus(status);

        boolean success = dao.updateTask(task);

        if (success) {
            response.sendRedirect("taskList");
        } else {
            request.setAttribute("error", "Failed to update task");
            request.getRequestDispatcher("update_task.jsp?id=" + taskId).forward(request, response);
        }
    }
}
