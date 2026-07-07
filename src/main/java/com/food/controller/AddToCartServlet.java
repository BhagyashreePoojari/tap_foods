package com.food.controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import com.food.model.Cart;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/AddToCartServlet")
public class AddToCartServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        int menuId = Integer.parseInt(request.getParameter("menuId"));
        String foodName = request.getParameter("foodName");
        double price = Double.parseDouble(request.getParameter("price"));

        HttpSession session = request.getSession();

        List<Cart> cart = (List<Cart>) session.getAttribute("cart");

        if (cart == null) {
            cart = new ArrayList<>();
        }

        boolean alreadyExist = false;

        for (Cart item : cart) {
            if (item.getMenuId() == menuId) {
                item.increaseQuantity();   // if same item already in cart, increase quantity
                alreadyExist = true;
                break;
            }
        }

        if (!alreadyExist) {
            Cart item = new Cart(menuId, foodName, price, 1);
            cart.add(item);
        }

        session.setAttribute("cart", cart);

        response.sendRedirect("cart.jsp");
    }
}