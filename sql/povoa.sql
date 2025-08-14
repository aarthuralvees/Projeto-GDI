-- Script de Povoamento Lok e Maroto 🎶😎

-- USUÁRIOS
INSERT INTO USUARIO (USER, ID_C, CEP, LOGRADOURO) VALUES
  ('dj_tijolinho', 1, '12345678', 'Rua da Batida, 77'),
  ('mc_furico', 2, '23456789', 'Av. do Rebolado, 12'),
  ('pitico_xd', 3, '34567890', 'Travessa do Memefluxo, 404'),
  ('laura.exe', 4, '45678901', 'Rua das Emoções, 101'),
  ('zera.pamonha', 5, '56789012', 'Alameda dos Trolls, 666'),
  ('mestre_shrek', 6, '67890123', 'Pantano Verde, 13'),
  ('luquinha_kb', 7, '78901234', 'R. dos Teclados, 22'),
  ('prince_zop', 8, '89012345', 'Beco da Batalha, 95'),
  ('ana_gabs', 9, '90123456', 'Rua dos Gatos, 222'),
  ('kaka_boladona', 10, '01234567', 'Via Funkytown, 8'),
  ('zeca_sem_album', 11, '11223344', 'Rua do Silêncio, 0');

-- ARTISTAS (inclui um sem álbum)
INSERT INTO ARTISTA (USER) VALUES
  ('dj_tijolinho'),
  ('mc_furico'),
  ('pitico_xd'),
  ('laura.exe'),
  ('zera.pamonha'),
  ('zeca_sem_album');

-- ÁLBUNS (um sem música)
INSERT INTO ALBUM (ID_A, NOME) VALUES
  (1, 'Funk do Apocalipse'),
  (2, 'Batidas de Marte'),
  (3, 'Mixtape do Pamonha'),
  (4, '.exe Volume 1'),
  (5, 'Trilhos do Tijolo'),
  (6, 'Projeto Secreto sem Música'),
  (7, 'Tijoladas no Espaço');

-- LANCA (Zeca não lança nada)
INSERT INTO LANCA (USER, ID_A) VALUES
  ('dj_tijolinho', 5),
  ('mc_furico', 1),
  ('pitico_xd', 2),
  ('laura.exe', 4),
  ('zera.pamonha', 3),
  ('dj_tijolinho', 7);

-- PLAYLISTS (com vazias e uma com todos)
INSERT INTO PLAYLIST (ID_P, NOME) VALUES
  (1, 'Rolê no Busão'),
  (2, 'Churras Top'),
  (3, 'Study Trap'),
  (4, 'Funk das Galáxias'),
  (5, 'Emoções.exe'),
  (6, 'Silêncio Total'),     -- sem músicas e sem usuários
  (7, 'Galera Completa');    -- com todos os usuários

-- PARTICIPA
INSERT INTO PARTICIPA (USER, ID_P) VALUES
  ('mestre_shrek', 1),
  ('luquinha_kb', 2),
  ('prince_zop', 3),
  ('ana_gabs', 4),
  ('kaka_boladona', 5),
  ('dj_tijolinho', 7),
  ('mc_furico', 7),
  ('pitico_xd', 7),
  ('laura.exe', 7),
  ('zera.pamonha', 7),
  ('mestre_shrek', 7),
  ('luquinha_kb', 7),
  ('prince_zop', 7),
  ('ana_gabs', 7),
  ('kaka_boladona', 7),
  ('zeca_sem_album', 7);

-- MÚSICAS (álbum 6 sem músicas, alguns com várias)
INSERT INTO MUSICA (ID_A, NUMERO, NOME) VALUES
  (1, 1, 'Rebola até o chão do bunker'),
  (1, 2, 'Funk no Juízo Final'),
  (1, 3, 'After do Armagedom'),
  (2, 1, 'Marte é Nosso'),
  (3, 1, 'Pamonha Sentimental'),
  (3, 2, 'Pamonha Louca'),
  (4, 1, 'Crash do Amor'),
  (5, 1, 'Batida de Tijolo'),
  (5, 2, 'Tijolinho no Groove'),
  (5, 3, 'Meu querido Tijolo'),
  (7, 1, 'Gravidade do Tijolo'),
  (7, 2, 'Tijolo Sagrado');

