package com.moviewebsite.model;

// Represents a movie and stores its information.
public class Movie {

    private int id;
    private String title;
    private int releaseYear;
    private String genre;
    private String description;
    private String director;

    // Constructor used to initialize a movie object.
    public Movie(int id, String title, int releaseYear,
            String genre, String description, String director) {

        this.id = id;
        this.title = title;
        this.releaseYear = releaseYear;
        this.genre = genre;
        this.description = description;
        this.director = director;
    }

    // Getter methods used to access the movie's information.

    public int getId() {
        return id;
    }

    public String getTitle() {
        return title;
    }

    public int getReleaseYear() {
        return releaseYear;
    }

    public String getGenre() {
        return genre;
    }

    public String getDescription() {
        return description;
    }

    public String getDirector() {
        return director;
    }

}