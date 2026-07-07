package com.food.controller;

import java.io.IOException;
import java.util.List;

import com.food.DAO.OrderDAO;
import com.food.DAO.OrderItemDAO;
import com.food.DAOImpl.OrderDAOImpl;
import com.food.DAOImpl.OrderItemDAOImpl;
import com.food.model.Cart;
import com.food.model.Order;
import com.food.model.OrderItem;
import com.food.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/PlaceOrderServlet")
public class PlaceOrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        System.out.println("========== PLACE ORDER ==========");
        System.out.println("Session ID = " + session.getId());
        System.out.println("User in session = " + session.getAttribute("user"));
        System.out.println("Cart in session = " + session.getAttribute("cart"));

        User user = (User) session.getAttribute("user");
        List<Cart> cart = (List<Cart>) session.getAttribute("cart");

        if (user == null) {
            System.out.println("User is NULL -> redirect login");
            response.sendRedirect("login.jsp");
            return;
        }

        if (cart == null || cart.isEmpty()) {
            System.out.println("Cart is empty");
            response.sendRedirect("cart.jsp");
            return;
        }

        String customerName = request.getParameter("name");
        String mobile = request.getParameter("mobile");
        String address = request.getParameter("address");
        String city = request.getParameter("city");
        String pincode = request.getParameter("pincode");
        String paymentMethod = request.getParameter("payment");

        double total = 0;
        for (Cart item : cart) {
            total += item.getTotalPrice();
        }

        total += 40; // delivery

        Order order = new Order();
        order.setUserId(user.getUserId());

        if (customerName != null && !customerName.trim().isEmpty()) {
            order.setCustomerName(customerName);
        } else {
            order.setCustomerName(user.getName());
        }

        order.setMobile(mobile);
        order.setAddress(address);
        order.setCity(city);
        order.setPincode(pincode);
        order.setPaymentMethod(paymentMethod);
        order.setTotalAmount(total);

        OrderDAO orderDAO = new OrderDAOImpl();
        int orderId = orderDAO.addOrder(order);

        System.out.println("Generated orderId = " + orderId);

        if (orderId == 0) {
            response.getWriter().println("Order not placed");
            return;
        }

        OrderItemDAO itemDAO = new OrderItemDAOImpl();

        for (Cart item : cart) {
            OrderItem orderItem = new OrderItem();
            orderItem.setOrderId(orderId);
            orderItem.setMenuId(item.getMenuId());
            orderItem.setFoodName(item.getFoodName());
            orderItem.setPrice(item.getPrice());
            orderItem.setQuantity(item.getQuantity());
            orderItem.setTotalPrice(item.getTotalPrice());

            itemDAO.addOrderItem(orderItem);
        }

        session.removeAttribute("cart");
        session.setAttribute("lastOrderId", orderId);
        session.setAttribute("lastPayment", paymentMethod);
        session.setAttribute("lastAmount", total);

        response.sendRedirect("orderSuccess.jsp");
    }
}