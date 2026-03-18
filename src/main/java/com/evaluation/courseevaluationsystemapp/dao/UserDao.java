package com.evaluation.courseevaluationsystemapp.dao;

import com.evaluation.courseevaluationsystemapp.model.User;
import java.util.List;

public interface UserDao {
    void save(User user);

    User findByUsername(String username);

    User findById(int id);

    List<User> findAll();

    List<User> findByRole(String role);

    void updateStatus(int id, String status);

    void update(User user);

    void delete(int id);
}
