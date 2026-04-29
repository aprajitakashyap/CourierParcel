package com.courier.user.controller;

import com.courier.user.dto.UserResponse;
import com.courier.user.service.UserService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Slf4j
@RestController
@RequestMapping("/api/users")
@RequiredArgsConstructor
public class UserController {

    private final UserService userService;

    @GetMapping("/{userId}")
    public ResponseEntity<UserResponse> getUser(@PathVariable Long userId) {
        log.info("Get user endpoint called for ID: {}", userId);
        UserResponse response = userService.getUserById(userId);
        return ResponseEntity.ok(response);
    }

    @PutMapping("/{userId}")
    public ResponseEntity<UserResponse> updateUser(
            @PathVariable Long userId,
            @RequestBody UserResponse updateRequest) {
        log.info("Update user endpoint called for ID: {}", userId);
        UserResponse response = userService.updateUser(userId, updateRequest);
        return ResponseEntity.ok(response);
    }

    @DeleteMapping("/{userId}")
    public ResponseEntity<Void> deleteUser(@PathVariable Long userId) {
        log.info("Delete user endpoint called for ID: {}", userId);
        userService.deleteUser(userId);
        return ResponseEntity.noContent().build();
    }

    @GetMapping("/agents/all")
    public ResponseEntity<List<UserResponse>> getAllAgents() {
        log.info("Get all agents endpoint called");
        List<UserResponse> response = userService.getAllAgents();
        return ResponseEntity.ok(response);
    }

    @GetMapping("/all")
    public ResponseEntity<List<UserResponse>> getAllUsers() {
        log.info("Get all users endpoint called");
        List<UserResponse> response = userService.getAllUsers();
        return ResponseEntity.ok(response);
    }

}
