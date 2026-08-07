package com.cefet.jogocartas.service;

import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;

import com.cefet.jogocartas.dto.DeckRequestDTO;
import com.cefet.jogocartas.dto.DeckResponseDTO;
import com.cefet.jogocartas.entity.Deck;
import com.cefet.jogocartas.entity.MonstroDeck;
import com.cefet.jogocartas.entity.Usuario;
import com.cefet.jogocartas.exception.BusinessException;
import com.cefet.jogocartas.exception.ResourceNotFoundException;
import com.cefet.jogocartas.repository.DeckRepository;
import com.cefet.jogocartas.repository.MonstroDeckRepository;
import com.cefet.jogocartas.repository.MonstroRepository;
import com.cefet.jogocartas.repository.UsuarioRepository;

@Service
public class DeckService {
	@Autowired
	private DeckRepository deckRepository;
	@Autowired
	private MonstroDeckRepository monstroDeckRepository;
	@Autowired
	private MonstroRepository monstroRepository;
	@Autowired
	private UsuarioRepository usuarioRepository;

	public List<DeckResponseDTO> listar() {
		List<Deck> decks = deckRepository.findAll();
		List<DeckResponseDTO> dtos = new ArrayList<DeckResponseDTO>();

		for (Deck deck : decks) {
			List<MonstroDeck> monstroDecks = monstroDeckRepository.findByDeckId(deck.getId());
			List<Long> monstrosId = new ArrayList<Long>();
			for (MonstroDeck monstroDeck : monstroDecks) {
				for (int i = 0; i < monstroDeck.getQuantidade(); i++) {
					monstrosId.add(monstroDeck.getMonstro().getId());
				} // adiciona monstrosId relativo a quantidade registrada
			}

			DeckResponseDTO dto = new DeckResponseDTO(deck, monstrosId);
			dtos.add(dto);
		}
		return dtos;
	}

	public DeckResponseDTO buscarPorId(Long id) {
		Deck deck = deckRepository.findById(id)
				.orElseThrow(() -> new ResourceNotFoundException("Monstro não encontrado. Id: " + id));

		List<MonstroDeck> monstroDecks = monstroDeckRepository.findByDeckId(deck.getId());
		List<Long> monstrosId = new ArrayList<Long>();
		for (MonstroDeck monstroDeck : monstroDecks) {
			for (int i = 0; i < monstroDeck.getQuantidade(); i++) {
				monstrosId.add(monstroDeck.getMonstro().getId());
			} // adiciona monstrosId relativo a quantidade registrada
		}

		DeckResponseDTO dto = new DeckResponseDTO(deck, monstrosId);

		return dto;
	}

	public List<DeckResponseDTO> buscarPorUsuarioId() {
		List<Deck> decks = deckRepository.findAll();
		List<DeckResponseDTO> dtos = new ArrayList<DeckResponseDTO>();
		for (Deck deck : decks) {
			List<MonstroDeck> monstroDecks = monstroDeckRepository.findByDeckId(deck.getId());
			List<Long> monstrosId = new ArrayList<Long>();
			for (MonstroDeck monstroDeck : monstroDecks) {
				for (int i = 0; i < monstroDeck.getQuantidade(); i++) {
					monstrosId.add(monstroDeck.getMonstro().getId());
				} // adiciona monstrosId relativo a quantidade registrada
			}

			DeckResponseDTO dto = new DeckResponseDTO(deck, monstrosId);
			dtos.add(dto);
		}
		return dtos;
	}

	public DeckResponseDTO inserir(DeckRequestDTO dto) {
		// limite de repetições
		// limite de cartas

		if (dto.getMonstrosId().equals(null) || dto.getMonstrosId().size() == 0) {
			throw new BusinessException("Não pode criar um deck sem cartas.");
		}
		if (deckRepository.existsByNomeAndUsuarioId(dto.getNome(), dto.getUsuarioId())) {
			throw new BusinessException("Já existe um deck seu com esse nome.");
		}

		Usuario usuario = usuarioRepository.findById(dto.getUsuarioId())
				.orElseThrow(() -> new ResourceNotFoundException("Usuário não encontrado. Id: " + dto.getUsuarioId()));

		Deck deck = new Deck();

		if (dto.getMonstrosId().size() > 30) {
			throw new BusinessException("O deck deve ter no máximo 30 cartas.");
		}

		List<MonstroDeck> monstroDecks = new ArrayList<MonstroDeck>();

		for (Long monstroId : dto.getMonstrosId()) {
			Integer quantidade = 0;
			MonstroDeck monstroDeck = new MonstroDeck();

			for (Long monstroIdAux : dto.getMonstrosId()) {
				if (monstroId == monstroIdAux) {
					quantidade++;
				}

				if (quantidade > 3) {
					throw new BusinessException("O deck deve ter no máximo 3 cópias de cada carta.");
				}

				// contar quantas cartas de cada tem no deck e colocar na quantidade pra fazer a
				// lista
				// de monstroDeck
			}

			monstroDeck.setMonstro(monstroRepository.findById(monstroId).orElse(null));
			monstroDeck.setQuantidade(quantidade);
			try {
				for (MonstroDeck monstroDeck2 : monstroDecks) {
					if (monstroDeck.getMonstro().getId() == monstroDeck2.getMonstro().getId()) {
						throw new Exception();
					}
				}
				monstroDecks.add(monstroDeck);
			} catch (Exception e) {

			}
		}

		deck.setNome(dto.getNome());
		deck.setUsuario(usuario);
		deck = deckRepository.save(deck);

		for (MonstroDeck monstroDeck : monstroDecks) {
			monstroDeck.setDeck(deck);
		}

		for (MonstroDeck monstroDeck : monstroDecks) {
			monstroDeckRepository.save(monstroDeck);
		}

		return new DeckResponseDTO(deckRepository.save(deck), dto.getMonstrosId());
	}

