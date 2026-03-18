package com.evaluation.courseevaluationsystemapp.service;

import com.evaluation.courseevaluationsystemapp.dao.CourseDao;
import com.evaluation.courseevaluationsystemapp.model.Course;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class CourseServiceImpl implements CourseService {
    @Autowired
    private CourseDao courseDao;

    @Override
    public void addCourse(Course c) {
        courseDao.save(c);
    }

    @Override
    public Course getCourseById(int id) {
        return courseDao.findById(id);
    }

    @Override
    public List<Course> getAllCourses() {
        return courseDao.findAll();
    }

    @Override
    public void updateCourse(Course c) {
        courseDao.update(c);
    }

    @Override
    public void deleteCourse(int id) {
        courseDao.delete(id);
    }

    @Override
    public void assignTeacherToCourse(int tId, int cId) {
        courseDao.assignTeacher(tId, cId);
    }

    @Override
    public void removeTeacherFromCourse(int tId, int cId) {
        courseDao.removeTeacher(tId, cId);
    }

    @Override
    public List<Course> getCoursesByTeacher(int tId) {
        return courseDao.findByTeacherId(tId);
    }

    @Override
    public List<java.util.Map<String, Object>> getAllAssignments() {
        return courseDao.findAllAssignments();
    }
}
