package com.cefet.jogocartas.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.cefet.jogocartas.entity.Simbolo;

public interface SimboloRepository extends JpaRepository<Simbolo, Long>{
	
}