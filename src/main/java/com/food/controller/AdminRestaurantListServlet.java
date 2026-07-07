package com.food.controller;

import java.io.IOException;
import java.util.List;

import com.food.DAO.RestaurantDAO;
import com.food.DAOImpl.RestaurantDAOImpl;
import com.food.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AdminRestaurantListServlet")
public class AdminRestaurantListServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        RestaurantDAO dao = new RestaurantDAOImpl();
        List<Restaurant> restaurantList = dao.getAllRestaurants();

        request.setAttribute("restaurantList", restaurantList);
        request.getRequestDispatcher("admin_view_restaurants.jsp")
               .forward(request, response);
    }
}