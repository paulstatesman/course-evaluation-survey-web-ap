package com.evaluation.courseevaluationsystemapp.dao;

import com.evaluation.courseevaluationsystemapp.model.*;
import java.util.List;

public interface SurveyDao {
    void saveSurvey(Survey s);

    Survey findSurveyById(int id);

    List<Survey> findAllSurveys();

    List<Survey> findSurveysByCreator(int userId);

    void updateSurvey(Survey s);

    void deleteSurvey(int id);

    void saveQuestion(SurveyQuestion q);

    List<SurveyQuestion> findQuestionsBySurvey(int surveyId);

    void deleteQuestion(int id);

    void saveOption(SurveyOption o);

    List<SurveyOption> findOptionsByQuestion(int questionId);

    void saveResponse(SurveyResponse r);

    List<SurveyResponse> findResponsesBySurvey(int surveyId);

    List<Survey> findSurveysByTeacherCourses(int teacherId);
}
