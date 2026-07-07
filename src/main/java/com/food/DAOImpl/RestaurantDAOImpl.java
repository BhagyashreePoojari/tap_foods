package com.food.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.food.DAO.RestaurantDAO;
import com.food.model.Restaurant;
import com.food.util.DBConnection;

public class RestaurantDAOImpl implements RestaurantDAO {

    private static final String INSERT_RESTAURANT =
            "INSERT INTO restaurant(restaurantName, imagePath, cuisineType, rating, location, description, deliveryTime, status, address) VALUES(?,?,?,?,?,?,?,?,?)";

    private static final String GET_ALL_RESTAURANTS =
            "SELECT * FROM restaurant";

    private static final String GET_RESTAURANT_BY_NAME =
            "SELECT * FROM restaurant WHERE restaurantName = ?";

    private static final String DELETE_RESTAURANT =
            "DELETE FROM restaurant WHERE restaurantName = ?";
    @Override
    public void addRestaurant(Restaurant restaurant) {
        try {
            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO restaurant(restaurantName, imagePath, cuisineType, rating, location, description, deliveryTime, status, address) VALUES(?,?,?,?,?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, restaurant.getRestaurantName());
            ps.setString(2, restaurant.getImagePath());
            ps.setString(3, restaurant.getCuisineType());
            ps.setFloat(4, restaurant.getRating());
            ps.setString(5, restaurant.getLocation());
            ps.setString(6, restaurant.getDescription());
            ps.setInt(7, restaurant.getDeliveryTime());
            ps.setString(8, restaurant.getStatus());
            ps.setString(9, restaurant.getAddress());

            int rows = ps.executeUpdate();
            System.out.println("Inserted rows into restaurant table = " + rows);

            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public Restaurant getRestaurant(String restaurantName) {
        Restaurant restaurant = null;

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(GET_RESTAURANT_BY_NAME);
            ps.setString(1, restaurantName);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                restaurant = new Restaurant();
                restaurant.setRestaurantName(rs.getString("restaurantName"));
                restaurant.setimagePath(rs.getString("imagePath"));
                restaurant.setCuisineType(rs.getString("cuisineType"));
                restaurant.setRating(rs.getFloat("rating"));
                restaurant.setLocation(rs.getString("location"));
                restaurant.setDescription(rs.getString("description"));
                restaurant.setDeliveryTime(rs.getInt("deliveryTime"));
                restaurant.setStatus(rs.getString("status"));
                restaurant.setAddress(rs.getString("address"));
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return restaurant;
    }

    @Override
    public List<Restaurant> getAllRestaurants() {
        List<Restaurant> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(GET_ALL_RESTAURANTS);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Restaurant r = new Restaurant();
                r.setRestaurantName(rs.getString("restaurantName"));
                r.setimagePath(rs.getString("imagePath"));
                r.setCuisineType(rs.getString("cuisineType"));
                r.setRating(rs.getFloat("rating"));
                r.setLocation(rs.getString("location"));
                r.setDescription(rs.getString("description"));
                r.setDeliveryTime(rs.getInt("deliveryTime"));
                r.setStatus(rs.getString("status"));
                r.setAddress(rs.getString("address"));

                list.add(r);
            }

            System.out.println("Fetched restaurants from DB = " + list.size());

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    @Override
    public void updateRestaurant(Restaurant restaurant) {
        String sql = "UPDATE restaurant SET imagePath=?, cuisineType=?, rating=?, location=?, description=?, deliveryTime=?, status=?, address=? WHERE restaurantName=?";

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, restaurant.getImagePath());
            ps.setString(2, restaurant.getCuisineType());
            ps.setFloat(3, restaurant.getRating());
            ps.setString(4, restaurant.getLocation());
            ps.setString(5, restaurant.getDescription());
            ps.setInt(6, restaurant.getDeliveryTime());
            ps.setString(7, restaurant.getStatus());
            ps.setString(8, restaurant.getAddress());
            ps.setString(9, restaurant.getRestaurantName());

            ps.executeUpdate();

            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteRestaurant(String restaurantName) {
        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(DELETE_RESTAURANT);
            ps.setString(1, restaurantName);

            ps.executeUpdate();

            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}