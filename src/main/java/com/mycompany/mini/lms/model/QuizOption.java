package com.mycompany.mini.lms.model;

public class QuizOption {
    private int id;
    private int questionId;
    private String optionText;
    private boolean isCorrect;

    // --- Constructor ---
    public QuizOption(int id, int questionId, String optionText, boolean isCorrect) {
        this.id = id;
        this.questionId = questionId;
        this.optionText = optionText;
        this.isCorrect = isCorrect;
    }

    // --- Getters ---
    public int getId() { return id; }
    public int getQuestionId() { return questionId; }
    public String getOptionText() { return optionText; }
    public boolean isCorrect() { return isCorrect; }
}