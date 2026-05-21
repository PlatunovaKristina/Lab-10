package com.example.patent.repository;

import com.example.patent.entity.Inventor;
import org.springframework.data.jpa.repository.JpaRepository;

public interface InventorRepository extends JpaRepository<Inventor, Integer> {
}