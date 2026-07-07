package com.food.DAO;

import java.util.List;
import com.food.model.Menu;

public interface MenuDAO {

    // Get all menu items
    List<Menu> getAllMenus();

    // Get menu items by restaurant name
    List<Menu> getMenuByRestaurant(String restaurantName);

    // Get one menu item by ID
    Menu getMenuById(int menuId);

    // Add a new menu item
    int addMenu(Menu menu);

    // Update menu item
    int updateMenu(Menu menu);

    // Delete menu item
    int deleteMenu(int menuId);
}