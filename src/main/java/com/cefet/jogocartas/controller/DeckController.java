package com.cefet.jogocartas.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.cefet.jogocartas.dto.DeckRequestDTO;
import com.cefet.jogocartas.dto.DeckResponseDTO;
import com.cefet.jogocartas.service.DeckService;

import jakarta.validation.Valid;

@RestController
@RequestMapping("/decks")
@CrossOrigin(origins = "*") // Allows all origins
public class DeckController {
	@Autowired
	private DeckService deckService;

	@GetMapping
	public ResponseEntity<List<DeckResponseDTO>> listar() {
		List<DeckResponseDTO> decks = deckService.listar();
		return ResponseEntity.ok(decks);
	}

	@GetMapping("/{id}")
	public ResponseEntity<DeckResponseDTO> buscarPorId(@PathVariable Long id) {
		DeckResponseDTO deckResponseDTO = deckService.buscarPorId(id);
		return ResponseEntity.ok(deckResponseDTO);
	}

	@PostMapping
	public ResponseEntity<DeckResponseDTO> inserir(@Valid @RequestBody DeckRequestDTO deckRequestDTO) {
		DeckResponseDTO deckResponseDTO = deckService.inserir(deckRequestDTO);
		return ResponseEntity.status(HttpStatus.CREATED).body(deckResponseDTO);
	}

	@PutMapping("/{id}")
	public ResponseEntity<DeckResponseDTO> atualizar(@PathVariable Long id,
			@Valid @RequestBody DeckRequestDTO deckRequestDTO) {
		DeckResponseDTO deckResponseDTO = deckService.atualizar(id, deckRequestDTO);
		return ResponseEntity.ok(deckResponseDTO);
	}
	
	@DeleteMapping("/{id}")
	public ResponseEntity<Void> excluir(@PathVariable Long id) {
		deckService.excluir(id);
		return ResponseEntity.noContent().build();
	}

	@GetMapping("/usuario/{usuarioId}")
	public ResponseEntity<List<DeckResponseDTO>> listarPorUsuario(@PathVariable Long usuarioId) {
		List<DeckResponseDTO> decks = deckService.listarPorUsuario(usuarioId);
		return ResponseEntity.ok(decks);
	}
}
