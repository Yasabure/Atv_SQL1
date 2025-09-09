use biblioteca;

select * from leitor where estado = "SP" order by email;

select * from funcionario where estado != "SP" order by nome;

select sum(multa) as total_multas,
	   sum(copia) as total_copias
       from emprestimo;
       
SELECT 
    funcionario,
    COUNT(*) AS qtd_livros_reservados
FROM reserva
GROUP BY funcionario;

SELECT 
    leitor,
    COUNT(*) AS qtd_livros_reservados
FROM reserva
GROUP BY leitor;


