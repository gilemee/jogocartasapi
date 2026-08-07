package com.cefet.jogocartas.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.cefet.jogocartas.entity.MonstroDeck;

public interface MonstroDeckRepository extends JpaRepository<MonstroDeck, Long>{
	List<MonstroDeck> findByDeckId(Long deckId);
	
	void deleteByDeckId(Long deckId);
}