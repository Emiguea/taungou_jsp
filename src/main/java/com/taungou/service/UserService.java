package com.taungou.service;

import com.taungou.dao.UserDao;
import com.taungou.dao.UserDaoImpl;
import com.taungou.entity.User;
import java.util.List;

public class UserService {
    private UserDao userDao = new UserDaoImpl();

    public User login(String username, String password) {
        return userDao.login(username, password);
    }

    public boolean register(User user) {
        if (userDao.checkUsernameExists(user.getUsername())) {
            return false;
        }
        return userDao.register(user);
    }

    public boolean checkUsernameExists(String username) {
        return userDao.checkUsernameExists(username);
    }

    public User findById(int id) {
        return userDao.findById(id);
    }

    public List<User> findAll() {
        return userDao.findAll();
    }

    public List<User> findByRole(int role) {
        return userDao.findByRole(role);
    }

    public boolean updateStatus(int id, int status) {
        return userDao.updateStatus(id, status);
    }

    public boolean update(User user) {
        return userDao.update(user);
    }

    public boolean delete(int id) {
        return userDao.delete(id);
    }
}
