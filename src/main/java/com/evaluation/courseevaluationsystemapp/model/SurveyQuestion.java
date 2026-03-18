package com.evaluation.courseevaluationsystemapp.model;

public class SurveyQuestion {
    private int id;
    private int surveyId;
    private String questionText;
    private int orderNum;

    public SurveyQuestion() {}
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getSurveyId() { return surveyId; }
    public void setSurveyId(int surveyId) { this.surveyId = surveyId; }
    public String getQuestionText() { return questionText; }
    public void setQuestionText(String questionText) { this.questionText = questionText; }
    public int getOrderNum() { return orderNum; }
    public void setOrderNum(int orderNum) { this.orderNum = orderNum; }
}
