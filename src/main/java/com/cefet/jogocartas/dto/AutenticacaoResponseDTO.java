package com.cefet.jogocartas.dto;

import com.cefet.jogocartas.entity.Usuario;

import lombok.Getter;

@Getter
public class AutenticacaoResponseDTO {

    private Long id;
    private String login;

    public AutenticacaoResponseDTO(Usuario usuario) {
        id = usuario.getId();
        login = usuario.getLogin();
    }
}