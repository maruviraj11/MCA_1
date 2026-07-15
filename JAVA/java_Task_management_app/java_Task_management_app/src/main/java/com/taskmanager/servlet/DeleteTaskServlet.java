package com.taskmanager.servlet;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import com.taskmanager.dao.TaskDAO;
import com.taskmanager.model.Task;
import com.taskmanager.model.User;

public class DeleteTaskServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int id = Integer.parseInt(request.getParameter("id"));
        TaskDAO dao = new TaskDAO();
        Task task = dao.getTaskById(id);

        if (task != null && task.getUserId() == user.getId()) {
            boolean success = dao.deleteTask(id);
            if (!success) {
                // Handle deletion failure, perhaps log or redirect with error
            }
        }
        response.sendRedirect("taskList");
    }
}
