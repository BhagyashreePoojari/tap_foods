package com.food.DAO;

import java.util.List;
import com.food.model.Order;

public interface OrderDAO {

    int addOrder(Order order);

    List<Order> getAllOrders();

    List<Order> getOrdersByUser(int userId);
}