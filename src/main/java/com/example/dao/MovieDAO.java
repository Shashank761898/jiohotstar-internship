package com.example.dao;

import com.example.model.Movie;
import com.example.util.EMFUtil;

import javax.persistence.EntityManager;
import javax.persistence.EntityTransaction;
import javax.persistence.TypedQuery;
import java.util.List;

public class MovieDAO {
    public void create(Movie movie) {
        EntityManager em = EMFUtil.getEntityManagerFactory().createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.persist(movie);
            tx.commit();
        } finally {
            if (tx.isActive()) tx.rollback();
            em.close();
        }
    }

    public void update(Movie movie) {
        EntityManager em = EMFUtil.getEntityManagerFactory().createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.merge(movie);
            tx.commit();
        } finally {
            if (tx.isActive()) tx.rollback();
            em.close();
        }
    }

    public void delete(Long movieId) {
        EntityManager em = EMFUtil.getEntityManagerFactory().createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Movie movie = em.find(Movie.class, movieId);
            if (movie != null) {
                em.remove(movie);
            }
            tx.commit();
        } finally {
            if (tx.isActive()) tx.rollback();
            em.close();
        }
    }

    public Movie findById(Long id) {
        EntityManager em = EMFUtil.getEntityManagerFactory().createEntityManager();
        try {
            return em.find(Movie.class, id);
        } finally {
            em.close();
        }
    }

    public List<Movie> listAll(int offset, int limit) {
        EntityManager em = EMFUtil.getEntityManagerFactory().createEntityManager();
        try {
            TypedQuery<Movie> query = em.createQuery("SELECT m FROM Movie m ORDER BY m.id", Movie.class);
            query.setFirstResult(offset);
            query.setMaxResults(limit);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    public List<Movie> search(String keyword, int offset, int limit) {
        EntityManager em = EMFUtil.getEntityManagerFactory().createEntityManager();
        try {
            TypedQuery<Movie> query = em.createQuery(
                "SELECT m FROM Movie m WHERE LOWER(m.title) LIKE :kw OR LOWER(m.description) LIKE :kw ORDER BY m.title",
                Movie.class);
            query.setParameter("kw", "%" + keyword.toLowerCase() + "%");
            query.setFirstResult(offset);
            query.setMaxResults(limit);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    public long countAll() {
        EntityManager em = EMFUtil.getEntityManagerFactory().createEntityManager();
        try {
            return em.createQuery("SELECT COUNT(m) FROM Movie m", Long.class).getSingleResult();
        } finally {
            em.close();
        }
    }
}
