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

@WebServlet("/restaurant")
public class RestaurantServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        RestaurantDAO dao = new RestaurantDAOImpl();
        List<Restaurant> allRestaurants = dao.getAllRestaurants();

        System.out.println("===== RestaurantServlet Called =====");
        System.out.println("Restaurants fetched = " + allRestaurants.size());

        request.setAttribute("allRestaurants", allRestaurants);
        request.getRequestDispatcher("restaurant.jsp").forward(request, response);
    }
}