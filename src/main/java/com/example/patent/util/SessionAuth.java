package com.example.patent.util;

import com.example.patent.entity.UserEntity;
import com.example.patent.repository.UserRepository;
import jakarta.servlet.http.HttpSession;

public final class SessionAuth {

    public static final String USER_ID = "userId";
    public static final String USER_ROLE = "userRole";

    private SessionAuth() {
    }

    public static UserEntity getUser(HttpSession session, UserRepository userRepository) {
        Integer userId = (Integer) session.getAttribute(USER_ID);
        if (userId == null) {
            return null;
        }
        return userRepository.findById(userId).orElse(null);
    }

    public static boolean isAdmin(HttpSession session) {
        return "ADMIN".equals(session.getAttribute(USER_ROLE));
    }

    public static boolean isLoggedIn(HttpSession session) {
        return session.getAttribute(USER_ID) != null;
    }

    public static void login(HttpSession session, UserEntity user) {
        session.setAttribute(USER_ID, user.getId());
        session.setAttribute(USER_ROLE, user.getRole());
    }

    public static void logout(HttpSession session) {
        session.invalidate();
    }
}
