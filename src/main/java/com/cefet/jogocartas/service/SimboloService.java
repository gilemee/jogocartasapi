package com.cefet.jogocartas.service;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.cefet.jogocartas.dto.SimboloResponseDTO;
import com.cefet.jogocartas.entity.MonstroSimbolo;
import com.cefet.jogocartas.entity.Simbolo;
import com.cefet.jogocartas.exception.ResourceNotFoundException;
import com.cefet.jogocartas.repository.MonstroSimboloRepository;
import com.cefet.jogocartas.repository.SimboloRepository;

@Service
public class SimboloService {
	@Autowired
	private SimboloRepository simboloRepository;
	@Autowired
	private MonstroSimboloRepository monstroSimboloRepository;
	
	@Transactional(readOnly = true)
	public List<SimboloResponseDTO> listar() {
		List<Simbolo> simbolos = simboloRepository.findAll();
		return simbolos.stream().map(SimboloResponseDTO::new).toList();
	}
	
    @Transactional(readOnly = true)
    public SimboloResponseDTO buscarPorId(Long id) {
        Simbolo simbolo = simboloRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Símbolo não encontrado. Id: " + id));

        return new SimboloResponseDTO(simbolo);
    }
    
    @Transactional(readOnly = true)
    public List<SimboloResponseDTO> listarPorMonstro(Long monstroId) {
    	List<MonstroSimbolo> monstroSimbolos = monstroSimboloRepository.findByMonstroId(monstroId);
    	List<SimboloResponseDTO> simbolos = new ArrayList<SimboloResponseDTO>();
    	
    	for (MonstroSimbolo monstroSimbolo : monstroSimbolos) {
			simbolos.add(new SimboloResponseDTO(monstroSimbolo.getSimbolo()));
		}
    	
    	return simbolos;
    }
}