-- GÊNEROS (algumas músicas sem gênero)
INSERT INTO GENERO (ID_A, NUMERO, GENERO) VALUES
  (1, 1, 'Funk'),
  (1, 2, 'Funk'),
  (2, 1, 'Trap'),
  (3, 1, 'Brega'),
  (3, 2, 'Forró'),
  (4, 1, 'Emo'),
  (5, 1, 'House'),
  (7, 1, 'Funk'),
  (7, 2, 'Rock'),
  (7, 2, 'Gospel');

-- RECADO
INSERT INTO RECADO (ID_R) VALUES
  (1), (2), (3), (4), (5), (6);

-- ADICIONA
INSERT INTO ADICIONA (USER, ID_P, ID_A, NUMERO, HORA, ID_R) VALUES
  -- Playlist 1 (Rolê no Busão) - 3 músicas adicionadas
  ('mestre_shrek', 1, 1, 1, '2025-08-01 15:32:10', 1),    -- recado
  ('prince_zop',   1, 1, 2, '2025-08-01 16:00:00', NULL),
  ('luquinha_kb',  1, 2, 1, '2025-08-01 16:45:00', NULL),

  -- Playlist 2 (Churras Top) - 5 músicas adicionadas
  ('luquinha_kb',  2, 3, 1, '2025-08-02 20:12:55', NULL),
  ('ana_gabs',     2, 3, 2, '2025-08-02 20:45:30', NULL),
  ('kaka_boladona',2, 4, 1, '2025-08-02 21:15:10', 2),    -- recado
  ('prince_zop',   2, 5, 1, '2025-08-02 21:45:55', NULL),
  ('mestre_shrek', 2, 5, 3, '2025-08-02 22:30:00', NULL),

  -- Playlist 3 (Study Trap) - 2 músicas adicionadas
  ('prince_zop',   3, 1, 3, '2025-08-03 08:44:21', NULL),
  ('dj_tijolinho', 3, 2, 2, '2025-08-03 09:15:00', 3),    -- recado

  -- Playlist 4 (Funk das Galáxias) - 4 músicas adicionadas
  ('ana_gabs',     4, 4, 2, '2025-08-04 23:00:00', NULL),
  ('kaka_boladona',4, 5, 2, '2025-08-04 23:45:10', NULL),
  ('luquinha_kb',  4, 3, 2, '2025-08-05 00:30:00', NULL),
  ('mestre_shrek', 4, 1, 3, '2025-08-05 01:00:00', NULL),

  -- Playlist 5 (Emoções.exe) - 1 música adicionada
  ('kaka_boladona',5, 4, 1, '2025-08-05 09:15:45', NULL),

  -- Playlist 6 (Silêncio Total) - nenhuma música adicionada

  -- Playlist 7 (Galera Completa) - 5 músicas adicionadas
  ('dj_tijolinho', 7, 5, 1, '2025-08-06 18:30:12', 4),    -- recado
  ('mc_furico',    7, 1, 1, '2025-08-06 18:45:00', NULL),
  ('pitico_xd',    7, 2, 2, '2025-08-06 19:00:00', NULL),
  ('laura.exe',    7, 3, 1, '2025-08-06 19:30:00', NULL),
  ('zera.pamonha', 7, 4, 1, '2025-08-06 20:00:00', NULL);

-- SEGUE
INSERT INTO SEGUE (SEGUIDO, SEGUIDOR) VALUES
  -- DJ Tijolinho é famoso, tem vários seguidores
  ('dj_tijolinho', 'mestre_shrek'),
  ('dj_tijolinho', 'luquinha_kb'),
  ('dj_tijolinho', 'prince_zop'),

  -- MC Furico tem alguns fãs
  ('mc_furico', 'kaka_boladona'),
  ('mc_furico', 'laura.exe'),

  -- Pitico segue geral mas quase ninguém segue ele
  ('zera.pamonha', 'pitico_xd'),
  ('mc_furico', 'pitico_xd'),
  ('laura.exe', 'pitico_xd'),

  -- Laura e Ana se seguem
  ('laura.exe', 'ana_gabs'),
  ('ana_gabs', 'laura.exe'),

  -- Zeca sem álbum segue todo mundo mas quase ninguém segue ele
  ('dj_tijolinho', 'zeca_sem_album'),
  ('mc_furico', 'zeca_sem_album'),
  ('pitico_xd', 'zeca_sem_album'),
  ('laura.exe', 'zeca_sem_album'),
  ('zera.pamonha', 'zeca_sem_album'),

  -- Um seguidor misterioso
  ('pitico_xd', 'mestre_shrek');

