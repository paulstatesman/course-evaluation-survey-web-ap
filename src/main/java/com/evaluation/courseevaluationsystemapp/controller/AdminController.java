package com.evaluation.courseevaluationsystemapp.controller;

import com.evaluation.courseevaluationsystemapp.model.Course;
import com.evaluation.courseevaluationsystemapp.model.User;
import com.evaluation.courseevaluationsystemapp.service.CourseService;
import com.evaluation.courseevaluationsystemapp.service.SurveyService;
import com.evaluation.courseevaluationsystemapp.service.UserService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private UserService userService;
    @Autowired
    private CourseService courseService;
    @Autowired
    private SurveyService surveyService;

    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        User loggedUser = (User) session.getAttribute("loggedUser");
        if (loggedUser == null || !"ADMIN".equals(loggedUser.getRole())) {
            return "redirect:/login";
        }
        model.addAttribute("teachers", userService.getAllTeachers());
        model.addAttribute("courses", courseService.getAllCourses());
        model.addAttribute("surveys", surveyService.getAllSurveys());
        model.addAttribute("users", userService.getAllUsers());
        return "admin/dashboard";
    }

    @GetMapping("/teachers")
    public String teachers(HttpSession session, Model model) {
        User loggedUser = (User) session.getAttribute("loggedUser");
        if (loggedUser == null || !"ADMIN".equals(loggedUser.getRole()))
            return "redirect:/login";
        model.addAttribute("teachers", userService.getAllTeachers());
        return "admin/teachers";
    }

    @PostMapping("/approve/{id}")
    public String approve(@PathVariable int id, HttpSession session) {
        User loggedUser = (User) session.getAttribute("loggedUser");
        if (loggedUser == null || !"ADMIN".equals(loggedUser.getRole()))
            return "redirect:/login";
        userService.approveTeacher(id);
        return "redirect:/admin/teachers";
    }

    @PostMapping("/reject/{id}")
    public String reject(@PathVariable int id, HttpSession session) {
        User loggedUser = (User) session.getAttribute("loggedUser");
        if (loggedUser == null || !"ADMIN".equals(loggedUser.getRole()))
            return "redirect:/login";
        userService.rejectTeacher(id);
        return "redirect:/admin/teachers";
    }

    @GetMapping("/courses")
    public String courses(HttpSession session, Model model) {
        User loggedUser = (User) session.getAttribute("loggedUser");
        if (loggedUser == null || !"ADMIN".equals(loggedUser.getRole()))
            return "redirect:/login";
        model.addAttribute("courses", courseService.getAllCourses());
        model.addAttribute("course", new Course());
        return "admin/courses";
    }

    @PostMapping("/courses/add")
    public String addCourse(@ModelAttribute Course course, HttpSession session) {
        User loggedUser = (User) session.getAttribute("loggedUser");
        if (loggedUser == null || !"ADMIN".equals(loggedUser.getRole()))
            return "redirect:/login";
        courseService.addCourse(course);
        return "redirect:/admin/courses";
    }

    @PostMapping("/courses/update")
    public String updateCourse(@ModelAttribute Course course, HttpSession session) {
        User loggedUser = (User) session.getAttribute("loggedUser");
        if (loggedUser == null || !"ADMIN".equals(loggedUser.getRole()))
            return "redirect:/login";
        courseService.updateCourse(course);
        return "redirect:/admin/courses";
    }

    @PostMapping("/courses/delete/{id}")
    public String deleteCourse(@PathVariable int id, HttpSession session) {
        User loggedUser = (User) session.getAttribute("loggedUser");
        if (loggedUser == null || !"ADMIN".equals(loggedUser.getRole()))
            return "redirect:/login";
        courseService.deleteCourse(id);
        return "redirect:/admin/courses";
    }

    @GetMapping("/users")
    public String users(HttpSession session, Model model) {
        User loggedUser = (User) session.getAttribute("loggedUser");
        if (loggedUser == null || !"ADMIN".equals(loggedUser.getRole()))
            return "redirect:/login";
        model.addAttribute("users", userService.getAllUsers());
        return "admin/users";
    }

    @PostMapping("/users/delete/{id}")
    public String deleteUser(@PathVariable int id, HttpSession session) {
        User loggedUser = (User) session.getAttribute("loggedUser");
        if (loggedUser == null || !"ADMIN".equals(loggedUser.getRole()))
            return "redirect:/login";
        userService.deleteUser(id);
        return "redirect:/admin/users";
    }

    @GetMapping("/courses/edit/{id}")
    public String editCoursePage(@PathVariable int id, HttpSession session, Model model) {
        User loggedUser = (User) session.getAttribute("loggedUser");
        if (loggedUser == null || !"ADMIN".equals(loggedUser.getRole()))
            return "redirect:/login";
        Course current = courseService.getCourseById(id);
        if (current == null)
            return "redirect:/admin/courses";
        model.addAttribute("course", current);
        return "admin/edit-course";
    }

    @GetMapping("/surveys")
    public String surveys(HttpSession session, Model model) {
        User loggedUser = (User) session.getAttribute("loggedUser");
        if (loggedUser == null || !"ADMIN".equals(loggedUser.getRole()))
            return "redirect:/login";
        model.addAttribute("surveys", surveyService.getAllSurveys());
        return "admin/surveys";
    }

    @GetMapping("/assignments")
    public String assignments(HttpSession session, Model model) {
        User loggedUser = (User) session.getAttribute("loggedUser");
        if (loggedUser == null || !"ADMIN".equals(loggedUser.getRole()))
            return "redirect:/login";
        model.addAttribute("teachers", userService.getAllTeachers());
        model.addAttribute("courses", courseService.getAllCourses());
        model.addAttribute("assignments", courseService.getAllAssignments());
        return "admin/assign-teachers";
    }

    @PostMapping("/assignments/add")
    public String assignTeacher(@RequestParam int teacherId, @RequestParam int courseId, HttpSession session) {
        User loggedUser = (User) session.getAttribute("loggedUser");
        if (loggedUser == null || !"ADMIN".equals(loggedUser.getRole()))
            return "redirect:/login";
        courseService.assignTeacherToCourse(teacherId, courseId);
        return "redirect:/admin/assignments";
    }

    @PostMapping("/assignments/remove")
    public String removeTeacher(@RequestParam int teacherId, @RequestParam int courseId, HttpSession session) {
        User loggedUser = (User) session.getAttribute("loggedUser");
        if (loggedUser == null || !"ADMIN".equals(loggedUser.getRole()))
            return "redirect:/login";
        courseService.removeTeacherFromCourse(teacherId, courseId);
        return "redirect:/admin/assignments";
    }
}
