package com.mycompany.mini.lms.model;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.JoinColumn;
import java.io.Serializable;
import java.time.LocalDateTime;

@Entity
public class Submission implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "assignment_id")
    private Assignment assignment;

    @ManyToOne
    @JoinColumn(name = "student_userid")
    private User student;
    
    private LocalDateTime submissionTime;
    private Double score; // e.g., 85.5
    private String feedback;

    private String fileName; // Original filename
    private String filePath; // Absolute file path for download

    // Constructors
    public Submission() {}

    public Submission(Assignment assignment, User student, String fileName, String filePath) {
        this.assignment = assignment;
        this.student = student;
        this.fileName = fileName;
        this.filePath = filePath;
        this.submissionTime = LocalDateTime.now();
    }

    // --- Getters and Setters ---
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Assignment getAssignment() { return assignment; }
    public void setAssignment(Assignment assignment) { this.assignment = assignment; }

    public User getStudent() { return student; }
    public void setStudent(User student) { this.student = student; }

    public LocalDateTime getSubmissionTime() { return submissionTime; }
    public void setSubmissionTime(LocalDateTime submissionTime) { this.submissionTime = submissionTime; }

    public Double getScore() { return score; }
    public void setScore(Double score) { this.score = score; }

    public String getFeedback() { return feedback; }
    public void setFeedback(String feedback) { this.feedback = feedback; }

    public String getFileName() { return fileName; }
    public void setFileName(String fileName) { this.fileName = fileName; }

    public String getFilePath() { return filePath; }
    public void setFilePath(String filePath) { this.filePath = filePath; }
    
    // Convenience methods
    public boolean isGraded() {
        return score != null;
    }
    
    public String getStatus() {
        return isGraded() ? "Graded" : "Pending";
    }
    
    @Override
    public String toString() {
        return "Submission{" +
                "id=" + id +
                ", assignment=" + (assignment != null ? assignment.getTitle() : "null") +
                ", student=" + (student != null ? student.getUserId() : "null") +
                ", submissionTime=" + submissionTime +
                ", score=" + score +
                ", fileName='" + fileName + '\'' +
                '}';
    }
}