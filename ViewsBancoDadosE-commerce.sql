/*Objetivo: Criar uma View que liste o ID do Pedido, o Nome do Cliente, o Status do Pedido, o Nome do Produto comprado e a Quantidade.*/

CREATE VIEW v_Pedidos_detalhados AS
SELECT
	p.id AS ID_Pedido,
    u.nome AS Nome_Cliente,
    p.status AS status_Pedido,
    pr.nome AS Nome_Produto,
    ip.quantidade AS Quantidade_Comprada,
    ip.preco_unitario AS Preco_Unitario
FROM
	Pedidos p
JOIN
	Usuarios u ON p.cliente_id = u.id
JOIN
    Itens_Pedidos ip ON p.id = ip.pedido_id
JOIN
    Produtos pr ON ip.produto_id = pr.id;
    
-- Consultando a View
SELECT * FROM v_pedidos_detalhados;
    
/*Criando View que fornece uma lista de usuários com todos os dados essenciais exceto a senha e o CPF, que são informações sensíveis.*/
    
CREATE VIEW v_clientes_sem_senha AS
SELECT
	id,
	nome,
	email,
	celular,
	criado_em
FROM
	Usuarios;

SELECT * FROM v_clientes_sem_senha;

/*
Esta View é útil para demonstrar como incorporar uma regra de negócio (produtos com baixo estoque) e como fazer uma JOIN simples
para trazer informações adicionais (o nome da categoria). Ela seria usada pela equipe de logística ou compras.
*/

CREATE VIEW v_resumo_estoque_baixo AS
SELECT
	p.id AS ID_Produto,
    p.nome AS Nome_Produto,
    p.quantidade_estoque AS Estoque_Atual,
    p.preco AS Preco_Venda,
    c.nome AS Categoria
FROM
	Produtos p
JOIN
	Categorias c ON p.categoria_id = c.id
WHERE
	p.quantidade_estoque < 10;
    
-- Consultando a View

SELECT * FROM v_resumo_estoque_baixo;
