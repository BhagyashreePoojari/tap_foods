package com.food.Servlet;

import java.io.IOException;
import java.util.List;

import com.food.DAO.MenuDAO;
import com.food.DAOImpl.MenuDAOImpl;
import com.food.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/MenuServlet")
public class MenuServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    MenuDAO menuDAO = new MenuDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get restaurant name from URL
        String restaurantName = request.getParameter("restaurantName");

        // Fetch menu based on restaurant name
        List<Menu> menuList = menuDAO.getMenuByRestaurant(restaurantName);

        // Send data to JSP
        request.setAttribute("menuList", menuList);

        // Open menu.jsp
        request.getRequestDispatcher("menu.jsp").forward(request, response);
    }
}