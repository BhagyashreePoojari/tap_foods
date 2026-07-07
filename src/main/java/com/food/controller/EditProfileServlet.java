package com.food.controller;

import java.io.IOException;

import com.food.DAO.UserDAO;
import com.food.DAOImpl.UserDAOImpl;
import com.food.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/EditProfileServlet")
public class EditProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        request.setAttribute("user", user);
        request.getRequestDispatcher("editProfile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User sessionUser = (User) session.getAttribute("user");

        if (sessionUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String name = request.getParameter("name");
        String mobile = request.getParameter("mobile");
        String address = request.getParameter("address");
        String city = request.getParameter("city");
        String pincode = request.getParameter("pincode");

        User user = new User();
        user.setUserId(sessionUser.getUserId());
        user.setName(name);
        user.setEmail(sessionUser.getEmail());
        user.setPassword(sessionUser.getPassword());
        user.setMobile(mobile);
        user.setAddress(address);
        user.setCity(city);
        user.setPincode(pincode);

        UserDAO dao = new UserDAOImpl();
        boolean status = dao.updateUser(user);

        if (status) {
            session.setAttribute("user", user); // update session also
            response.sendRedirect(request.getContextPath() + "/ProfileServlet");
        } else {
            response.getWriter().println("Profile update failed");
        }
    }
}