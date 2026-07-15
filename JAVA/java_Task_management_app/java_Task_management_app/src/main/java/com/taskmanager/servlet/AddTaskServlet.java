package com.taskmanager.servlet;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import com.taskmanager.dao.TaskDAO;
import com.taskmanager.model.Task;
import com.taskmanager.model.User;

public class AddTaskServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        Task task = new Task();
        task.setUserId(user.getId());
        task.setTitle(request.getParameter("title"));
        task.setDescription(request.getParameter("description"));
        task.setStatus("Pending");

        TaskDAO dao = new TaskDAO();
        boolean success = dao.addTask(task);
        if (success) {
            response.sendRedirect("taskList");
        } else {
            request.setAttribute("error", "Failed to add task");
            request.getRequestDispatcher("add_task.jsp").forward(request, response);
        }
    }
}
