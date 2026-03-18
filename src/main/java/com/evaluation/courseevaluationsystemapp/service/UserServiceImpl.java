package com.evaluation.courseevaluationsystemapp.service;

import com.evaluation.courseevaluationsystemapp.dao.UserDao;
import com.evaluation.courseevaluationsystemapp.model.User;
import org.mindrot.jbcrypt.BCrypt;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserDao userDao;

    @Override
    public void register(User user) {
        user.setPassword(BCrypt.hashpw(user.getPassword(), BCrypt.gensalt()));
        user.setStatus("TEACHER".equals(user.getRole()) ? "PENDING" : "ACTIVE");
        userDao.save(user);
    }

    @Override
    public User login(String username, String password) {
        User user = userDao.findByUsername(username);
        if (user != null && BCrypt.checkpw(password, user.getPassword()) && "ACTIVE".equals(user.getStatus())) {
            return user;
        }
        return null;
    }

    @Override
    public List<User> getAllTeachers() {
        return userDao.findByRole("TEACHER");
    }

    @Override
    public List<User> getAllUsers() {
        return userDao.findAll();
    }

    @Override
    public void approveTeacher(int id) {
        userDao.updateStatus(id, "ACTIVE");
    }

    @Override
    public void rejectTeacher(int id) {
        userDao.updateStatus(id, "REJECTED");
    }

    @Override
    public User getUserById(int id) {
        return userDao.findById(id);
    }

    @Override
    public void updateUser(User user) {
        userDao.update(user);
    }

    @Override
    public void deleteUser(int id) {
        userDao.delete(id);
    }
}
