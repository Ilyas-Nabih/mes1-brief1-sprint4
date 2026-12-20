USE arena212-evaluation;

INSERT INTO
    jeux (id, titre, genre, plateforme)
VALUES
    (1, 'Valorant', 'FPS', 'PC'),
    (2, 'EA Sports FC', 'Sport', 'Console'),
    (3, 'Tekken 8', 'Combat', 'Console'),
    (4, 'Rocket League', 'Sport', 'PC'),
    (5, 'Fortnite', 'Battle Royale', 'PC'),
    (6, 'Mobile Legends', 'MOBA', 'Mobile');

INSERT INTO
    joueurs (id, pseudo, nom_complet, email, ville)
VALUES
    (
        1,
        'Atlas',
        'Joueur 1',
        'atlas@example.test',
        'Casablanca'
    ),
    (
        2,
        'AlphaKing',
        'Joueur 2',
        'alphaking@example.test',
        'Rabat'
    ),
    (
        3,
        'Nova',
        'Joueur 3',
        'nova@example.test',
        'Tanger'
    ),
    (
        4,
        'Raptor',
        'Joueur 4',
        'raptor@example.test',
        'Marrakech'
    ),
    (
        5,
        'Astra',
        'Joueur 5',
        'astra@example.test',
        'Agadir'
    ),
    (
        6,
        'Blaze',
        'Joueur 6',
        'blaze@example.test',
        'Oujda'
    ),
    (
        7,
        'Shadow',
        'Joueur 7',
        'shadow@example.test',
        'Casablanca'
    ),
    (
        8,
        'Pixel',
        'Joueur 8',
        'pixel@example.test',
        'Rabat'
    ),
    (
        9,
        'Storm',
        'Joueur 9',
        'storm@example.test',
        'Tanger'
    ),
    (
        10,
        'Falcon',
        'Joueur 10',
        'falcon@example.test',
        'Marrakech'
    ),
    (
        11,
        'Viper',
        'Joueur 11',
        'viper@example.test',
        'Agadir'
    ),
    (
        12,
        'Ace',
        'Joueur 12',
        'ace@example.test',
        'Oujda'
    ),
    (
        13,
        'Ghost',
        'Joueur 13',
        'ghost@example.test',
        'Casablanca'
    ),
    (
        14,
        'Titan',
        'Joueur 14',
        'titan@example.test',
        'Rabat'
    ),
    (
        15,
        'Echo',
        'Joueur 15',
        'echo@example.test',
        'Tanger'
    ),
    (
        16,
        'Sonic',
        'Joueur 16',
        'sonic@example.test',
        'Marrakech'
    ),
    (
        17,
        'Luna',
        'Joueur 17',
        'luna@example.test',
        'Agadir'
    ),
    (
        18,
        'Phoenix',
        'Joueur 18',
        'phoenix@example.test',
        'Oujda'
    ),
    (
        19,
        'Orion',
        'Joueur 19',
        'orion@example.test',
        'Casablanca'
    ),
    (
        20,
        'Zenith',
        'Joueur 20',
        'zenith@example.test',
        'Rabat'
    );

INSERT INTO
    tournois (
        id,
        nom,
        jeu_id,
        ville,
        date_tournoi,
        prize_pool,
        statut
    )
VALUES
    (
        1,
        'Atlas Cup',
        1,
        'Casablanca',
        '2026-10-15',
        6000,
        'termine'
    ),
    (
        2,
        'Rabat Clash',
        2,
        'Rabat',
        '2026-11-10',
        4000,
        'termine'
    ),
    (
        3,
        'Tanger Masters',
        3,
        'Tanger',
        '2026-12-19',
        9000,
        'en_cours'
    ),
    (
        4,
        'Casa Elite',
        1,
        'Casablanca',
        '2026-12-23',
        12000,
        'a_venir'
    ),
    (
        5,
        'Agadir Open',
        4,
        'Agadir',
        '2026-12-24',
        3000,
        'a_venir'
    ),
    (
        6,
        'Rabat Arena',
        5,
        'Rabat',
        '2026-12-26',
        7500,
        'a_venir'
    ),
    (
        7,
        'Marrakech Battle',
        3,
        'Marrakech',
        '2026-12-27',
        5000,
        'a_venir'
    ),
    (
        8,
        'Oujda Challenge',
        2,
        'Oujda',
        '2026-12-29',
        2000,
        'a_venir'
    );

INSERT INTO
    inscriptions (
        joueur_id,
        tournoi_id,
        classement_final,
        points_gagnes
    )
VALUES
    (1, 1, 1, 60),
    (2, 1, 2, 50),
    (3, 1, 3, 40),
    (4, 1, 4, 30),
    (5, 1, 5, 20),
    (6, 1, 6, 10),
    (4, 2, 1, 60),
    (5, 2, 2, 50),
    (6, 2, 3, 40),
    (7, 2, 4, 30),
    (8, 2, 5, 20),
    (9, 2, 6, 10),
    (7, 3, NULL, 0),
    (8, 3, NULL, 0),
    (9, 3, NULL, 0),
    (10, 3, NULL, 0),
    (11, 3, NULL, 0),
    (12, 3, NULL, 0),
    (10, 4, NULL, 0),
    (11, 4, NULL, 0),
    (12, 4, NULL, 0),
    (13, 4, NULL, 0),
    (14, 4, NULL, 0),
    (15, 4, NULL, 0),
    (13, 5, NULL, 0),
    (14, 5, NULL, 0),
    (15, 5, NULL, 0),
    (16, 5, NULL, 0),
    (17, 5, NULL, 0),
    (18, 5, NULL, 0),
    (16, 6, NULL, 0),
    (17, 6, NULL, 0),
    (18, 6, NULL, 0),
    (1, 6, NULL, 0),
    (2, 6, NULL, 0),
    (3, 6, NULL, 0),
    (1, 7, NULL, 0),
    (2, 7, NULL, 0),
    (3, 7, NULL, 0),
    (4, 7, NULL, 0),
    (5, 7, NULL, 0),
    (6, 7, NULL, 0);