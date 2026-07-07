package com.food.model;

public class Restaurant {

    private String restaurantName;
    private String imagePath;
    private String cuisineType;
    private float rating;
    private String location;
    private String description;
    private int deliveryTime;
    private String status;
    private String address;

    public Restaurant() {
    }

   
    public Restaurant(String restaurantName, String imagePath, String cuisineType, float rating, String location,
			String description, int deliveryTime, String status, String address) {
		super();
		this.restaurantName = restaurantName;
		this.imagePath = imagePath;
		this.cuisineType = cuisineType;
		this.rating = rating;
		this.location = location;
		this.description = description;
		this.deliveryTime = deliveryTime;
		this.status = status;
		this.address = address;
	}


	public String getRestaurantName() {
        return restaurantName;
    }

    public void setRestaurantName(String restaurantName) {
        this.restaurantName = restaurantName;
    }
public void setimagePath(String imagePath) {
	this.imagePath=imagePath;
	
}
public String getImagePath() {
    return imagePath;
}
    public String getCuisineType() {
        return cuisineType;
    }

    public void setCuisineType(String cuisineType) {
        this.cuisineType = cuisineType;
    }

    public float getRating() {
        return rating;
    }

    public void setRating(float rating) {
        this.rating = rating;
    }

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public int getDeliveryTime() {
        return deliveryTime;
    }

    public void setDeliveryTime(int deliveryTime) {
        this.deliveryTime = deliveryTime;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

	@Override
	public String toString() {
		return "Restaurant [restaurantName=" + restaurantName + ", imagePath=" + imagePath + ", cuisineType="
				+ cuisineType + ", rating=" + rating + ", location=" + location + ", description=" + description
				+ ", deliveryTime=" + deliveryTime + ", status=" + status + ", address=" + address + "]";
	}

	
}