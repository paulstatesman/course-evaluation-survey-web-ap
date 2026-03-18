package com.evaluation.courseevaluationsystemapp.model;

public class SurveyResponse {
    private int id;
    private int surveyId;
    private int questionId;
    private int optionId;
    private String respondentEmail;
    private int userId;

    public SurveyResponse() {}
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getSurveyId() { return surveyId; }
    public void setSurveyId(int surveyId) { this.surveyId = surveyId; }
    public int getQuestionId() { return questionId; }
    public void setQuestionId(int questionId) { this.questionId = questionId; }
    public int getOptionId() { return optionId; }
    public void setOptionId(int optionId) { this.optionId = optionId; }
    public String getRespondentEmail() { return respondentEmail; }
    public void setRespondentEmail(String respondentEmail) { this.respondentEmail = respondentEmail; }
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
}
