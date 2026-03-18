package com.evaluation.courseevaluationsystemapp.dao;

import com.evaluation.courseevaluationsystemapp.model.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public class SurveyDaoImpl implements SurveyDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    private Survey mapSurvey(java.sql.ResultSet rs) throws java.sql.SQLException {
        Survey s = new Survey();
        s.setId(rs.getInt("id"));
        s.setTitle(rs.getString("title"));
        s.setDescription(rs.getString("description"));
        s.setCourseId(rs.getInt("course_id"));
        s.setCreatedBy(rs.getInt("created_by"));
        s.setAccessType(rs.getString("access_type"));
        s.setStatus(rs.getString("status"));
        return s;
    }

    @Override
    public void saveSurvey(Survey s) {
        jdbcTemplate.update(
                "INSERT INTO surveys (title,description,course_id,created_by,access_type,status) VALUES (?,?,?,?,?,?)",
                s.getTitle(), s.getDescription(), s.getCourseId(), s.getCreatedBy(), s.getAccessType(), s.getStatus());
    }

    @Override
    public Survey findSurveyById(int id) {
        List<Survey> list = jdbcTemplate.query("SELECT * FROM surveys WHERE id=?",
                (rs, rn) -> mapSurvey(rs), id);
        return list.isEmpty() ? null : list.get(0);
    }

    @Override
    public List<Survey> findAllSurveys() {
        return jdbcTemplate.query("SELECT * FROM surveys", (rs, rn) -> mapSurvey(rs));
    }

    @Override
    public List<Survey> findSurveysByCreator(int userId) {
        return jdbcTemplate.query("SELECT * FROM surveys WHERE created_by=?",
                (rs, rn) -> mapSurvey(rs), userId);
    }

    @Override
    public void updateSurvey(Survey s) {
        jdbcTemplate.update("UPDATE surveys SET title=?,description=?,course_id=?,access_type=?,status=? WHERE id=?",
                s.getTitle(), s.getDescription(), s.getCourseId(), s.getAccessType(), s.getStatus(), s.getId());
    }

    @Override
    public void deleteSurvey(int id) {
        jdbcTemplate.update("DELETE FROM surveys WHERE id=?", id);
    }

    @Override
    public void saveQuestion(SurveyQuestion q) {
        jdbcTemplate.update("INSERT INTO survey_questions (survey_id,question_text,order_num) VALUES (?,?,?)",
                q.getSurveyId(), q.getQuestionText(), q.getOrderNum());
    }

    @Override
    public List<SurveyQuestion> findQuestionsBySurvey(int surveyId) {
        return jdbcTemplate.query("SELECT * FROM survey_questions WHERE survey_id=? ORDER BY order_num",
                (rs, rn) -> {
                    SurveyQuestion q = new SurveyQuestion();
                    q.setId(rs.getInt("id"));
                    q.setSurveyId(rs.getInt("survey_id"));
                    q.setQuestionText(rs.getString("question_text"));
                    q.setOrderNum(rs.getInt("order_num"));
                    return q;
                }, surveyId);
    }

    @Override
    public void deleteQuestion(int id) {
        jdbcTemplate.update("DELETE FROM survey_questions WHERE id=?", id);
    }

    @Override
    public void saveOption(SurveyOption o) {
        jdbcTemplate.update("INSERT INTO survey_options (question_id,option_text) VALUES (?,?)",
                o.getQuestionId(), o.getOptionText());
    }

    @Override
    public List<SurveyOption> findOptionsByQuestion(int questionId) {
        return jdbcTemplate.query("SELECT * FROM survey_options WHERE question_id=?",
                (rs, rn) -> {
                    SurveyOption o = new SurveyOption();
                    o.setId(rs.getInt("id"));
                    o.setQuestionId(rs.getInt("question_id"));
                    o.setOptionText(rs.getString("option_text"));
                    return o;
                }, questionId);
    }

    @Override
    public void saveResponse(SurveyResponse r) {
        jdbcTemplate.update(
                "INSERT INTO survey_responses (survey_id,question_id,option_id,respondent_email,user_id) VALUES (?,?,?,?,?)",
                r.getSurveyId(), r.getQuestionId(), r.getOptionId(), r.getRespondentEmail(), r.getUserId());
    }

    @Override
    public List<SurveyResponse> findResponsesBySurvey(int surveyId) {
        return jdbcTemplate.query("SELECT * FROM survey_responses WHERE survey_id=?",
                (rs, rn) -> {
                    SurveyResponse r = new SurveyResponse();
                    r.setId(rs.getInt("id"));
                    r.setSurveyId(rs.getInt("survey_id"));
                    r.setQuestionId(rs.getInt("question_id"));
                    r.setOptionId(rs.getInt("option_id"));
                    r.setRespondentEmail(rs.getString("respondent_email"));
                    r.setUserId(rs.getInt("user_id"));
                    return r;
                }, surveyId);
    }

    @Override
    public List<Survey> findSurveysByTeacherCourses(int teacherId) {
        String sql = "SELECT s.* FROM surveys s JOIN teacher_courses tc ON s.course_id = tc.course_id WHERE tc.teacher_id=?";
        return jdbcTemplate.query(sql, (rs, rn) -> mapSurvey(rs), teacherId);
    }
}
