package com.evaluation.courseevaluationsystemapp.dao;

import com.evaluation.courseevaluationsystemapp.model.Course;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public class CourseDaoImpl implements CourseDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    private final RowMapper<Course> mapper = (rs, rn) -> {
        Course c = new Course();
        c.setId(rs.getInt("id"));
        c.setCode(rs.getString("code"));
        c.setName(rs.getString("name"));
        c.setDescription(rs.getString("description"));
        return c;
    };

    @Override
    public void save(Course c) {
        jdbcTemplate.update("INSERT INTO courses (code,name,description) VALUES (?,?,?)",
                c.getCode(), c.getName(), c.getDescription());
    }

    @Override
    public Course findById(int id) {
        List<Course> list = jdbcTemplate.query("SELECT * FROM courses WHERE id=?", mapper, id);
        return list.isEmpty() ? null : list.get(0);
    }

    @Override
    public List<Course> findAll() {
        return jdbcTemplate.query("SELECT * FROM courses", mapper);
    }

    @Override
    public void update(Course c) {
        jdbcTemplate.update("UPDATE courses SET code=?,name=?,description=? WHERE id=?",
                c.getCode(), c.getName(), c.getDescription(), c.getId());
    }

    @Override
    public void delete(int id) {
        jdbcTemplate.update("DELETE FROM courses WHERE id=?", id);
    }

    @Override
    public void assignTeacher(int teacherId, int courseId) {
        jdbcTemplate.update("INSERT INTO teacher_courses (teacher_id, course_id) VALUES (?,?)", teacherId, courseId);
    }

    @Override
    public void removeTeacher(int teacherId, int courseId) {
        jdbcTemplate.update("DELETE FROM teacher_courses WHERE teacher_id=? AND course_id=?", teacherId, courseId);
    }

    @Override
    public List<Course> findByTeacherId(int teacherId) {
        return jdbcTemplate.query(
                "SELECT c.* FROM courses c JOIN teacher_courses tc ON c.id = tc.course_id WHERE tc.teacher_id=?",
                mapper, teacherId);
    }

    @Override
    public List<java.util.Map<String, Object>> findAllAssignments() {
        String sql = "SELECT tc.teacher_id, tc.course_id, u.username as teacherName, c.code as courseCode, c.name as courseName "
                +
                "FROM teacher_courses tc " +
                "JOIN users u ON tc.teacher_id = u.id " +
                "JOIN courses c ON tc.course_id = c.id";
        return jdbcTemplate.queryForList(sql);
    }
}
