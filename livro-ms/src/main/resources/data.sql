INSERT INTO livros (id, titulo, genero, ano_publicacao, disponivel, autor_id)
SELECT * FROM (VALUES 
    (1, 'A Vontade de Muitos',                      'Fantasia',         2023, true,  1),
    (2, 'O Caminho dos Reis',                       'Fantasia Épica',   2010, true,  2),
    (3, 'Palavras de Radiância',                    'Fantasia Épica',   2014, true,  2),
    (4, 'Juramentada',                              'Fantasia Épica',   2017, false, 2),
    (5, 'O Ritmo da Guerra',                        'Fantasia Épica',   2020, true,  2),
    (6, 'Mistborn: O Império Final',                'Fantasia',         2006, true,  2),
    (7, 'Mistborn: O Poço da Ascensão',             'Fantasia',         2007, true,  2),
    (8, 'Mistborn: O Herói das Eras',               'Fantasia',         2008, false, 2),
    (9, 'A Guerra dos Tronos',                      'Fantasia',         1996, true,  3),
    (10, 'A Fúria dos Reis',                        'Fantasia',         1998, true,  3),
    (11, 'A Tormenta de Espadas',                   'Fantasia',         2000, true,  3),
    (12, 'O Festim dos Corvos',                     'Fantasia',         2005, false, 3),
    (13, 'A Dança dos Dragões',                     'Fantasia',         2011, true,  3),
    (14, 'It: A Coisa',                             'Terror',           1986, true,  4),
    (15, 'Véspera',                                 'Ficção',           2021, true,  5),
    (16, 'Tudo é Rio',                              'Romance',          2014, false, 5),
    (17, 'Nona Casa',                               'Fantasia Sombria', 2019, true,  6),
    (18, 'Fúria Vermelha',                          'Ficção Científica',2014, true,  7),
    (19, 'Filho Dourado',                           'Ficção Científica',2015, false, 7),
    (20, 'Estrela da Manhã',                        'Ficção Científica',2016, true,  7),
    (21, 'Devorador de Estrelas',                   'Ficção Científica',2021, true,  8),
    (22, 'O Marciano',                              'Ficção Científica',2011, true,  8),
    (23, 'Yellowface',                              'Ficção Contemporânea',2023, false, 9),
    (24, 'Recursão',                                'Ficção Científica',2019, true,  10)
) AS t(id, titulo, genero, ano_publicacao, disponivel, autor_id)
WHERE NOT EXISTS (SELECT 1 FROM livros);

SELECT setval(pg_get_serial_sequence('livros', 'id'), MAX(id)) FROM livros;