	@Transactional
	public DeckResponseDTO atualizar(Long id, DeckRequestDTO dto) {

		Deck deck = deckRepository.findById(id)
				.orElseThrow(() -> new ResourceNotFoundException("Deck não encontrado. Id: " + id));

		if (dto.getMonstrosId().equals(null) || dto.getMonstrosId().size() == 0) {
			throw new BusinessException("Não pode criar um deck sem cartas.");
		}
		if (deckRepository.existsByNomeAndUsuarioIdAndIdNot(dto.getNome(), dto.getUsuarioId(), id)) {
			throw new BusinessException("Já existe um deck seu com esse nome.");
		}

		Usuario usuario = usuarioRepository.findById(dto.getUsuarioId())
				.orElseThrow(() -> new ResourceNotFoundException("Usuário não encontrado. Id: " + dto.getUsuarioId()));

		if (dto.getMonstrosId().size() > 30) {
			throw new BusinessException("O deck deve ter no máximo 30 cartas.");
		}

		List<MonstroDeck> monstroDecks = new ArrayList<MonstroDeck>();

		for (Long monstroId : dto.getMonstrosId()) {
			Integer quantidade = 0;
			MonstroDeck monstroDeck = new MonstroDeck();

			for (Long monstroIdAux : dto.getMonstrosId()) {
				if (monstroId == monstroIdAux) {
					quantidade++;
				}

				if (quantidade > 3) {
					throw new BusinessException("O deck deve ter no máximo 3 cópias de cada carta.");
				}

				// contar quantas cartas de cada tem no deck e colocar na quantidade pra fazer a
				// lista
				// de monstroDeck
			}

			monstroDeck.setMonstro(monstroRepository.findById(monstroId).orElse(null));
			monstroDeck.setQuantidade(quantidade);
			try {
				for (MonstroDeck monstroDeck2 : monstroDecks) {
					if (monstroDeck.getMonstro().getId() == monstroDeck2.getMonstro().getId()) {
						throw new Exception();
					}
				}
				monstroDecks.add(monstroDeck);
			} catch (Exception e) {

			}
		}

		deck.setNome(dto.getNome());
		deck.setUsuario(usuario);
		deck = deckRepository.save(deck);

		monstroDeckRepository.deleteByDeckId(id);
		
		for (MonstroDeck monstroDeck : monstroDecks) {
			monstroDeck.setDeck(deck);
		}

		for (MonstroDeck monstroDeck : monstroDecks) {
			monstroDeckRepository.save(monstroDeck);
		}

		return new DeckResponseDTO(deckRepository.save(deck), dto.getMonstrosId());
	}

	@Transactional
	public void excluir(Long id) {
		if (!deckRepository.existsById(id)) {
			throw new ResourceNotFoundException("Deck não encontrado com ID: " + id);
		}

		monstroDeckRepository.deleteByDeckId(id);
		deckRepository.deleteById(id);
	}

	@Transactional
	public List<DeckResponseDTO> listarPorUsuario(Long usuarioId) {
		List<Deck> decks = deckRepository.findByUsuarioId(usuarioId);
		List<DeckResponseDTO> dtos = new ArrayList<DeckResponseDTO>();

		for (Deck deck : decks) {
			List<MonstroDeck> monstroDecks = monstroDeckRepository.findByDeckId(deck.getId());
			List<Long> monstrosId = new ArrayList<Long>();
			for (MonstroDeck monstroDeck : monstroDecks) {
				for (int i = 0; i < monstroDeck.getQuantidade(); i++) {
					monstrosId.add(monstroDeck.getMonstro().getId());
				} // adiciona monstrosId relativo a quantidade registrada
			}

			DeckResponseDTO dto = new DeckResponseDTO(deck, monstrosId);
			dtos.add(dto);
		}
		return dtos;
	}
}
