--Questão 1
CREATE PROCEDURE cadastrar_usuario(p_nome VARCHAR)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO usuario (nome)
    VALUES (p_nome);
END;
$$;

CALL cadastrar_usuario('Garro');
SELECT * FROM usuario;

--Questão 2
CREATE PROCEDURE cadastrar_livro(
    p_titulo VARCHAR,
    p_id_autor INT,
    p_ano_publicacao INT
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO livro (titulo, id_autor, ano_publicacao)
    VALUES (p_titulo, p_id_autor, p_ano_publicacao);
END;
$$;

CALL cadastrar_livro('Memórias Póstumas de Brás Cubas', 1, 1881);
select*from livro;

--Questão 3
CREATE PROCEDURE registrar_devolucao(
    p_id_emprestimo INT,
    p_data_devolucao DATE
)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE emprestimo
    SET data_devolucao = p_data_devolucao
    WHERE id = p_id_emprestimo;
END;
$$;
CALL registrar_devolucao(2, '2025-08-20');
	SELECT * FROM emprestimo WHERE id = 2;

-- Questão 4
CREATE PROCEDURE excluir_usuario(p_id_usuario INT)
LANGUAGE plpgsql
AS $$
BEGIN
    DELETE FROM emprestimo
    WHERE id_usuario = p_id_usuario;
    DELETE FROM usuario
    WHERE id = p_id_usuario;
END;
$$;
CALL excluir_usuario(3);
SELECT * FROM usuario;
select * from emprestimo;

-- Desafios Simples:

-- 1.
CREATE VIEW livros_com_autores AS
SELECT l.titulo, a.nome AS autor
FROM livro l
JOIN autor a ON l.id_autor = a.id;
select*from livros_com_autores;

-- 2.
CREATE VIEW usuarios_com_emprestimos AS
SELECT u.nome AS usuario, l.titulo AS livro
FROM emprestimo e
JOIN usuario u ON e.id_usuario = u.id
JOIN livro l ON e.id_livro = l.id;

select*from usuarios_com_emprestimos;

-- 3.
CREATE VIEW emprestimos_em_aberto AS
SELECT e.id, u.nome AS usuario, l.titulo AS livro, e.data_emprestimo
FROM emprestimo e
JOIN usuario u ON e.id_usuario = u.id
JOIN livro l ON e.id_livro = l.id
WHERE e.data_devolucao IS NULL;
select * from emprestimos_em_aberto;

-- Desafios Médios:
-- 4. 
CREATE VIEW historico_emprestimos AS
SELECT u.nome AS usuario, l.titulo AS livro, a.nome AS autor, e.data_emprestimo
FROM emprestimo e
JOIN usuario u ON e.id_usuario = u.id
JOIN livro l ON e.id_livro = l.id
JOIN autor a ON l.id_autor = a.id;
select*from historico_emprestimos;

-- 5.
CREATE VIEW qtd_emprestimos_por_usuario AS
SELECT u.nome AS usuario, COUNT(e.id) AS total_emprestimos
FROM usuario u
LEFT JOIN emprestimo e ON u.id = e.id_usuario
GROUP BY u.nome;
select*from qtd_emprestimos_por_usuario;

-- 6.
CREATE VIEW livros_mais_recentes AS
SELECT l.titulo, a.nome AS autor, l.ano_publicacao
FROM livro l
JOIN autor a ON l.id_autor = a.id
WHERE l.ano_publicacao > 1950;
select*from livros_mais_recentes;

-- 7.
CREATE VIEW usuarios_com_mais_de_um_emprestimo AS
SELECT u.nome AS usuario, COUNT(e.id) AS total_emprestimos
FROM usuario u
JOIN emprestimo e ON u.id = e.id_usuario
GROUP BY u.nome
HAVING COUNT(e.id) > 1;
select*from usuarios_com_mais_de_um_emprestimo;
