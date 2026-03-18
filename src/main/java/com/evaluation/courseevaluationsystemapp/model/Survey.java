package com.evaluation.courseevaluationsystemapp.model;

public class Survey {
    private int id;
    private String title;
    private String description;
    private int courseId;
    private int createdBy;
    private String accessType; // AUTHENTICATED, GUEST
    private String status; // DRAFT, PUBLISHED, CLOSED

    public Survey() {}
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public int getCourseId() { return courseId; }
    public void setCourseId(int courseId) { this.courseId = courseId; }
    public int getCreatedBy() { return createdBy; }
    public void setCreatedBy(int createdBy) { this.createdBy = createdBy; }
    public String getAccessType() { return accessType; }
    public void setAccessType(String accessType) { this.accessType = accessType; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
