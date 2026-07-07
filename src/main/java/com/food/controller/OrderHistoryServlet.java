package com.food.controller;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.food.DAO.OrderDAO;
import com.food.DAO.OrderItemDAO;
import com.food.DAOImpl.OrderDAOImpl;
import com.food.DAOImpl.OrderItemDAOImpl;
import com.food.model.Order;
import com.food.model.OrderItem;
import com.food.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/OrderHistoryServlet")
public class OrderHistoryServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        System.out.println("===== ORDER HISTORY =====");
        System.out.println("Session = " + session);

        if (session == null) {
            System.out.println("Session is null");
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        System.out.println("User in session = " + user);

        if (user == null) {
            System.out.println("User is null");
            response.sendRedirect("login.jsp");
            return;
        }

        OrderDAO orderDAO = new OrderDAOImpl();
        OrderItemDAO orderItemDAO = new OrderItemDAOImpl();

        List<Order> orders = orderDAO.getOrdersByUser(user.getUserId());

        Map<Integer, List<OrderItem>> orderItemsMap = new HashMap<>();

        for (Order order : orders) {
            List<OrderItem> items =
                    orderItemDAO.getOrderItemsByOrderId(order.getOrderId());
            orderItemsMap.put(order.getOrderId(), items);
        }

        request.setAttribute("orders", orders);
        request.setAttribute("orderItemsMap", orderItemsMap);

        request.getRequestDispatcher("orderHistory.jsp").forward(request, response);
    }
}