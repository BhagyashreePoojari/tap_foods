package com.food.model;

public class User {

    private int userId;
    private String name;
    private String email;
    private String password;
    private String mobile;
    private String address;
    private String city;
    private String pincode;

    public User() {
    }

    public User(int userId, String name, String email,
                String password, String mobile,
                String address, String city,
                String pincode) {

        this.userId = userId;
        this.name = name;
        this.email = email;
        this.password = password;
        this.mobile = mobile;
        this.address = address;
        this.city = city;
        this.pincode = pincode;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getMobile() {
        return mobile;
    }

    public void setMobile(String mobile) {
        this.mobile = mobile;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getCity() {
        return city;
    }

    public void setCity(String city) {
        this.city = city;
    }

    public String getPincode() {
        return pincode;
    }

    public void setPincode(String pincode) {
        this.pincode = pincode;
    }

    @Override
    public String toString() {
        return "User [userId=" + userId +
                ", name=" + name +
                ", email=" + email +
                ", password=" + password +
                ", mobile=" + mobile +
                ", address=" + address +
                ", city=" + city +
                ", pincode=" + pincode + "]";
    }

	

	

	
}