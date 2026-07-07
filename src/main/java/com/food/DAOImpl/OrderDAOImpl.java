package com.food.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.food.DAO.OrderDAO;
import com.food.model.Order;
import com.food.util.DBConnection;

public class OrderDAOImpl implements OrderDAO {

    private static final String INSERT_ORDER =
            "INSERT INTO orders(user_id, customer_name, mobile, address, city, pincode, payment_method, total_amount) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

    @Override
    public int addOrder(Order order) {

        int orderId = 0;

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    INSERT_ORDER,
                    java.sql.Statement.RETURN_GENERATED_KEYS);

            ps.setInt(1, order.getUserId());
            ps.setString(2, order.getCustomerName());
            ps.setString(3, order.getMobile());
            ps.setString(4, order.getAddress());
            ps.setString(5, order.getCity());
            ps.setString(6, order.getPincode());
            ps.setString(7, order.getPaymentMethod());
            ps.setDouble(8, order.getTotalAmount());

            int rows = ps.executeUpdate();
            System.out.println("Rows Inserted : " + rows);

            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                orderId = rs.getInt(1);
                System.out.println("Generated Order ID = " + orderId);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return orderId;
    }

    @Override
    public List<Order> getAllOrders() {

        List<Order> orderList = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String query = "SELECT * FROM orders ORDER BY order_id DESC";
            PreparedStatement ps = con.prepareStatement(query);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Order order = new Order();

                order.setOrderId(rs.getInt("order_id"));
                order.setUserId(rs.getInt("user_id"));
                order.setCustomerName(rs.getString("customer_name"));
                order.setMobile(rs.getString("mobile"));
                order.setAddress(rs.getString("address"));
                order.setCity(rs.getString("city"));
                order.setPincode(rs.getString("pincode"));
                order.setPaymentMethod(rs.getString("payment_method"));
                order.setTotalAmount(rs.getDouble("total_amount"));

                orderList.add(order);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return orderList;
    }

    @Override
    public List<Order> getOrdersByUser(int userId) {
        return null;
    }
}