package com.example.util;

import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;

public class EMFUtil {
    private static final EntityManagerFactory emf = Persistence.createEntityManagerFactory("hotstarPU");

    public static EntityManagerFactory getEntityManagerFactory() {
        return emf;
    }

    // Shutdown hook if needed
    public static void close() {
        if (emf.isOpen()) {
            emf.close();
        }
    }
}
