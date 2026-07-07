package com.food.model;

public class Menu {

    private int menuId;
    private String restaurantName;
    private String foodName;
    private String description;
    private double price;
    private double rating;
    private String deliveryTime;
    private String imageUrl;

    public Menu() {
    	
    	
    }

    public Menu(int menuId, String restaurantName, String foodName,
            String description, double price, double rating,
            String deliveryTime, String imageUrl) {

        this.menuId = menuId;
        this.restaurantName = restaurantName;
        this.foodName = foodName;
        this.description = description;
        this.price = price;
        this.rating = rating;
        this.deliveryTime = deliveryTime;
        this.imageUrl = imageUrl;
    }

    public int getMenuId() {
        return menuId;
    }

    public void setMenuId(int menuId) {
        this.menuId = menuId;
    }

    public String getRestaurantName() {
        return restaurantName;
    }

    public void setRestaurantName(String restaurantName) {
        this.restaurantName = restaurantName;
    }

    public String getFoodName() {
        return foodName;
    }

    public void setFoodName(String foodName) {
        this.foodName = foodName;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public double getRating() {
        return rating;
    }

    public void setRating(double rating) {
        this.rating = rating;
    }

    public String getDeliveryTime() {
        return deliveryTime;
    }

    public void setDeliveryTime(String deliveryTime) {
        this.deliveryTime = deliveryTime;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    
}