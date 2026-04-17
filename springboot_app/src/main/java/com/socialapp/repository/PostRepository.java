package com.socialapp.repository;

import com.socialapp.model.Post;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

@Repository
public interface PostRepository extends JpaRepository<Post, String> {

    // Feed: posts from users the current user follows
    @Query("""
        SELECT p FROM Post p
        WHERE p.author.id IN (
            SELECT f.id FROM User u JOIN u.following f WHERE u.id = :userId
        )
        ORDER BY p.createdAt DESC
    """)
    Page<Post> findFeedForUser(String userId, Pageable pageable);

    // Posts by a specific user (profile view)
    Page<Post> findByAuthorIdOrderByCreatedAtDesc(String authorId, Pageable pageable);
}
