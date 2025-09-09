use biblioteca;

START TRANSACTION;

INSERT INTO funcionario(nome, endereco, cidade, estado, telefone, datanascimento)
VALUES('Leo', 'Rua Das Moças', 'São Paulo', 'SP', '1111', '2025-09-02'),
('Leonardo', 'Rua Das Mulheres', 'São Paulo', 'SP', '2222', '2025-09-02'),
('Leonardo Dias', 'Rua Dos Rapazes', 'São Paulo', 'SP', '3333', '2025-09-02');


INSERT INTO categoriaobra(Nome)
VALUES('TERROR'),
('FICÇÃO'),
('COMÉDIO');

INSERT INTO categorialeitor(Nome, dias)
VALUES('Iniciante',7),
('Intermediário', 9),
('Avançado', 12);

INSERT INTO statuscopia(Nome)
VALUES('Bom'),
('Preservado'),
('Ruim');

INSERT INTO obra(isbn, titulo, autores, palavraschave, dataPublicacao, numeroEdicao, editora, numeroPagina, categoria)
VALUES('a', 'Caveira', 'Mano Brown', 'Morte', '2025-09-02', 1, 'Editora', 200, 1),
('b', 'Magos', 'Mano Mago', 'Magia', '2025-09-02', 1, 'Editora', 200, 2),
('c', 'Atrapalhões', 'Mano Atrapalhado', 'Escorregar', '2025-09-02', 1, 'Editora', 200, 3);

INSERT INTO leitor(documento, nome, endereco, cidade, estado, telefone, email, categoria, dataNascimento)
VALUES('RG','Leo', 'Rua Dos Rapazes',' São Paulo','SP','1111','Leo@gmail.com', 1,'2004-09-02'),
('CPF','Leonardo', 'Rua Das Patroas',' São Paulo','SP','2222','Leonardo@gmail.com', 2,'2004-09-02'),
('CNH','Leonardo Dias', 'Rua Dos Pilantras',' São Paulo','SP','3333','Leonardo.Dias@gmail.com', 3,'2004-09-02');


INSERT INTO copia(obra, status)
VALUES(1,1),(2,2),(3,3);


INSERT INTO reserva(dataReserva,dataPrevistaRetirada, dataPrevistaDevolucao, leitor, obra, funcionario)
VALUES('2025-09-02','2025-09-03', '2025-09-10', 1, 1, 1),
('2025-09-02','2025-09-03', '2025-09-12', 2, 2, 2),
('2025-09-02','2025-09-03', '2025-09-15', 3, 3, 3);

INSERT INTO emprestimo(dataEmprestimo, dataPrevistaDevolucao, dataDevolucao, multa, obs, leitor, copia, funcionario)
VALUES('2025-09-03','2025-09-10','2025-09-10',0,'Entregue em Dia',1,4,1),
('2025-09-03','2025-09-12','2025-09-20',200,'Entregue Atrasado',2,5,2),
('2025-09-03','2025-09-15','2025-09-21',140,'Entregue Atrasado',3,6,3);

COMMIT;

START transaction;

DELETE FROM emprestimo WHERE codigo = 4;
DELETE FROM reserva WHERE codigo = 1;
DELETE FROM copia WHERE codigo = 4;
DELETE FROM leitor WHERE codigo = 1;
DELETE FROM obra WHERE codigo = 1;
DELETE FROM statuscopia WHERE codigo = 1;
DELETE FROM categorialeitor WHERE codigo = 1;
DELETE FROM categoriaobra WHERE codigo = 1;
DELETE FROM funcionario WHERE codigo = 1;

COMMIT;

START transaction;
UPDATE categorialeitor SET dias = 12 WHERE codigo = 2;
UPDATE categorialeitor SET dias = 15 WHERE codigo = 3;

COMMIT;

START transaction;
SET SQL_SAFE_UPDATES = 0;

UPDATE emprestimo 
SET multa = 0 
WHERE multa < 50;

SET SQL_SAFE_UPDATES = 1;
COMMIT;
