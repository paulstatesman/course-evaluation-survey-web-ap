package com.evaluation.courseevaluationsystemapp.service;

import com.evaluation.courseevaluationsystemapp.model.User;
import java.util.List;

public interface UserService {
    void register(User user);

    User login(String username, String password);

    List<User> getAllTeachers();

    List<User> getAllUsers();

    void approveTeacher(int id);

    void rejectTeacher(int id);

    User getUserById(int id);

    void updateUser(User user);

    void deleteUser(int id);
}
