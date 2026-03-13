package com.mycompany.mini.lms.model;

import java.time.LocalDateTime;

public class QuizAttempt {
    private int id;
    private long studentId; // <-- CHANGED FROM int TO long
    private QuizLevel level;
    private int score; // e.g., 80
    private int totalQuestions; // e.g., 10
    private LocalDateTime completedOn;

    // --- Constructor ---
    // v-- CHANGED FROM int TO long
    public QuizAttempt(int id, long studentId, QuizLevel level, int score, int totalQuestions, LocalDateTime completedOn) {
        this.id = id;
        this.studentId = studentId;
        this.level = level;
        this.score = score;
        this.totalQuestions = totalQuestions;
        this.completedOn = completedOn;
    }

    // --- Getters ---
    public int getId() { return id; }
    public long getStudentId() { return studentId; } // <-- CHANGED FROM int TO long
    public QuizLevel getLevel() { return level; }
    public int getScore() { return score; }
    public int getTotalQuestions() { return totalQuestions; }
    public LocalDateTime getCompletedOn() { return completedOn; }
}