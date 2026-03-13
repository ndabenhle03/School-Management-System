package com.mycompany.mini.lms.service;

import com.mycompany.mini.lms.model.User;
import com.mycompany.mini.lms.util.PasswordUtil;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;
import java.util.logging.Level;
import java.util.logging.Logger;

@Stateless
public class UserService {

    @PersistenceContext(unitName = "MiniLMS_PU")
    private EntityManager em;

    private static final Logger LOGGER = Logger.getLogger(UserService.class.getName());

    /**
     * Creates a new user in the database.
     * Throws exception if the student number already exists or mandatory fields are missing.
     */
    public void createUser(User user) {
        try {
            // Validate mandatory fields
            if (user.getUserId() == null || user.getUserId().isEmpty()) {
                throw new IllegalArgumentException("Student number cannot be null or empty.");
            }
            if (user.getFirstName() == null || user.getFirstName().isEmpty()) {
                throw new IllegalArgumentException("First name cannot be null or empty.");
            }
            if (user.getLastName() == null || user.getLastName().isEmpty()) {
                throw new IllegalArgumentException("Last name cannot be null or empty.");
            }
            if (user.getPasswordHash() == null || user.getPasswordHash().isEmpty()) {
                throw new IllegalArgumentException("Password cannot be null or empty.");
            }
            if (user.getRole() == null || user.getRole().isEmpty()) {
                user.setRole("STUDENT"); // Default role
            }

            // Persist user
            em.persist(user);

            // Force database execution immediately to catch constraint violations
            em.flush();

            LOGGER.log(Level.INFO, "User {0} created successfully.", user.getUserId());

        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Error creating user: " + e.getMessage(), e);
            throw e; // Ensure transaction rollback
        }
    }

    /**
     * Finds a user by their student number.
     */
    public User findUserById(String studentNumber) {
        return em.find(User.class, studentNumber);
    }

    /**
     * Validates user credentials by checking password hash.
     */
    public User validateUser(String studentNumber, String plainPassword) {
        TypedQuery<User> query = em.createQuery(
                "SELECT u FROM User u WHERE u.userId = :studentNumber", User.class);
        query.setParameter("studentNumber", studentNumber);

        try {
            User user = query.getSingleResult();
            if (user != null && PasswordUtil.checkPassword(plainPassword, user.getPasswordHash())) {
                return user;
            }
        } catch (NoResultException e) {
            LOGGER.log(Level.INFO, "No user found with student number: {0}", studentNumber);
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Error validating user: " + e.getMessage(), e);
        }
        return null; // Return null if user not found or password mismatch
    }
}
