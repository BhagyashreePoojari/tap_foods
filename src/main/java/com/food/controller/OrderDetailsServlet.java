package com.food.controller;

import java.io.IOException;
import java.util.List;

import com.food.DAO.OrderItemDAO;
import com.food.DAOImpl.OrderItemDAOImpl;
import com.food.model.OrderItem;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/OrderDetailsServlet")
public class OrderDetailsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        int orderId = Integer.parseInt(request.getParameter("orderId"));

        OrderItemDAO dao = new OrderItemDAOImpl();
        List<OrderItem> orderItems = dao.getOrderItemsByOrderId(orderId);

        request.setAttribute("orderId", orderId);
        request.setAttribute("orderItems", orderItems);

        request.getRequestDispatcher("orderDetails.jsp").forward(request, response);
    }
}