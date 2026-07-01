INSERT INTO autores (id, nome, nacionalidade, ano_nascimento)
SELECT * FROM (VALUES 
    (1, 'James Islington',      'Australiano',  1981),
    (2, 'Brandon Sanderson',    'Americano',    1975),
    (3, 'George R. R. Martin',  'Americano',    1948),
    (4, 'Stephen King',         'Americano',    1947),
    (5, 'Carla Madeira',        'Brasileira',   1964),
    (6, 'Leigh Bardugo',        'Americana',    1975),
    (7, 'Pierce Brown',         'Americano',    1988),
    (8, 'Andy Weir',            'Americano',    1972),
    (9, 'R. F. Kuang',          'Sino-Americana',1996),
    (10, 'Blake Crouch',        'Americano',    1978)
) AS t(id, nome, nacionalidade, ano_nascimento)
WHERE NOT EXISTS (SELECT 1 FROM autores);

SELECT setval(pg_get_serial_sequence('autores', 'id'), MAX(id)) FROM autores;
