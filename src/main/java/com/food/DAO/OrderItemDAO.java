package com.food.DAO;

import java.util.List;
import com.food.model.OrderItem;

public interface OrderItemDAO {

    void addOrderItem(OrderItem orderItem);

    List<OrderItem> getOrderItemsByOrderId(int orderId);
}