package com.evaluation.courseevaluationsystemapp.controller;

import com.evaluation.courseevaluationsystemapp.model.*;
import com.evaluation.courseevaluationsystemapp.service.*;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import java.util.List;
import java.util.Map;

@Controller
public class RespondentController {

    @Autowired
    private SurveyService surveyService;
    @Autowired
    private EmailService emailService;

    @GetMapping("/surveys")
    public String list(Model model) {
        model.addAttribute("surveys", surveyService.getAllSurveys());
        return "respondent/surveys";
    }

    @GetMapping("/surveys/{id}/take")
    public String take(@PathVariable int id, HttpSession session, Model model) {
        Survey survey = surveyService.getSurveyById(id);
        if (survey == null)
            return "redirect:/surveys";
        if ("AUTHENTICATED".equals(survey.getAccessType()) && session.getAttribute("loggedUser") == null) {
            return "redirect:/login";
        }
        List<SurveyQuestion> questions = surveyService.getQuestions(id);
        model.addAttribute("survey", survey);
        model.addAttribute("questions", questions);
        for (SurveyQuestion q : questions) {
            model.addAttribute("options_" + q.getId(), surveyService.getOptions(q.getId()));
        }
        return "respondent/take-survey";
    }

    @PostMapping("/surveys/{id}/submit")
    public String submit(@PathVariable int id,
            @RequestParam(required = false) String email,
            @RequestParam Map<String, String> params,
            HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedUser");
        List<SurveyQuestion> questions = surveyService.getQuestions(id);
        for (SurveyQuestion q : questions) {
            String val = params.get("question_" + q.getId());
            if (val != null && !val.isEmpty()) {
                try {
                    SurveyResponse r = new SurveyResponse();
                    r.setSurveyId(id);
                    r.setQuestionId(q.getId());
                    r.setOptionId(Integer.parseInt(val));
                    r.setRespondentEmail(email != null && !email.isEmpty() ? email
                            : (user != null ? user.getEmail() : "anonymous"));
                    r.setUserId(user != null ? user.getId() : 0);
                    surveyService.submitResponse(r);
                } catch (NumberFormatException e) {
                    // Ignore invalid option IDs
                }
            }
        }
        String targetEmail = (email != null && !email.isEmpty()) ? email
                : (user != null ? user.getEmail() : null);
        if (targetEmail != null) {
            Survey s = surveyService.getSurveyById(id);
            emailService.sendConfirmation(targetEmail, s.getTitle());
        }
        model.addAttribute("surveys", surveyService.getAllSurveys());
        model.addAttribute("message", "Thank you! Your response has been submitted successfully.");
        return "respondent/surveys";
    }
}
