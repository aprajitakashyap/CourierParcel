package com.courier.user.repository;

import com.courier.user.entity.User;


import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;
import java.util.List;

@Repository

public interface UserRepository extends JpaRepository<User, Long> {

    Optional<User> findByEmail(String email);

    Optional<User> findByEmailAndIsActiveTrue(String email);

    List<User> findByRole(User.UserRole role);

    List<User> findByRoleAndIsActiveTrue(User.UserRole role);

    Optional<User> findByIdAndIsActiveTrue(Long id);

    boolean existsByEmail(String email);


}
