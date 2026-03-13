package com.mycompany.mini.lms.model;

public class QuizSubject {
    private int id;
    private String name;
    private String description;

    // --- Constructor ---
    public QuizSubject(int id, String name, String description) {
        this.id = id;
        this.name = name;
        this.description = description;
    }

    // --- Getters ---
    public int getId() { return id; }
    public String getName() { return name; }
    public String getDescription() { return description; }
}