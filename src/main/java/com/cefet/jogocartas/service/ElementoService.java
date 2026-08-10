package com.cefet.jogocartas.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.cefet.jogocartas.dto.ElementoResponseDTO;
import com.cefet.jogocartas.entity.Elemento;
import com.cefet.jogocartas.exception.ResourceNotFoundException;
import com.cefet.jogocartas.repository.ElementoRepository;

@Service
public class ElementoService {
	@Autowired
	private ElementoRepository elementoRepository;
	
	@Transactional(readOnly = true)
	public List<ElementoResponseDTO> listar() {
		List<Elemento> elementos = elementoRepository.findAll();
		return elementos.stream().map(ElementoResponseDTO::new).toList();
	}
	
    @Transactional(readOnly = true)
    public ElementoResponseDTO buscarPorId(Long id) {
        Elemento elemento = elementoRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Elemento não encontrado. Id: " + id));

        return new ElementoResponseDTO(elemento);
    }
}
