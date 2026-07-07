package com.food.controller;

import java.io.IOException;

import com.food.DAO.MenuDAO;
import com.food.DAOImpl.MenuDAOImpl;
import com.food.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AdminAddMenuServlet")
public class AdminAddMenuServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("===== AdminAddMenuServlet called =====");

        String restaurantName = request.getParameter("restaurantName");
        String foodName = request.getParameter("itemName");
        String description = request.getParameter("description");
        double price = Double.parseDouble(request.getParameter("price"));
        double rating = Double.parseDouble(request.getParameter("rating"));
        String imageUrl = request.getParameter("imagePath");

        System.out.println("Restaurant Name = " + restaurantName);
        System.out.println("Food Name = " + foodName);
        System.out.println("Description = " + description);
        System.out.println("Price = " + price);
        System.out.println("Rating = " + rating);
        System.out.println("Image URL = " + imageUrl);

        Menu menu = new Menu();
        menu.setRestaurantName(restaurantName);
        menu.setFoodName(foodName);
        menu.setDescription(description);
        menu.setPrice(price);
        menu.setRating(rating);
        menu.setDeliveryTime("30 mins");   // default value
        menu.setImageUrl(imageUrl);

        MenuDAO dao = new MenuDAOImpl();
        int result = dao.addMenu(menu);

        System.out.println("Inserted rows in menu table = " + result);

        response.sendRedirect("admin_dashboard.jsp");
    }
}