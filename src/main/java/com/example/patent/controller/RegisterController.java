package com.example.patent.controller;

import com.example.patent.entity.Inventor;
import com.example.patent.entity.UserEntity;
import com.example.patent.repository.InventorRepository;
import com.example.patent.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class RegisterController {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private InventorRepository inventorRepository;

    @GetMapping("/register")
    public String registerPage() {
        return "register";
    }

    @PostMapping("/register")
    public String register(
            @RequestParam String login,
            @RequestParam String password,
            @RequestParam String firstName,
            @RequestParam String lastName,
            @RequestParam String phone
    ) {
        Inventor inventor = new Inventor();
        inventor.setFirstName(firstName);
        inventor.setLastName(lastName);
        inventor.setPhone(phone);
        inventorRepository.save(inventor);

        UserEntity user = new UserEntity();
        user.setLogin(login);
        user.setPassword(password);
        user.setRole("USER");
        user.setDeleted(false);
        user.setInventor(inventor);
        userRepository.save(user);

        return "redirect:/";
    }
}
