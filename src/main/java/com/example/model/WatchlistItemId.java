package com.example.model;

import java.io.Serializable;
import java.util.Objects;

public class WatchlistItemId implements Serializable {

    private Long userId;
    private Long movieId;

    public WatchlistItemId() {
    }

    public WatchlistItemId(Long userId, Long movieId) {
        this.userId = userId;
        this.movieId = movieId;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof WatchlistItemId)) return false;
        WatchlistItemId that = (WatchlistItemId) o;
        return Objects.equals(userId, that.userId)
                && Objects.equals(movieId, that.movieId);
    }

    @Override
    public int hashCode() {
        return Objects.hash(userId, movieId);
    }
}