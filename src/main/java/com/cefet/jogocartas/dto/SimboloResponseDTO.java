package com.cefet.jogocartas.dto;

import com.cefet.jogocartas.entity.Simbolo;

import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
public class SimboloResponseDTO {

    private Long id;
    private String nome;

    public SimboloResponseDTO(Simbolo simbolo) {
        this.id = simbolo.getId();
        this.nome = simbolo.getNome();
    }

}