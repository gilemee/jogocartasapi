package com.cefet.jogocartas.dto;

import java.util.List;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@NoArgsConstructor
public class DeckRequestDTO {

    @NotNull(message = "O campo id é obrigatório")
    private Long id;

    @NotBlank(message = "O campo nome é obrigatório")
    private String nome;
    
    @NotNull(message = "O campo usuarioId é obrigatório")
    private Long usuarioId;
    
    @NotNull(message = "O campo monstrosId é obrigatório")
    private List<Long> monstrosId;
}