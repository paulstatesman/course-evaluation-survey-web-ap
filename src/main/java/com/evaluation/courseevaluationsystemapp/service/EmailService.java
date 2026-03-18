package com.evaluation.courseevaluationsystemapp.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;

@Service
public class EmailService {

    @Autowired(required = false)
    private JavaMailSender mailSender;

    public void sendConfirmation(String toEmail, String surveyTitle) {
        if (mailSender == null) return;
        try {
            SimpleMailMessage msg = new SimpleMailMessage();
            msg.setTo(toEmail);
            msg.setSubject("Survey Submission Confirmation");
            msg.setText("Thank you for completing the survey: " + surveyTitle +
                        "\n\nYour feedback has been recorded successfully.");
            mailSender.send(msg);
        } catch (Exception e) {
            System.err.println("Email sending failed: " + e.getMessage());
        }
    }
}
