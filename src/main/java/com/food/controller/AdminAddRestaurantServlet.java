package com.food.controller;

import java.io.IOException;

import com.food.DAO.RestaurantDAO;
import com.food.DAOImpl.RestaurantDAOImpl;
import com.food.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AdminAddRestaurantServlet")
public class AdminAddRestaurantServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("===== AdminAddRestaurantServlet called =====");

        String name = request.getParameter("name");
        String cuisine = request.getParameter("cuisine");
        float rating = Float.parseFloat(request.getParameter("rating"));
        int deliveryTime = Integer.parseInt(request.getParameter("deliveryTime"));
        String imagePath = request.getParameter("imagePath");
        String address = request.getParameter("address");

        System.out.println("Name = " + name);
        System.out.println("Cuisine = " + cuisine);
        System.out.println("Rating = " + rating);
        System.out.println("DeliveryTime = " + deliveryTime);
        System.out.println("ImagePath = " + imagePath);
        System.out.println("Address = " + address);

        Restaurant restaurant = new Restaurant();
        restaurant.setRestaurantName(name);
        restaurant.setCuisineType(cuisine);
        restaurant.setRating(rating);
        restaurant.setDeliveryTime(deliveryTime);
        restaurant.setimagePath(imagePath);   // use this
        restaurant.setAddress(address);

        restaurant.setLocation(address);
        restaurant.setDescription("Added by Admin");
        restaurant.setStatus("Active");

        RestaurantDAO dao = new RestaurantDAOImpl();
        dao.addRestaurant(restaurant);

        System.out.println("Restaurant added successfully");

        response.sendRedirect(request.getContextPath() + "/AdminRestaurantListServlet");
    }
}