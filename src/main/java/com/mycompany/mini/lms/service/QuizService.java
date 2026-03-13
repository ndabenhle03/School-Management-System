package com.mycompany.mini.lms.service;

import com.mycompany.mini.lms.model.*;
import jakarta.annotation.PostConstruct;
import jakarta.enterprise.context.ApplicationScoped;
import java.time.LocalDateTime;
import java.util.*;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.stream.Collectors;

@ApplicationScoped
public class QuizService {

    private List<QuizSubject> subjects = new ArrayList<>();
    private List<QuizLevel> levels = new ArrayList<>();
    private List<QuizQuestion> questions = new ArrayList<>();
    private Map<Long, List<QuizAttempt>> attemptsByStudent = new ConcurrentHashMap<>();
    
    private AtomicInteger attemptIdCounter = new AtomicInteger(1);
    private AtomicInteger qIdCounter = new AtomicInteger(1);
    private AtomicInteger optIdCounter = new AtomicInteger(1);

    @PostConstruct
    public void init() {
        // --- MATHEMATICS (CAPS Paper 1 & 2) ---
        int mathId = 1;
        addSubject(mathId, "Mathematics", "Complete CAPS Syllabus: Algebra, Calculus, and Geometry.");
        addLevel(mathId, 1, "Quadratic Equations & Inequalities");
        addLevel(mathId, 2, "Number Patterns & Sequences");
        addLevel(mathId, 3, "Functions & Inverses");
        addLevel(mathId, 4, "Differential Calculus");
        addLevel(mathId, 5, "Euclidean Geometry (Theorems)");
        addLevel(mathId, 6, "Trigonometry: Double Angles");

        // --- PHYSICAL SCIENCES (Physics & Chemistry) ---
        int physId = 2;
        addSubject(physId, "Physical Sciences", "Exam preparation for Physics (P1) and Chemistry (P2).");
        addLevel(physId, 1, "Newton’s Laws of Motion");
        addLevel(physId, 2, "Vertical Projectile Motion");
        addLevel(physId, 3, "Work, Energy & Power");
        addLevel(physId, 4, "Organic Molecules & Reactions");
        addLevel(physId, 5, "Chemical Equilibrium (Kc)");

        // --- LIFE SCIENCES ---
        int lifeId = 3;
        addSubject(lifeId, "Life Sciences", "Study of DNA, Genetics, and Evolution.");
        addLevel(lifeId, 1, "DNA: Code of Life");
        addLevel(lifeId, 2, "Meiosis & Variation");
        addLevel(lifeId, 3, "Genetics & Inheritance");

        // --- ACCOUNTING ---
        int accId = 4;
        addSubject(accId, "Accounting", "Financial Statements and Analysis for Companies.");
        addLevel(accId, 1, "Company Financial Statements");
        addLevel(accId, 2, "Cash Flow Statements");
        addLevel(accId, 3, "Cost Accounting & Manufacturing");

        // LOAD AUTHENTIC DATA EXAMPLES
        loadRealExamQuestions();
    }

    private void loadRealExamQuestions() {
        // Mathematics Level 1: Algebra
        int mathLvl1 = 1001;
        createQuestion(mathLvl1, "Solve for x: x(x – 1) = 20", "x = 5 or x = -4", "x = -5 or x = 4", "x = 5 only", 1);
        createQuestion(mathLvl1, "Given f(x) = 2x + 4. What is the inverse f⁻¹(x)?", "y = x/2 - 2", "y = 2x - 4", "y = x/2 + 2", 1);

        // Physics Level 1: Newton
        int physLvl1 = 2001;
        createQuestion(physLvl1, "Which law explains why a passenger moves forward when a car stops suddenly?", "Newton's 1st Law", "Newton's 2nd Law", "Newton's 3rd Law", 1);
        createQuestion(physLvl1, "An object moves at constant velocity. The net force (F_net) acting on it is:", "Zero", "Constant but non-zero", "Increasing", 1);
        
        // Life Sciences Level 1: DNA
        int lifeLvl1 = 3001;
        createQuestion(lifeLvl1, "Where does protein synthesis take place in a cell?", "Ribosomes", "Nucleus", "Mitochondria", 1);
    }

    private void addSubject(int id, String name, String desc) {
        subjects.add(new QuizSubject(id, name, desc));
    }

    private void addLevel(int subId, int num, String title) {
        levels.add(new QuizLevel(subId * 1000 + num, subId, num, title));
    }

    private void createQuestion(int lvlId, String text, String o1, String o2, String o3, int correct) {
        int qId = qIdCounter.getAndIncrement();
        List<QuizOption> opts = new ArrayList<>();
        opts.add(new QuizOption(optIdCounter.getAndIncrement(), qId, o1, correct == 1));
        opts.add(new QuizOption(optIdCounter.getAndIncrement(), qId, o2, correct == 2));
        opts.add(new QuizOption(optIdCounter.getAndIncrement(), qId, o3, correct == 3));
        questions.add(new QuizQuestion(qId, lvlId, text, opts));
    }

    public List<QuizSubject> getAllSubjects() { return subjects; }
    public QuizSubject getSubject(int id) { return subjects.stream().filter(s -> s.getId() == id).findFirst().orElse(null); }
    public List<QuizLevel> getLevelsForSubject(int id) { return levels.stream().filter(l -> l.getSubjectId() == id).collect(Collectors.toList()); }
    public QuizLevel getLevel(int id) { return levels.stream().filter(l -> l.getId() == id).findFirst().orElse(null); }
    public List<QuizQuestion> getQuestionsForLevel(int id) { return questions.stream().filter(q -> q.getLevelId() == id).collect(Collectors.toList()); }
    public List<QuizAttempt> getAttemptsForStudent(long id) { return attemptsByStudent.getOrDefault(id, new ArrayList<>()); }
    public List<QuizAttempt> getAllAttempts() { return attemptsByStudent.values().stream().flatMap(List::stream).collect(Collectors.toList()); }

    public QuizAttempt submitQuiz(int levelId, long studentId, Map<String, String[]> answers) {
        List<QuizQuestion> lvlQs = getQuestionsForLevel(levelId);
        int correct = 0;
        for (QuizQuestion q : lvlQs) {
            String ansKey = "q_" + q.getId();
            if (answers.containsKey(ansKey)) {
                int selectedId = Integer.parseInt(answers.get(ansKey)[0]);
                if (q.getOptions().stream().anyMatch(o -> o.getId() == selectedId && o.isCorrect())) correct++;
            }
        }
        int score = lvlQs.isEmpty() ? 0 : (int)((double)correct / lvlQs.size() * 100);
        QuizAttempt attempt = new QuizAttempt(attemptIdCounter.getAndIncrement(), studentId, getLevel(levelId), score, lvlQs.size(), LocalDateTime.now());
        attemptsByStudent.computeIfAbsent(studentId, k -> new ArrayList<>()).add(attempt);
        return attempt;
    }
}