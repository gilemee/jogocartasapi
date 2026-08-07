package com.cefet.jogocartas.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.cefet.jogocartas.entity.Elemento;

public interface ElementoRepository extends JpaRepository<Elemento, Long>{
	
}