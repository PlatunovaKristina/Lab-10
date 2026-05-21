package com.example.patent.repository;

import com.example.patent.entity.UserEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface UserRepository extends JpaRepository<UserEntity, Integer> {

    UserEntity findByLoginAndPassword(String login, String password);

    UserEntity findByLogin(String login);

    List<UserEntity> findByDeletedFalse();
}
