package com.example.dao;

import com.example.model.WatchlistItem;
import com.example.util.EMFUtil;
import com.example.model.Movie;
import javax.persistence.EntityManager;
import javax.persistence.EntityTransaction;
import javax.persistence.TypedQuery;
import java.util.List;

public class WatchlistDAO {

    public void add(Long userId, Long movieId) {
        EntityManager em = EMFUtil.getEntityManagerFactory().createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            WatchlistItem item = new WatchlistItem();
            item.setUserId(userId);
            item.setMovieId(movieId);
            em.persist(item);
            tx.commit();
        } finally {
            if (tx.isActive()) tx.rollback();
            em.close();
        }
    }

    public void remove(Long userId, Long movieId) {
        EntityManager em = EMFUtil.getEntityManagerFactory().createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            WatchlistItem item = em.find(
                WatchlistItem.class,
                new com.example.model.WatchlistItemId(userId, movieId)
            );
            if (item != null) {
                em.remove(item);
            }
            tx.commit();
        } finally {
            if (tx.isActive()) tx.rollback();
            em.close();
        }
    }

    public List<Movie> listByUser(Long userId) {
        EntityManager em = EMFUtil.getEntityManagerFactory().createEntityManager();
        try {
            TypedQuery<Movie> query = em.createQuery(
                "SELECT m FROM Movie m, WatchlistItem w " +
                "WHERE m.id = w.movieId AND w.userId = :uid",
                Movie.class
            );
            query.setParameter("uid", userId);
            return query.getResultList();
        } finally {
            em.close();
        }
    }
}