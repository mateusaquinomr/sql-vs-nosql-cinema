INSERT INTO cinema (nome, cidade, endereco) VALUES
('Cinema de Rua', 'Fortaleza', 'Av. Presidente Vargas, 450'),
('Cinema de Shopping', 'Fortaleza', 'Av. Frei Serafim, 2200');

INSERT INTO sala (cinema_id, nome, capacidade, tipo) VALUES
(1, 'Sala 1', 80, '2D'),
(1, 'Sala 2', 60, '3D'),
(2, 'Sala 1', 100, '2D'),
(2, 'Sala 2', 50, 'IMAX');

--- ALGUNS FILMES FAVORITOS
INSERT INTO filme (titulo, genero, duracao, classificacao, sinopse, diretor, distribuidora) VALUES
('Meu Amigo Totoro', 'Fantasia/Família', 86, 'Livre', 'Duas irmãs descobrem criaturas mágicas da floresta ao se mudarem para o interior do Japão.', 'Hayao Miyazaki', 'Studio Ghibli'),
('A Viagem de Chihiro', 'Fantasia/Aventura', 125, 'Livre', 'Uma garota precisa trabalhar em uma casa de banhos para espíritos a fim de salvar seus pais.', 'Hayao Miyazaki', 'Studio Ghibli'),
('Princesa Mononoke', 'Fantasia/Aventura', 134, '14', 'Um príncipe se envolve em um conflito entre deuses da floresta e humanos que exploram a natureza.', 'Hayao Miyazaki', 'Studio Ghibli'),
('O Castelo Animado', 'Fantasia/Romance', 119, 'Livre', 'Uma jovem amaldiçoada busca ajuda de um misterioso feiticeiro que vive em um castelo andante.', 'Hayao Miyazaki', 'Studio Ghibli'),
('Túmulo dos Vagalumes', 'Drama/Guerra', 89, '14', 'Dois irmãos lutam para sobreviver no Japão durante os últimos meses da Segunda Guerra Mundial.', 'Isao Takahata', 'Studio Ghibli');

INSERT INTO sessao (filme_id, sala_id, data, horario, idioma, status) VALUES
(1, 1, '2026-07-05', '14:00', 'Dublado', 'Disponivel'),
(2, 2, '2026-07-05', '19:30', 'Legendado', 'Disponivel'),
(3, 3, '2026-07-06', '20:00', 'Legendado', 'Disponivel'),
(4, 1, '2026-07-06', '17:00', 'Dublado', 'Disponivel'),
(5, 4, '2026-07-07', '21:00', 'Legendado', 'Disponivel');

INSERT INTO cliente (nome, cpf, email) VALUES
('Mateus', '12345678900', '[email protected]'),
('Isaque ', '98765432100', '[email protected]'),
('Caio', '45678912300', '[email protected]');

INSERT INTO vendedor (nome, matricula) VALUES
('Juliana Ferreira', 'V001'),
('Carlos Mendes', 'V002');

INSERT INTO pagamento (tipo, status, valor_total) VALUES
('PIX', 'Pago', 43.00),
('Cartao', 'Pago', 65.00),
('Dinheiro', 'Pago', 21.75);

INSERT INTO venda (cliente_id, vendedor_id, pagamento_id, data, valor_total) VALUES
(1, 1, 1, '2026-07-05', 43.00),
(2, 2, 2, '2026-07-06', 65.00),
(3, 1, 3, '2026-07-07', 21.75);

INSERT INTO ingresso (venda_id, sessao_id, poltrona, tipo, valor, cpf) VALUES
(1, 1, 'D10', 'Inteira', 43.00, '12345678900'),
(2, 3, 'F05', 'Inteira', 43.00, '98765432100'),
(2, 3, 'F06', 'Meia', 22.00, '98765432100'),
(3, 5, 'A01', 'Meia', 21.75, '45678912300');
