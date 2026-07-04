package com.example.listener;

import com.example.dao.UserDAO;
import com.example.model.User;
import com.example.model.User.Role;

import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;

/**
 * Application initializer that ensures a default ADMIN account exists on first startup.
 */
@WebListener
public class AppInitializer implements ServletContextListener {
    @Override
    public void contextInitialized(ServletContextEvent sce) {
        UserDAO userDAO = new UserDAO();
        // Check if any admin exists
        boolean adminExists = userDAO.listAll().stream()
                .anyMatch(u -> u.getRole() == Role.ADMIN);
        if (!adminExists) {
            User admin = new User();
            admin.setUsername("admin");
            admin.setEmail("admin@hotstar.com");
            admin.setRole(Role.ADMIN);
            // default password "admin123"
            userDAO.create(admin, "admin123");
            System.out.println("[AppInitializer] Created default admin user (admin/admin123)");
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        // No cleanup needed
    }
}
