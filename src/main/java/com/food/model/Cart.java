package com.food.model;

public class Cart {

    private int menuId;
    private String foodName;
    private double price;
    private int quantity;
    private double totalPrice;

    // Default Constructor
    public Cart() {
    }

    // Parameterized Constructor
    public Cart(int menuId, String foodName, double price, int quantity) {
        this.menuId = menuId;
        this.foodName = foodName;
        this.price = price;
        this.quantity = quantity;
        this.totalPrice = price * quantity;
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
        this.totalPrice = this.price * this.quantity;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
        this.totalPrice = this.price * this.quantity;
    }

    public double getTotalPrice() {
        return totalPrice;
    }

    public void setTotalPrice(double totalPrice) {
        this.totalPrice = totalPrice;
    }

    // Increase Quantity
    public void increaseQuantity() {
        quantity++;
        totalPrice = quantity * price;
    }

    // Decrease Quantity
    public void decreaseQuantity() {
        if (quantity > 1) {
            quantity--;
            totalPrice = quantity * price;
        }
    }

    @Override
    public String toString() {
        return "Cart [menuId=" + menuId +
               ", foodName=" + foodName +
               ", price=" + price +
               ", quantity=" + quantity +
               ", totalPrice=" + totalPrice + "]";
    }
}