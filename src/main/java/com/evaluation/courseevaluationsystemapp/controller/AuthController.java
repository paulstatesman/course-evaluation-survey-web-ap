package com.evaluation.courseevaluationsystemapp.controller;

import com.evaluation.courseevaluationsystemapp.model.User;
import com.evaluation.courseevaluationsystemapp.service.UserService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class AuthController {

    @Autowired private UserService userService;

    @GetMapping("/")
    public String home() { return "redirect:/login"; }

    @GetMapping("/login")
    public String loginPage() { return "auth/login"; }

    @PostMapping("/login")
    public String login(@RequestParam String username,
                        @RequestParam String password,
                        HttpSession session, Model model) {
        User user = userService.login(username, password);
        if (user != null) {
            session.setAttribute("loggedUser", user);
            return switch (user.getRole()) {
                case "ADMIN"     -> "redirect:/admin/dashboard";
                case "INITIATOR" -> "redirect:/initiator/dashboard";
                case "TEACHER"   -> "redirect:/teacher/dashboard";
                default          -> "redirect:/surveys";
            };
        }
        model.addAttribute("error", "Invalid credentials or account not approved yet.");
        return "auth/login";
    }

    @GetMapping("/register")
    public String registerPage(Model model) {
        model.addAttribute("user", new User());
        return "auth/register";
    }

    @PostMapping("/register")
    public String register(@ModelAttribute User user, Model model) {
        try {
            userService.register(user);
            String msg = "TEACHER".equals(user.getRole())
                ? "Registration submitted! Waiting for admin approval."
                : "Registration successful! You can now login.";
            model.addAttribute("success", msg);
        } catch (Exception e) {
            model.addAttribute("error", "Username or email already exists.");
            return "auth/register";
        }
        return "auth/login";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}
