package com.example.model;

import javax.persistence.*;
import java.io.Serializable;

@Entity
@Table(name = "watchlist")
@IdClass(WatchlistItemId.class)
public class WatchlistItem implements Serializable {

    @Id
    @Column(name = "user_id")
    private Long userId;

    @Id
    @Column(name = "movie_id")
    private Long movieId;

    public WatchlistItem() {
    }

    public WatchlistItem(Long userId, Long movieId) {
        this.userId = userId;
        this.movieId = movieId;
    }

    public Long getUserId() {
        return userId;
    }

    public void setUserId(Long userId) {
        this.userId = userId;
    }

    public Long getMovieId() {
        return movieId;
    }

    public void setMovieId(Long movieId) {
        this.movieId = movieId;
    }
}