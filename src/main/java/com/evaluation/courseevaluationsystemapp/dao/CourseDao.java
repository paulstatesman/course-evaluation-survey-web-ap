package com.evaluation.courseevaluationsystemapp.dao;

import com.evaluation.courseevaluationsystemapp.model.Course;
import java.util.List;

public interface CourseDao {
    void save(Course course);

    Course findById(int id);

    List<Course> findAll();

    void update(Course course);

    void delete(int id);

    void assignTeacher(int teacherId, int courseId);

    void removeTeacher(int teacherId, int courseId);

    List<Course> findByTeacherId(int teacherId);

    List<java.util.Map<String, Object>> findAllAssignments();
}
