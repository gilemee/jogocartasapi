package com.cefet.jogocartas.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.PositiveOrZero;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@NoArgsConstructor
public class MonstroRequestDTO {

    @NotBlank(message = "O campo nome é obrigatório")
    private String nome;

    @PositiveOrZero(message = "O valor mínimo é 0")
    @NotNull(message = "O campo vidaBase é obrigatório")
    private Integer vidaBase;

    @PositiveOrZero(message = "O valor mínimo é 0")
    @NotNull(message = "O campo ataqueBase é obrigatório")
    private Integer ataqueBase;

    @PositiveOrZero(message = "O valor mínimo é 0")
    @NotNull(message = "O campo magiaBase é obrigatório")
    private Integer magiaBase;

    @NotNull(message = "O campo pontosPorDerrota é obrigatório")
    private Integer pontosPorDerrota;

    private Long origemEvolucaoId;

    @NotNull(message = "O campo elemento1Id é obrigatório")
    private Long elemento1Id;

    private Long elemento2Id;
}