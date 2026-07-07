package com.food.controller;

import java.io.IOException;
import java.util.List;

import com.food.DAO.UserDAO;
import com.food.DAOImpl.UserDAOImpl;
import com.food.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AdminUsersServlet")
public class AdminUsersServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        UserDAO dao = new UserDAOImpl();
        List<User> userList = dao.getAllUsers();

        request.setAttribute("userList", userList);
        request.getRequestDispatcher("admin_users.jsp").forward(request, response);
    }
}