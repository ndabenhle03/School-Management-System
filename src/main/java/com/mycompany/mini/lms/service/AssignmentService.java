package com.mycompany.mini.lms.service;

import com.mycompany.mini.lms.model.Assignment;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.util.List;

@Stateless
public class AssignmentService {

    @PersistenceContext(unitName = "MiniLMS_PU")
    private EntityManager em;

    public void createAssignment(Assignment assignment) {
        em.persist(assignment);
    }

    public List<Assignment> findAllAssignments() {
        return em.createQuery(
            "SELECT DISTINCT a FROM Assignment a " +
            "LEFT JOIN FETCH a.submissions " +
            "ORDER BY a.dueDate ASC", Assignment.class)
            .getResultList();
    }
    
    public Assignment findAssignmentById(Long id) {
        return em.createQuery(
            "SELECT DISTINCT a FROM Assignment a " +
            "LEFT JOIN FETCH a.submissions " +
            "WHERE a.id = :id", Assignment.class)
            .setParameter("id", id)
            .getResultStream()
            .findFirst()
            .orElse(null);
    }
    
    public void updateAssignment(Assignment assignment) {
        em.merge(assignment);
    }
    
    public void deleteAssignment(Long id) {
        Assignment assignment = em.find(Assignment.class, id);
        if (assignment != null) {
            em.remove(assignment);
        }
    }
}