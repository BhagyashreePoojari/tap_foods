package com.food.controller;

import java.io.IOException;
import java.util.List;

import com.food.model.Cart;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/UpdateCartServlet")
public class UpdateCartServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        int menuId = Integer.parseInt(request.getParameter("menuId"));
        String action = request.getParameter("action");

        HttpSession session = request.getSession();
        List<Cart> cart = (List<Cart>) session.getAttribute("cart");

        if (cart != null) {
            for (Cart item : cart) {
                if (item.getMenuId() == menuId) {

                    if ("increase".equals(action)) {
                        item.increaseQuantity();
                    } 
                    else if ("decrease".equals(action)) {
                        item.decreaseQuantity();
                    }

                    break;
                }
            }
        }

        session.setAttribute("cart", cart);
        response.sendRedirect("cart.jsp");
    }
}