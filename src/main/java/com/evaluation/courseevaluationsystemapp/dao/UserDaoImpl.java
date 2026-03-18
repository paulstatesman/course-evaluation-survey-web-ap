package com.evaluation.courseevaluationsystemapp.dao;

import com.evaluation.courseevaluationsystemapp.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public class UserDaoImpl implements UserDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    private final RowMapper<User> mapper = (rs, rn) -> {
        User u = new User();
        u.setId(rs.getInt("id"));
        u.setUsername(rs.getString("username"));
        u.setPassword(rs.getString("password"));
        u.setEmail(rs.getString("email"));
        u.setRole(rs.getString("role"));
        u.setStatus(rs.getString("status"));
        return u;
    };

    @Override
    public void save(User u) {
        jdbcTemplate.update("INSERT INTO users (username,password,email,role,status) VALUES (?,?,?,?,?)",
                u.getUsername(), u.getPassword(), u.getEmail(), u.getRole(), u.getStatus());
    }

    @Override
    public User findByUsername(String username) {
        List<User> list = jdbcTemplate.query("SELECT * FROM users WHERE username=?", mapper, username);
        return list.isEmpty() ? null : list.get(0);
    }

    @Override
    public User findById(int id) {
        List<User> list = jdbcTemplate.query("SELECT * FROM users WHERE id=?", mapper, id);
        return list.isEmpty() ? null : list.get(0);
    }

    @Override
    public List<User> findAll() {
        return jdbcTemplate.query("SELECT * FROM users", mapper);
    }

    @Override
    public List<User> findByRole(String role) {
        return jdbcTemplate.query("SELECT * FROM users WHERE role=?", mapper, role);
    }

    @Override
    public void updateStatus(int id, String status) {
        jdbcTemplate.update("UPDATE users SET status=? WHERE id=?", status, id);
    }

    @Override
    public void update(User u) {
        jdbcTemplate.update("UPDATE users SET username=?, email=?, role=?, status=? WHERE id=?",
                u.getUsername(), u.getEmail(), u.getRole(), u.getStatus(), u.getId());
    }

    @Override
    public void delete(int id) {
        jdbcTemplate.update("DELETE FROM users WHERE id=?", id);
    }
}
