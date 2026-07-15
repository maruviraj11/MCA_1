package com.taskmanager.servlet;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import com.taskmanager.dao.UserDAO;
import com.taskmanager.model.User;

public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = new User();
        user.setName(request.getParameter("name"));
        user.setEmail(request.getParameter("email"));
        user.setPassword(request.getParameter("password"));

        UserDAO dao = new UserDAO();
        boolean status = dao.register(user);

        if (status)
            response.sendRedirect("login.jsp");
        else
            response.sendRedirect("register.jsp?error=1");
    }
}
