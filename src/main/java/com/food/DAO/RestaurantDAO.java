package com.food.DAO;

import java.util.List;
import com.food.model.Restaurant;

public interface RestaurantDAO {

    List<Restaurant> getAllRestaurants();

    void addRestaurant(Restaurant restaurant);

    void updateRestaurant(Restaurant restaurant);

    void deleteRestaurant(String restaurantName);

	Restaurant getRestaurant(String restaurantName);
}