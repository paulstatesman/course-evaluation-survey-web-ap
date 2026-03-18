package com.evaluation.courseevaluationsystemapp.controller;

import com.evaluation.courseevaluationsystemapp.model.*;
import com.evaluation.courseevaluationsystemapp.service.*;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/initiator")
public class InitiatorController {

    @Autowired
    private SurveyService surveyService;
    @Autowired
    private CourseService courseService;

    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedUser");
        if (user == null || !"INITIATOR".equals(user.getRole()))
            return "redirect:/login";
        model.addAttribute("surveys", surveyService.getSurveysByCreator(user.getId()));
        return "initiator/dashboard";
    }

    @GetMapping("/surveys/create")
    public String createPage(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedUser");
        if (user == null || !"INITIATOR".equals(user.getRole()))
            return "redirect:/login";
        model.addAttribute("survey", new Survey());
        model.addAttribute("courses", courseService.getAllCourses());
        return "initiator/create-survey";
    }

    @PostMapping("/surveys/create")
    public String create(@ModelAttribute Survey survey, HttpSession session) {
        User user = (User) session.getAttribute("loggedUser");
        if (user == null || !"INITIATOR".equals(user.getRole()))
            return "redirect:/login";
        survey.setCreatedBy(user.getId());
        survey.setStatus("DRAFT");
        surveyService.createSurvey(survey);
        return "redirect:/initiator/dashboard";
    }

    @GetMapping("/surveys/{id}/edit")
    public String editPage(@PathVariable int id, HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedUser");
        if (user == null || !"INITIATOR".equals(user.getRole()))
            return "redirect:/login";
        Survey s = surveyService.getSurveyById(id);
        if (s == null)
            return "redirect:/initiator/dashboard";
        model.addAttribute("survey", s);
        model.addAttribute("courses", courseService.getAllCourses());
        return "initiator/edit-survey";
    }

    @PostMapping("/surveys/{id}/edit")
    public String edit(@PathVariable int id, @ModelAttribute Survey survey, HttpSession session) {
        User user = (User) session.getAttribute("loggedUser");
        if (user == null || !"INITIATOR".equals(user.getRole()))
            return "redirect:/login";
        survey.setId(id);
        surveyService.updateSurvey(survey);
        return "redirect:/initiator/dashboard";
    }

    @GetMapping("/surveys/{id}/questions")
    public String questions(@PathVariable int id, HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedUser");
        if (user == null || !"INITIATOR".equals(user.getRole()))
            return "redirect:/login";
        Survey s = surveyService.getSurveyById(id);
        if (s == null)
            return "redirect:/initiator/dashboard";
        model.addAttribute("survey", s);
        model.addAttribute("questions", surveyService.getQuestions(id));
        model.addAttribute("question", new SurveyQuestion());
        return "initiator/questions";
    }

    @PostMapping("/surveys/{id}/questions/add")
    public String addQuestion(@PathVariable int id, @ModelAttribute SurveyQuestion q, HttpSession session) {
        User user = (User) session.getAttribute("loggedUser");
        if (user == null || !"INITIATOR".equals(user.getRole()))
            return "redirect:/login";
        q.setSurveyId(id);
        surveyService.addQuestion(q);
        return "redirect:/initiator/surveys/" + id + "/questions";
    }

    @PostMapping("/surveys/{surveyId}/questions/{qId}/options/add")
    public String addOption(@PathVariable int surveyId, @PathVariable int qId,
            @RequestParam String optionText, HttpSession session) {
        User user = (User) session.getAttribute("loggedUser");
        if (user == null || !"INITIATOR".equals(user.getRole()))
            return "redirect:/login";
        SurveyOption opt = new SurveyOption();
        opt.setQuestionId(qId);
        opt.setOptionText(optionText);
        surveyService.addOption(opt);
        return "redirect:/initiator/surveys/" + surveyId + "/questions";
    }

    @PostMapping("/surveys/{id}/publish")
    public String publish(@PathVariable int id, HttpSession session) {
        User user = (User) session.getAttribute("loggedUser");
        if (user == null || !"INITIATOR".equals(user.getRole()))
            return "redirect:/login";
        Survey s = surveyService.getSurveyById(id);
        if (s == null)
            return "redirect:/initiator/dashboard";
        s.setStatus("PUBLISHED");
        surveyService.updateSurvey(s);
        return "redirect:/initiator/dashboard";
    }

    @PostMapping("/surveys/{id}/close")
    public String close(@PathVariable int id, HttpSession session) {
        User user = (User) session.getAttribute("loggedUser");
        if (user == null || !"INITIATOR".equals(user.getRole()))
            return "redirect:/login";
        Survey s = surveyService.getSurveyById(id);
        if (s == null)
            return "redirect:/initiator/dashboard";
        s.setStatus("CLOSED");
        surveyService.updateSurvey(s);
        return "redirect:/initiator/dashboard";
    }

    @GetMapping("/surveys/{id}/results")
    public String results(@PathVariable int id, HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedUser");
        if (user == null || !"INITIATOR".equals(user.getRole()))
            return "redirect:/login";
        Survey s = surveyService.getSurveyById(id);
        if (s == null)
            return "redirect:/initiator/dashboard";
        model.addAttribute("survey", s);
        model.addAttribute("questions", surveyService.getQuestions(id));
        model.addAttribute("responses", surveyService.getResponses(id));
        return "initiator/survey-results";
    }

    @PostMapping("/surveys/delete/{id}")
    public String delete(@PathVariable int id, HttpSession session) {
        User user = (User) session.getAttribute("loggedUser");
        if (user == null || !"INITIATOR".equals(user.getRole()))
            return "redirect:/login";
        surveyService.deleteSurvey(id);
        return "redirect:/initiator/dashboard";
    }
}
