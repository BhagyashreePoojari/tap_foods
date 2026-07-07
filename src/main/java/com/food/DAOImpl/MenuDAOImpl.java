package com.food.DAOImpl;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.food.DAO.MenuDAO;
import com.food.model.Menu;
import com.food.util.DBConnection;

public class MenuDAOImpl implements MenuDAO {

    private Connection con;

    public MenuDAOImpl() {
        try {
            con = DBConnection.getConnection();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<Menu> getAllMenus() {

        List<Menu> menuList = new ArrayList<>();

        try {
            String query = "SELECT * FROM menu";
            PreparedStatement ps = con.prepareStatement(query);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Menu menu = new Menu();

                menu.setMenuId(rs.getInt("menu_id"));
                menu.setRestaurantName(rs.getString("restaurant_name"));
                menu.setFoodName(rs.getString("food_name"));
                menu.setDescription(rs.getString("description"));
                menu.setPrice(rs.getDouble("price"));
                menu.setRating(rs.getDouble("rating"));
                menu.setDeliveryTime(rs.getString("delivery_time"));
                menu.setImageUrl(rs.getString("image_url"));

                menuList.add(menu);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return menuList;
    }

    @Override
    public List<Menu> getMenuByRestaurant(String restaurantName) {

        List<Menu> menuList = new ArrayList<>();

        try {
            String query = "SELECT * FROM menu WHERE restaurant_name=?";

            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, restaurantName);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Menu menu = new Menu();

                menu.setMenuId(rs.getInt("menu_id"));
                menu.setRestaurantName(rs.getString("restaurant_name"));
                menu.setFoodName(rs.getString("food_name"));
                menu.setDescription(rs.getString("description"));
                menu.setPrice(rs.getDouble("price"));
                menu.setRating(rs.getDouble("rating"));
                menu.setDeliveryTime(rs.getString("delivery_time"));
                menu.setImageUrl(rs.getString("image_url"));

                menuList.add(menu);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return menuList;
    }

    @Override
    public Menu getMenuById(int menuId) {

        Menu menu = null;

        try {

            String query = "SELECT * FROM menu WHERE menu_id=?";

            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, menuId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                menu = new Menu();

                menu.setMenuId(rs.getInt("menu_id"));
                menu.setRestaurantName(rs.getString("restaurant_name"));
                menu.setFoodName(rs.getString("food_name"));
                menu.setDescription(rs.getString("description"));
                menu.setPrice(rs.getDouble("price"));
                menu.setRating(rs.getDouble("rating"));
                menu.setDeliveryTime(rs.getString("delivery_time"));
                menu.setImageUrl(rs.getString("image_url"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return menu;
    }

    @Override
    public int addMenu(Menu menu) {

        int status = 0;

        try {

            String query = "INSERT INTO menu(restaurant_name,food_name,description,price,rating,delivery_time,image_url) VALUES(?,?,?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(query);

            ps.setString(1, menu.getRestaurantName());
            ps.setString(2, menu.getFoodName());
            ps.setString(3, menu.getDescription());
            ps.setDouble(4, menu.getPrice());
            ps.setDouble(5, menu.getRating());
            ps.setString(6, menu.getDeliveryTime());
            ps.setString(7, menu.getImageUrl());

            status = ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    @Override
    public int updateMenu(Menu menu) {

        int status = 0;

        try {

            String query = "UPDATE menu SET restaurant_name=?,food_name=?,description=?,price=?,rating=?,delivery_time=?,image_url=? WHERE menu_id=?";

            PreparedStatement ps = con.prepareStatement(query);

            ps.setString(1, menu.getRestaurantName());
            ps.setString(2, menu.getFoodName());
            ps.setString(3, menu.getDescription());
            ps.setDouble(4, menu.getPrice());
            ps.setDouble(5, menu.getRating());
            ps.setString(6, menu.getDeliveryTime());
            ps.setString(7, menu.getImageUrl());
            ps.setInt(8, menu.getMenuId());

            status = ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    @Override
    public int deleteMenu(int menuId) {

        int status = 0;

        try {

            String query = "DELETE FROM menu WHERE menu_id=?";

            PreparedStatement ps = con.prepareStatement(query);

            ps.setInt(1, menuId);

            status = ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
}