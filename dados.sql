-- ============================
-- USUÁRIOS
-- ============================

INSERT INTO tb_usuario (id, login, senha) VALUES (1, 'gileme', '1234');
INSERT INTO tb_usuario (id, login, senha) VALUES (2, 'henrique', '1234');
INSERT INTO tb_usuario (id, login, senha) VALUES (3, 'odilon', '1234');

-- ============================
-- ELEMENTOS
-- ============================

INSERT INTO tb_elemento (id, nome) VALUES (1, 'Normal'), (2, 'Fogo'), (3, 'Água'), (4, 'Planta'), (5, 'Luz'), (6, 'Trevas');

-- ============================
-- MONSTROS
-- ============================

-- Lhâmina (ID 1)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (1 ,'Lhâmina', 100, 3, 0, 1, 1, NULL, NULL, 'monstro_1.jpeg');

-- Navalhama (ID 2)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (2, 'Navalhama', 150, 7, 1, 1, 1, NULL, 1, 'monstro_2.jpeg'); 

-- Gatgo (ID 3)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (3, 'Gatgo', 50, 1, 2, 1, 1, NULL, NULL, 'monstro_3.jpeg');

-- Brutgo (ID 4)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (4, 'Brutgo', 100, 2, 6, 1, 1, NULL, 3, 'monstro_4.jpeg');

-- Feitgo (ID 5)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (5, 'Feitgo', 150, 4, 12, 2, 1, 5, 4, 'monstro_5.jpeg');

-- Ornapine (ID 6)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (6, 'Ornapine', 40, 1, 3, 1, 4, NULL, NULL, 'monstro_6.jpeg');

-- Pinatal (ID 7)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (7, 'Pinatal', 100, 2, 6, 1, 4, 5, 6, 'monstro_7.jpeg');

-- Ornatal (ID 8)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (8, 'Ornatal', 200, 2, 7, 2, 4, 5, 7, 'monstro_8.jpeg');

-- Abroba (ID 9)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (9, 'Abroba', 50, 3, 2, 1, 4, 6, NULL, 'monstro_9.jpeg');

-- Abraba (ID 10)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (10, 'Abraba',  150, 8, 3, 1, 4, 6, 9, 'monstro_10.jpeg');

-- Porreidon (ID 11)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (11, 'Porreidon',  70, 5, 5, 1, 3, NULL, NULL, 'monstro_11.jpeg');

-- Boneve (ID 12)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (12, 'Boneve',  60, 2, 2, 1, 3, NULL, NULL, 'monstro_12.jpeg');

-- Tartogo (ID 13)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (13, 'Tartogo',  80, 2, 1, 1, 2, NULL, NULL, 'monstro_13.jpeg');

-- Torvucão (ID 14)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (14, 'Torvucão',  150, 4, 3, 1, 2, 1, 13, 'monstro_14.jpeg');

-- Varígneo (ID 15)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (15, 'Varígneo',  30, 2, 4, 1, 2, NULL, NULL, 'monstro_15.jpeg');

-- Febrênix (ID 16)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (16, 'Febrênix',  80, 4, 6, 1, 2, NULL, NULL, 'monstro_16.jpeg');

-- Pandemônio (ID 17)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (17, 'Pandemônio',  150, 6, 8, 1, 2, NULL, NULL, 'monstro_17.jpeg');

-- Magegro (ID 18)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (18, 'Magegro',  50, 0, 5, 1, 6, NULL, NULL, 'monstro_18.jpeg');

-- Magrossus (ID 19)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (19, 'Magrossus',  100, 0, 8, 1, 6, NULL, NULL, 'monstro_19.jpeg');

-- Magrossupremus (ID 20)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (20, 'Magrossupremus',  150, 0, 15, 2, 6, NULL, NULL, 'monstro_20.jpeg');

-- Darquin (ID 21)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (21, 'Darquin',  90, 4, 5, 1, 6, NULL, NULL, 'monstro_21.jpeg');

-- Rajinchim (ID 22)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (22, 'Rajinchim',  50, 2, 2, 1, 5, NULL, NULL, 'monstro_22.jpeg');

-- Rachinkajim (ID 23)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (23, 'Rachinkajim',  70, 6, 6, 1, 5, NULL, NULL, 'monstro_23.jpeg');

-- Dolbolt (ID 24)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (24, 'Dolbolt',  80, 4, 2, 1, 5, NULL, NULL, 'monstro_24.jpeg');

-- Calo (ID 25)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (25, 'Calo', 80, 5, 0, 1, 1, NULL, NULL, 'monstro_25.jpeg');

-- Paiaço (ID 26)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (26, 'Paiaço', 50, 2, 2, 1, 1, NULL, NULL, 'monstro_26.jpeg');

-- Paiada (ID 27)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (27, 'Paiada', 150, 6, 2, 2, 6, 1, NULL, 'monstro_27.jpeg');

-- Paiaçada (ID 28)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (28, 'Paiaçada', 200, 7, 5, 3, 6, 1, NULL, 'monstro_28.jpeg');


-- ============================
-- SIMBOLOS
-- ============================

INSERT INTO tb_simbolo (id, nome) VALUES (1, 'Corte'), (2, 'Magia'), (3, 'Eletricidade'), (4, 'Trevas'), (5, 'Fogo'), (6, 'Gelo'), (7, 'Água'), (8, 'Planta'), (9, 'Dentes'), (10, 'Escudo'), (11, 'Luz');