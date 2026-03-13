package com.mycompany.mini.lms.model;

public class QuizLevel {
    private int id;
    private int subjectId;
    private int levelNumber; // e.g., 1, 2, 3
    private String title;

    // --- Constructor ---
    public QuizLevel(int id, int subjectId, int levelNumber, String title) {
        this.id = id;
        this.subjectId = subjectId;
        this.levelNumber = levelNumber;
        this.title = title;
    }

    // --- Getters ---
    public int getId() { return id; }
    public int getSubjectId() { return subjectId; }
    public int getLevelNumber() { return levelNumber; }
    public String getTitle() { return title; }
}