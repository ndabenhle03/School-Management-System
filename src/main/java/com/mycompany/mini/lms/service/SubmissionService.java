package com.mycompany.mini.lms.service;

import com.mycompany.mini.lms.model.Assignment;
import com.mycompany.mini.lms.model.Submission;
import com.mycompany.mini.lms.model.User;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.time.LocalDateTime;
import java.util.List;

@Stateless
public class SubmissionService {

    @PersistenceContext(unitName = "MiniLMS_PU")
    private EntityManager em;

    public Submission findSubmissionById(Long id) {
        return em.find(Submission.class, id);
    }

    public List<Submission> findSubmissionsForStudent(String userId) {
        return em.createQuery(
            "SELECT s FROM Submission s " +
            "LEFT JOIN FETCH s.assignment " +
            "LEFT JOIN FETCH s.student " +
            "WHERE s.student.userId = :userId " +  // Use the field name from User entity, not column name
            "ORDER BY s.submissionTime DESC", Submission.class)
            .setParameter("userId", userId)
            .getResultList();
    }
    
    public List<Submission> findSubmissionsForAssignment(Long assignmentId) {
        return em.createQuery(
            "SELECT s FROM Submission s " +
            "LEFT JOIN FETCH s.student " +
            "WHERE s.assignment.id = :assignmentId " +
            "ORDER BY s.submissionTime DESC", Submission.class)
            .setParameter("assignmentId", assignmentId)
            .getResultList();
    }
    
    public void createSubmission(Long assignmentId, String studentId, String fileName, String filePath) {
        Assignment assignment = em.find(Assignment.class, assignmentId);
        User student = em.find(User.class, studentId);
        
        if(assignment != null && student != null) {
            Submission submission = new Submission();
            submission.setAssignment(assignment);
            submission.setStudent(student);
            submission.setFileName(fileName);
            submission.setFilePath(filePath);
            submission.setSubmissionTime(LocalDateTime.now());
            em.persist(submission);
        }
    }
    
    public void updateSubmission(Submission submission) {
        em.merge(submission);
    }
    
    public void gradeSubmission(Long submissionId, Double score, String feedback) {
        Submission submission = em.find(Submission.class, submissionId);
        if (submission != null) {
            submission.setScore(score);
            submission.setFeedback(feedback);
            em.merge(submission);
        }
    }

    public void updateScoreAndFeedback(long submissionId, double score, String feedback) {
        gradeSubmission(submissionId, score, feedback);
    }
}