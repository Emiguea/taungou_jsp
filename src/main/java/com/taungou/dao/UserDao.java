package com.taungou.dao;

import com.taungou.entity.User;
import java.util.List;

public interface UserDao {
    User login(String username, String password);
    boolean register(User user);
    boolean checkUsernameExists(String username);
    User findById(int id);
    List<User> findAll();
    List<User> findByRole(int role);
    boolean updateStatus(int id, int status);
    boolean update(User user);
    boolean delete(int id);
}
