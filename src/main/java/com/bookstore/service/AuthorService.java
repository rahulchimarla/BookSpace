
package com.bookstore.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.bookstore.dao.AuthorDao;
import com.bookstore.model.Author;

@Service
public class AuthorService {

    private final AuthorDao authorDAO;

    @Autowired
    public AuthorService(AuthorDao authorDAO) {
        this.authorDAO = authorDAO;
    }

    // 1. Add a new author
    @Transactional
    public boolean addAuthor(Author author) {
        validateAuthor(author);

        int result = authorDAO.saveAuthor(author);
        return result > 0;
    }

    // 2. Get all authors
    public List<Author> getAllAuthors() {
        return authorDAO.getAllAuthors();
    }

    // 3. Get author by ID
    public Author getAuthorById(int authorId) {
        if (authorId <= 0) {
            throw new IllegalArgumentException("Invalid author ID");
        }

        return authorDAO.getAuthorById(authorId);
    }

    // 4. Update author
    @Transactional
    public boolean updateAuthor(Author author) {
        if (author == null || author.getAuthorId() <= 0) {
            throw new IllegalArgumentException("Invalid author ID");
        }

        validateAuthor(author);

        int result = authorDAO.updateAuthor(author);
        return result > 0;
    }

    // 5. Delete author
    @Transactional
    public boolean deleteAuthor(int authorId) {
        if (authorId <= 0) {
            throw new IllegalArgumentException("Invalid author ID");
        }

        int result = authorDAO.deleteAuthor(authorId);
        return result > 0;
    }

    // 6. Validate author details
    private void validateAuthor(Author author) {
        if (author == null) {
            throw new IllegalArgumentException("Author cannot be empty");
        }

        if (author.getAuthorName() == null
                || author.getAuthorName().trim().isEmpty()) {
            throw new IllegalArgumentException("Author name cannot be empty");
        }

        if (author.getAuthorName().trim().length() > 150) {
            throw new IllegalArgumentException(
                    "Author name cannot exceed 150 characters");
        }
    }
}