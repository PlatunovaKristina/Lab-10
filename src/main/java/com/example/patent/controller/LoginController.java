package com.example.patent.controller;

import com.example.patent.entity.UserEntity;
import com.example.patent.repository.UserRepository;
import com.example.patent.util.SessionAuth;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class LoginController {

    @Autowired
    private UserRepository userRepository;

    @GetMapping("/")
    public String loginPage(HttpSession session) {
        if (SessionAuth.isLoggedIn(session)) {
            return SessionAuth.isAdmin(session) ? "redirect:/admin" : "redirect:/user";
        }
        return "login";
    }

    @PostMapping("/login")
    public String login(
            @RequestParam String login,
            @RequestParam String password,
            Model model,
            HttpSession session
    ) {
        UserEntity user = userRepository.findByLoginAndPassword(login, password);

        if (user == null || Boolean.TRUE.equals(user.getDeleted())) {
            model.addAttribute("error", "Неверный логин или пароль");
            return "login";
        }

        if (user.getInventor() == null && !"ADMIN".equalsIgnoreCase(user.getRole())) {
            model.addAttribute("error", "У пользователя не привязан изобретатель");
            return "login";
        }

        SessionAuth.login(session, user);

        if ("ADMIN".equalsIgnoreCase(user.getRole())) {
            return "redirect:/admin";
        }
        return "redirect:/user";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        SessionAuth.logout(session);
        return "redirect:/";
    }
}
