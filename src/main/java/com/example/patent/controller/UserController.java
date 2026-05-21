package com.example.patent.controller;

import com.example.patent.entity.Invention;
import com.example.patent.entity.UserEntity;
import com.example.patent.repository.InventionRepository;
import com.example.patent.repository.UserRepository;
import com.example.patent.util.SessionAuth;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.Date;

@Controller
public class UserController {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private InventionRepository inventionRepository;

    @GetMapping("/user")
    public String userPage(HttpSession session, Model model) {
        if (!SessionAuth.isLoggedIn(session) || SessionAuth.isAdmin(session)) {
            return "redirect:/";
        }

        UserEntity user = SessionAuth.getUser(session, userRepository);
        if (user == null || user.getInventor() == null) {
            return "redirect:/";
        }

        model.addAttribute("inventor", user.getInventor());
        model.addAttribute("inventions", inventionRepository.findByInventorId(user.getInventor().getId()));
        return "user";
    }

    @PostMapping("/user/inventions/add")
    public String addInvention(
            @RequestParam String name,
            @RequestParam String status,
            HttpSession session
    ) {
        UserEntity user = requireUser(session);
        if (user == null) {
            return "redirect:/";
        }

        Invention invention = new Invention();
        invention.setName(name);
        invention.setStatus(status);
        invention.setCreatedDate(new Date());
        invention.setInventor(user.getInventor());
        inventionRepository.save(invention);

        return "redirect:/user";
    }

    @GetMapping("/user/inventions/edit/{id}")
    public String editInventionForm(@PathVariable Integer id, HttpSession session, Model model) {
        UserEntity user = requireUser(session);
        if (user == null) {
            return "redirect:/";
        }

        Invention invention = inventionRepository.findById(id).orElse(null);
        if (invention == null || !belongsToUser(invention, user)) {
            return "redirect:/user";
        }

        model.addAttribute("invention", invention);
        return "user-invention-edit";
    }

    @PostMapping("/user/inventions/update")
    public String updateInvention(
            @RequestParam Integer id,
            @RequestParam String name,
            @RequestParam String status,
            HttpSession session
    ) {
        UserEntity user = requireUser(session);
        if (user == null) {
            return "redirect:/";
        }

        Invention invention = inventionRepository.findById(id).orElse(null);
        if (invention == null || !belongsToUser(invention, user)) {
            return "redirect:/user";
        }

        invention.setName(name);
        invention.setStatus(status);
        inventionRepository.save(invention);

        return "redirect:/user";
    }

    @PostMapping("/user/inventions/delete")
    public String deleteInvention(@RequestParam Integer id, HttpSession session) {
        UserEntity user = requireUser(session);
        if (user == null) {
            return "redirect:/";
        }

        Invention invention = inventionRepository.findById(id).orElse(null);
        if (invention != null && belongsToUser(invention, user)) {
            inventionRepository.deleteById(id);
        }
        return "redirect:/user";
    }

    private UserEntity requireUser(HttpSession session) {
        if (!SessionAuth.isLoggedIn(session) || SessionAuth.isAdmin(session)) {
            return null;
        }
        return SessionAuth.getUser(session, userRepository);
    }

    private boolean belongsToUser(Invention invention, UserEntity user) {
        return user.getInventor() != null
                && invention.getInventor() != null
                && invention.getInventor().getId().equals(user.getInventor().getId());
    }
}
