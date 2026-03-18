package com.evaluation.courseevaluationsystemapp.controller;

import com.evaluation.courseevaluationsystemapp.model.Survey;
import com.evaluation.courseevaluationsystemapp.model.User;
import com.evaluation.courseevaluationsystemapp.service.CourseService;
import com.evaluation.courseevaluationsystemapp.service.SurveyService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@Controller
@RequestMapping("/teacher")
public class TeacherController {

    @Autowired
    private SurveyService surveyService;
    @Autowired
    private CourseService courseService;

    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        User loggedUser = (User) session.getAttribute("loggedUser");
        if (loggedUser == null || !"TEACHER".equals(loggedUser.getRole()))
            return "redirect:/login";
        model.addAttribute("surveys", surveyService.getSurveysByTeacherCourses(loggedUser.getId()));
        model.addAttribute("courses", courseService.getCoursesByTeacher(loggedUser.getId()));
        return "teacher/dashboard";
    }

    @GetMapping("/surveys/{id}/results")
    public String results(@PathVariable int id, HttpSession session, Model model) {
        User loggedUser = (User) session.getAttribute("loggedUser");
        if (loggedUser == null)
            return "redirect:/login";

        Survey survey = surveyService.getSurveyById(id);
        if (survey == null)
            return "redirect:/teacher/dashboard";
        if ("TEACHER".equals(loggedUser.getRole())) {
            List<com.evaluation.courseevaluationsystemapp.model.Course> myCourses = courseService
                    .getCoursesByTeacher(loggedUser.getId());
            boolean assigned = myCourses.stream().anyMatch(c -> c.getId() == survey.getCourseId());
            if (!assigned)
                return "redirect:/teacher/dashboard";
        } else if (!"ADMIN".equals(loggedUser.getRole())) {
            return "redirect:/login";
        }

        model.addAttribute("survey", survey);
        model.addAttribute("questions", surveyService.getQuestions(id));
        model.addAttribute("responses", surveyService.getResponses(id));
        return "teacher/survey-results";
    }
}
