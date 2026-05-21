package com.example.patent.controller;

import com.example.patent.entity.Invention;
import com.example.patent.entity.Inventor;
import com.example.patent.entity.UserEntity;
import com.example.patent.repository.InventionRepository;
import com.example.patent.repository.InventorRepository;
import com.example.patent.repository.UserRepository;
import com.example.patent.util.SessionAuth;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class AdminController {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private InventionRepository inventionRepository;

    @Autowired
    private InventorRepository inventorRepository;

    @GetMapping("/admin")
    public String adminPage(HttpSession session, Model model) {

        if (!SessionAuth.isAdmin(session)) {
            return "redirect:/";
        }

        model.addAttribute("users", userRepository.findByDeletedFalse());
        model.addAttribute("inventions", inventionRepository.findAll());

        return "admin";
    }

    @GetMapping("/admin/users/edit/{id}")
    public String editUserForm(
            @PathVariable Integer id,
            HttpSession session,
            Model model
    ) {

        if (!SessionAuth.isAdmin(session)) {
            return "redirect:/";
        }

        UserEntity user = userRepository.findById(id).orElse(null);

        if (user == null || Boolean.TRUE.equals(user.getDeleted())) {
            return "redirect:/admin";
        }

        model.addAttribute("user", user);

        return "admin-user-edit";
    }

    @PostMapping("/admin/users/update")
    public String updateUser(
            @RequestParam Integer id,
            @RequestParam String login,
            @RequestParam String password,
            @RequestParam String role,
            @RequestParam String firstName,
            @RequestParam String lastName,
            @RequestParam String phone,
            HttpSession session
    ) {

        if (!SessionAuth.isAdmin(session)) {
            return "redirect:/";
        }

        UserEntity user = userRepository.findById(id).orElse(null);

        if (user == null || Boolean.TRUE.equals(user.getDeleted())) {
            return "redirect:/admin";
        }

        user.setLogin(login);
        user.setPassword(password);
        user.setRole(role);

        Inventor inventor = user.getInventor();

        if (inventor != null) {
            inventor.setFirstName(firstName);
            inventor.setLastName(lastName);
            inventor.setPhone(phone);

            inventorRepository.save(inventor);
        }

        userRepository.save(user);

        return "redirect:/admin";
    }

    @PostMapping("/admin/users/delete")
    public String softDeleteUser(
            @RequestParam Integer id,
            HttpSession session
    ) {

        if (!SessionAuth.isAdmin(session)) {
            return "redirect:/";
        }

        UserEntity user = userRepository.findById(id).orElse(null);

        if (user != null && !Boolean.TRUE.equals(user.getDeleted())) {
            user.setDeleted(true);
            userRepository.save(user);
        }

        return "redirect:/admin";
    }

    @GetMapping("/admin/inventions/edit/{id}")
    public String editInventionForm(
            @PathVariable Integer id,
            HttpSession session,
            Model model
    ) {

        if (!SessionAuth.isAdmin(session)) {
            return "redirect:/";
        }

        Invention invention = inventionRepository.findById(id).orElse(null);

        if (invention == null) {
            return "redirect:/admin";
        }

        model.addAttribute("invention", invention);
        model.addAttribute("inventors", inventorRepository.findAll());

        return "admin-invention-edit";
    }

    @PostMapping("/admin/inventions/update")
    public String updateInvention(
            @RequestParam Integer id,
            @RequestParam String name,
            @RequestParam String status,
            @RequestParam Integer inventorId,
            HttpSession session
    ) {

        if (!SessionAuth.isAdmin(session)) {
            return "redirect:/";
        }

        Invention invention = inventionRepository.findById(id).orElse(null);

        Inventor inventor = inventorRepository.findById(inventorId).orElse(null);

        if (invention == null || inventor == null) {
            return "redirect:/admin";
        }

        invention.setName(name);
        invention.setStatus(status);
        invention.setInventor(inventor);

        inventionRepository.save(invention);

        return "redirect:/admin";
    }

    @PostMapping("/admin/inventions/delete")
    public String deleteInvention(
            @RequestParam Integer id,
            HttpSession session
    ) {

        if (!SessionAuth.isAdmin(session)) {
            return "redirect:/";
        }

        inventionRepository.deleteById(id);

        return "redirect:/admin";
    }
}