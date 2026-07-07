package com.food.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.food.DAO.UserDAO;
import com.food.model.User;
import com.food.util.DBConnection;

public class UserDAOImpl implements UserDAO {

    private Connection con;

    public UserDAOImpl() {
        con = DBConnection.getConnection();
    }

    // -------------------- LOGIN --------------------
    public User validateUser(String email, String password) {

        User user = null;

        String sql = "SELECT * FROM user WHERE email=? AND password=?";

        try {
            PreparedStatement pstmt = con.prepareStatement(sql);

            pstmt.setString(1, email.trim());
            pstmt.setString(2, password.trim());

            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                user = new User();

                user.setUserId(rs.getInt("user_id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setPassword(rs.getString("password"));
                user.setMobile(rs.getString("mobile"));
                user.setAddress(rs.getString("address"));
                user.setCity(rs.getString("city"));
                user.setPincode(rs.getString("pincode"));
            }

            rs.close();
            pstmt.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return user;
    }

    // -------------------- REGISTER USER --------------------
    @Override
    public int addUser(User user) {

        int status = 0;

        String sql = "INSERT INTO user(name,email,password,mobile,address,city,pincode) VALUES(?,?,?,?,?,?,?)";

        try {
            PreparedStatement pstmt = con.prepareStatement(sql);

            pstmt.setString(1, user.getName());
            pstmt.setString(2, user.getEmail());
            pstmt.setString(3, user.getPassword());
            pstmt.setString(4, user.getMobile());
            pstmt.setString(5, user.getAddress());
            pstmt.setString(6, user.getCity());
            pstmt.setString(7, user.getPincode());

            status = pstmt.executeUpdate();

            System.out.println("User Registered Successfully : " + status);

            pstmt.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // -------------------- GET USER BY EMAIL --------------------
    @Override
    public User getUserByEmail(String email) {

        User user = null;

        String sql = "SELECT * FROM user WHERE email=?";

        try {
            PreparedStatement pstmt = con.prepareStatement(sql);
            pstmt.setString(1, email);

            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                user = new User();

                user.setUserId(rs.getInt("user_id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setPassword(rs.getString("password"));
                user.setMobile(rs.getString("mobile"));
                user.setAddress(rs.getString("address"));
                user.setCity(rs.getString("city"));
                user.setPincode(rs.getString("pincode"));
            }

            rs.close();
            pstmt.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return user;
    }

    // -------------------- GET ALL USERS --------------------
    @Override
    public List<User> getAllUsers() {

        List<User> userList = new ArrayList<>();

        String sql = "SELECT * FROM user ORDER BY user_id DESC";

        try {
            PreparedStatement pstmt = con.prepareStatement(sql);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                User user = new User();

                user.setUserId(rs.getInt("user_id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setPassword(rs.getString("password"));
                user.setMobile(rs.getString("mobile"));
                user.setAddress(rs.getString("address"));
                user.setCity(rs.getString("city"));
                user.setPincode(rs.getString("pincode"));

                userList.add(user);
            }

            rs.close();
            pstmt.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return userList;
    }

    // -------------------- UPDATE USER --------------------
    @Override
    public boolean updateUser(User user) {

        boolean status = false;

        String sql = "UPDATE user SET name=?, mobile=?, address=?, city=?, pincode=? WHERE user_id=?";

        try {
            PreparedStatement pstmt = con.prepareStatement(sql);

            pstmt.setString(1, user.getName());
            pstmt.setString(2, user.getMobile());
            pstmt.setString(3, user.getAddress());
            pstmt.setString(4, user.getCity());
            pstmt.setString(5, user.getPincode());
            pstmt.setInt(6, user.getUserId());

            int rows = pstmt.executeUpdate();

            if(rows > 0){
                status = true;
            }

            pstmt.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // -------------------- DELETE USER --------------------
    @Override
    public int deleteUser(int userId) {

        int status = 0;

        String sql = "DELETE FROM user WHERE user_id=?";

        try {
            PreparedStatement pstmt = con.prepareStatement(sql);
            pstmt.setInt(1, userId);

            status = pstmt.executeUpdate();

            pstmt.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
}