package com.evaluation.courseevaluationsystemapp.service;

import com.evaluation.courseevaluationsystemapp.model.Course;
import java.util.List;

public interface CourseService {
    void addCourse(Course course);

    Course getCourseById(int id);

    List<Course> getAllCourses();

    void updateCourse(Course course);

    void deleteCourse(int id);

    void assignTeacherToCourse(int teacherId, int courseId);

    void removeTeacherFromCourse(int teacherId, int courseId);

    List<Course> getCoursesByTeacher(int teacherId);

    List<java.util.Map<String, Object>> getAllAssignments();
}
