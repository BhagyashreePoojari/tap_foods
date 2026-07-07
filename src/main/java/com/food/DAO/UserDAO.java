package com.food.DAO;

import java.util.List;
import com.food.model.User;

public interface UserDAO {

    int addUser(User user);

    User getUserByEmail(String email);

    List<User> getAllUsers();

    boolean updateUser(User user);

    int deleteUser(int userId);

	User validateUser(String email, String password);
}