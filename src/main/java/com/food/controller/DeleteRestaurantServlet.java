package com.food.controller;

import java.io.IOException;

import com.food.DAO.RestaurantDAO;
import com.food.DAOImpl.RestaurantDAOImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/DeleteRestaurantServlet")
public class DeleteRestaurantServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String restaurantName = request.getParameter("restaurantName");

        RestaurantDAO dao = new RestaurantDAOImpl();
        dao.deleteRestaurant(restaurantName);

        response.sendRedirect("AdminRestaurantListServlet");
    }
}