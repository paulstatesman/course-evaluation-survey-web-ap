package com.evaluation.courseevaluationsystemapp.service;

import com.evaluation.courseevaluationsystemapp.model.*;
import java.util.List;

public interface SurveyService {
    void createSurvey(Survey survey);

    Survey getSurveyById(int id);

    List<Survey> getAllSurveys();

    List<Survey> getSurveysByCreator(int userId);

    void updateSurvey(Survey survey);

    void deleteSurvey(int id);

    void addQuestion(SurveyQuestion question);

    List<SurveyQuestion> getQuestions(int surveyId);

    void deleteQuestion(int id);

    void addOption(SurveyOption option);

    List<SurveyOption> getOptions(int questionId);

    void submitResponse(SurveyResponse response);

    List<SurveyResponse> getResponses(int surveyId);

    List<Survey> getSurveysByTeacherCourses(int teacherId);
}
