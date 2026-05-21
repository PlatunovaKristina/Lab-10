package com.example.patent.repository;

import com.example.patent.entity.Invention;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface InventionRepository extends JpaRepository<Invention, Integer> {

    List<Invention> findByInventorId(Integer inventorId);
}