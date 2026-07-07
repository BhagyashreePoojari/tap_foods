package com.food.controller;

import java.io.IOException;
import java.util.Iterator;
import java.util.List;

import com.food.model.Cart;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/RemoveCartServlet")
public class RemoveCartServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        int menuId = Integer.parseInt(request.getParameter("menuId"));

        HttpSession session = request.getSession();
        List<Cart> cart = (List<Cart>) session.getAttribute("cart");

        if (cart != null) {
            Iterator<Cart> iterator = cart.iterator();

            while (iterator.hasNext()) {
                Cart item = iterator.next();

                if (item.getMenuId() == menuId) {
                    iterator.remove();
                    break;
                }
            }
        }

        session.setAttribute("cart", cart);
        response.sendRedirect("cart.jsp");
    }
}