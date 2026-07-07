package com.food.model;

public class OrderItem {

    private int orderItemId;
    private int orderId;
    private int menuId;
    private String foodName;
    private double price;
    private int quantity;
    private double totalPrice;

    // Default Constructor
    public OrderItem() {
    }

    // Parameterized Constructor
    public OrderItem(int orderId, int menuId, String foodName,
                     double price, int quantity, double totalPrice) {
        this.orderId = orderId;
        this.menuId = menuId;
        this.foodName = foodName;
        this.price = price;
        this.quantity = quantity;
        this.totalPrice = totalPrice;
    }

    public int getOrderItemId() {
        return orderItemId;
    }

    public void setOrderItemId(int orderItemId) {
        this.orderItemId = orderItemId;
    }

    public int getOrderId() {
        return orderId;
    }

    public void setOrderId(int orderId) {
        this.orderId = orderId;
    }

    public int getMenuId() {
        return menuId;
    }

    public void setMenuId(int menuId) {
        this.menuId = menuId;
    }

    public String getFoodName() {
        return foodName;
    }

    public void setFoodName(String foodName) {
        this.foodName = foodName;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public double getTotalPrice() {
        return totalPrice;
    }

    public void setTotalPrice(double totalPrice) {
        this.totalPrice = totalPrice;
    }

    @Override
    public String toString() {
        return "OrderItem [orderItemId=" + orderItemId +
               ", orderId=" + orderId +
               ", menuId=" + menuId +
               ", foodName=" + foodName +
               ", price=" + price +
               ", quantity=" + quantity +
               ", totalPrice=" + totalPrice + "]";
    }
}