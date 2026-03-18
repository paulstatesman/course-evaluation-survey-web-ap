package com.evaluation.courseevaluationsystemapp.service;

import com.evaluation.courseevaluationsystemapp.dao.SurveyDao;
import com.evaluation.courseevaluationsystemapp.model.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class SurveyServiceImpl implements SurveyService {
    @Autowired
    private SurveyDao surveyDao;

    @Override
    public void createSurvey(Survey s) {
        surveyDao.saveSurvey(s);
    }

    @Override
    public Survey getSurveyById(int id) {
        return surveyDao.findSurveyById(id);
    }

    @Override
    public List<Survey> getAllSurveys() {
        return surveyDao.findAllSurveys();
    }

    @Override
    public List<Survey> getSurveysByCreator(int id) {
        return surveyDao.findSurveysByCreator(id);
    }

    @Override
    public void updateSurvey(Survey s) {
        surveyDao.updateSurvey(s);
    }

    @Override
    public void deleteSurvey(int id) {
        surveyDao.deleteSurvey(id);
    }

    @Override
    public void addQuestion(SurveyQuestion q) {
        surveyDao.saveQuestion(q);
    }

    @Override
    public List<SurveyQuestion> getQuestions(int id) {
        return surveyDao.findQuestionsBySurvey(id);
    }

    @Override
    public void deleteQuestion(int id) {
        surveyDao.deleteQuestion(id);
    }

    @Override
    public void addOption(SurveyOption o) {
        surveyDao.saveOption(o);
    }

    @Override
    public List<SurveyOption> getOptions(int id) {
        return surveyDao.findOptionsByQuestion(id);
    }

    @Override
    public void submitResponse(SurveyResponse r) {
        surveyDao.saveResponse(r);
    }

    @Override
    public List<SurveyResponse> getResponses(int id) {
        return surveyDao.findResponsesBySurvey(id);
    }

    @Override
    public List<Survey> getSurveysByTeacherCourses(int id) {
        return surveyDao.findSurveysByTeacherCourses(id);
    }
}
