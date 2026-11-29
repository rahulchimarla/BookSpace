package com.bookstore.model;

public class Author {

	private int authorId;
	private String authorName;
	private String biography;

	// Default Constructor
	public Author() {
		super();
	}

	// Parameterized Constructor
	public Author(int authorId, String authorName, String biography) {
		super();
		this.authorId = authorId;
		this.authorName = authorName;
		this.biography = biography;
	}

	// Getter and Setter for authorId
	public int getAuthorId() {
		return authorId;
	}

	public void setAuthorId(int authorId) {
		this.authorId = authorId;
	}

	// Getter and Setter for authorName
	public String getAuthorName() {
		return authorName;
	}

	public void setAuthorName(String authorName) {
		this.authorName = authorName;
	}

	// Getter and Setter for biography
	public String getBiography() {
		return biography;
	}

	public void setBiography(String biography) {
		this.biography = biography;
	}

}