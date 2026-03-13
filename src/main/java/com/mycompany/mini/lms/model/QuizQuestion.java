package com.mycompany.mini.lms.model;

import java.util.List;

public class QuizQuestion {
    private int id;
    private int levelId;
    private String questionText;
    private List<QuizOption> options;

    // --- Constructor ---
    public QuizQuestion(int id, int levelId, String questionText, List<QuizOption> options) {
        this.id = id;
        this.levelId = levelId;
        this.questionText = questionText;
        this.options = options;
    }
    
    // --- Getters ---
    public int getId() { return id; }
    public int getLevelId() { return levelId; }
    public String getQuestionText() { return questionText; }
    public List<QuizOption> getOptions() { return options; }
}