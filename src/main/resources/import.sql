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
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (1 ,'Lhâmina', 100, 3, 0, 1, 1, NULL, NULL, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');

-- Navalhama (ID 2)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (2, 'Navalhama', 150, 7, 1, 1, 1, NULL, 1, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png'); 

-- Gatgo (ID 3)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (3, 'Gatgo', 50, 1, 2, 1, 1, NULL, NULL, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');

-- Brutgo (ID 4)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (4, 'Brutgo', 100, 2, 6, 1, 1, NULL, 3, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');

-- Feitgo (ID 5)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (5, 'Feitgo', 150, 4, 12, 2, 1, 5, 4, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');

-- Ornapine (ID 6)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (6, 'Ornapine', 40, 1, 3, 1, 4, NULL, NULL, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');

-- Pinatal (ID 7)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (7, 'Pinatal', 100, 2, 6, 1, 4, 5, 6, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');

-- Ornatal (ID 8)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (8, 'Ornatal', 200, 2, 7, 2, 4, 5, 7, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');

-- Abroba (ID 9)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (9, 'Abroba', 50, 3, 2, 1, 4, 6, NULL, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');

-- Abraba (ID 10)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (10, 'Abraba',  150, 8, 3, 1, 4, 6, 9, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');

-- Porreidon (ID 11)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (11, 'Porreidon',  70, 5, 5, 1, 3, NULL, NULL, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');

-- Boneve (ID 12)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (12, 'Boneve',  60, 2, 2, 1, 3, NULL, NULL, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');

-- Tartogo (ID 13)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (13, 'Tartogo',  80, 2, 1, 1, 2, NULL, NULL, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');

-- Torvucão (ID 14)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (14, 'Torvucão',  150, 4, 3, 1, 2, 1, 13, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');

-- Varígneo (ID 15)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (15, 'Varígneo',  30, 2, 4, 1, 2, NULL, NULL, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');

-- Febrênix (ID 16)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (16, 'Febrênix',  80, 4, 6, 1, 2, NULL, NULL, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');

-- Pandemônio (ID 17)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (17, 'Pandemônio',  150, 6, 8, 1, 2, NULL, NULL, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');

-- Magegro (ID 18)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (18, 'Magegro',  50, 0, 5, 1, 6, NULL, NULL, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');

-- Magrossus (ID 19)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (19, 'Magrossus',  100, 0, 8, 1, 6, NULL, NULL, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');

-- Magrossupremus (ID 20)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (20, 'Magrossupremus',  150, 0, 15, 2, 6, NULL, NULL, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');

-- Darquin (ID 21)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (21, 'Darquin',  90, 4, 5, 1, 6, NULL, NULL, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');

-- Rajinchim (ID 22)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (22, 'Rajinchim',  50, 2, 2, 1, 5, NULL, NULL, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');

-- Rachinkajim (ID 23)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (23, 'Rachinkajim',  70, 6, 6, 1, 5, NULL, NULL, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');

-- Dolbolt (ID 24)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (24, 'Dolbolt',  80, 4, 2, 1, 5, NULL, NULL, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');

-- Calo (ID 25)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (25, 'Calo', 80, 5, 0, 1, 1, NULL, NULL, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');

-- Paiaço (ID 26)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (26, 'Paiaço', 50, 2, 2, 1, 1, NULL, NULL, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');

-- Paiada (ID 27)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (27, 'Paiada', 150, 6, 2, 2, 6, 1, NULL, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');

-- Paiaçada (ID 28)
INSERT INTO tb_monstro (id, nome, vida_base, ataque_base, magia_base, pontos_por_derrota, elemento1_id, elemento2_id, origem_evolucao_id, url_imagem) VALUES (28, 'Paiaçada', 200, 7, 5, 3, 6, 1, NULL, 'https://deltarune.wiki/images/Rouxls_Kaard_overworld.png');


-- ============================
-- SIMBOLOS
-- ============================

INSERT INTO tb_simbolo (id, nome) VALUES (1, 'Corte'), (2, 'Magia'), (3, 'Eletricidade'), (4, 'Trevas'), (5, 'Fogo'), (6, 'Gelo'), (7, 'Água'), (8, 'Planta'), (9, 'Dentes'), (10, 'Escudo'), (11, 'Luz');


-- ============================
-- MONSTROS ELEMENTOS
-- ============================
-- pregiça