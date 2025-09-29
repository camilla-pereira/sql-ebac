use restaurante;

CREATE VIEW resumo_pedido AS
SELECT p.id_pedido, p.quantidade, p.data_pedido, c.nome AS NomeCliente, c.email AS EmailCliente, f.nome AS NomeFuncionario, pr.nome AS NomeProduto, pr.preco AS PrecoProduto
FROM pedidos p
LEFT JOIN clientes c ON p.id_cliente = c.id_cliente
LEFT JOIN funcionarios f ON p.id_funcionario = f.id_funcionario
LEFT JOIN produtos pr ON p.id_produto = pr.id_produto;

SELECT * FROM resumo_pedido;
desc resumo_pedido;

SELECT id_pedido, NomeCliente, SUM(quantidade * PrecoProduto) AS ValorTotalPedido
FROM resumo_pedido
GROUP BY id_pedido;

CREATE OR REPLACE VIEW resumo_pedido AS
	SELECT p.id_pedido, p.quantidade, p.data_pedido, c.nome AS NomeCliente, c.email AS EmailCliente, f.nome AS NomeFuncionario, pr.nome AS NomeProduto, pr.preco AS PrecoProduto, quantidade * pr.preco AS Total
	FROM pedidos p
	LEFT JOIN clientes c ON p.id_cliente = c.id_cliente
	LEFT JOIN funcionarios f ON p.id_funcionario = f.id_funcionario
	LEFT JOIN produtos pr ON p.id_produto = pr.id_produto;
 
SELECT id_pedido, NomeCliente, Total
FROM resumo_pedido
GROUP BY id_pedido, NomeCliente, Total;

EXPLAIN SELECT id_pedido, NomeCliente, Total
FROM resumo_pedido
GROUP BY id_pedido, NomeCliente, Total;

-- Crie uma função chamada ‘BuscaIngredientesProduto’
-- que irá retornar os ingredientes da tabela info produtos, quando passar o id de produto como argumento (entrada) da função.

DELIMITER //
CREATE FUNCTION BuscaIngredientesProduto(id_ing_produto INT)
RETURNS VARCHAR(200)
READS SQL DATA
BEGIN
	DECLARE NomeIngrediente VARCHAR(200);
    SELECT ingredientes INTO NomeIngrediente FROM info_produtos WHERE id_ing_produto = id_produto;
    RETURN NomeIngrediente;
END //

SELECT BuscaIngredientesProduto(10)

-- Descobrindo o preço médio de um pedido:
SELECT ROUND(AVG(Total)) FROM resumo_pedido;

DELIMITER //
CREATE FUNCTION mediaPedido(pedidoID INT)
RETURNS VARCHAR(20)
READS SQL DATA
BEGIN
	DECLARE TotalPedido DECIMAL(20,2);
    DECLARE nivel VARCHAR(20);
    
    SELECT Total INTO TotalPedido
    FROM resumo_pedido WHERE pedidoID = id_pedido;
    
    SET nivel =
    CASE
		WHEN TotalPedido > 44.00 THEN 'Acima da Média'
		WHEN TotalPedido = 44.00 THEN 'Na Média'
		ELSE 'Abaixo da Média'
	END;
    
	RETURN nivel;
END //

SELECT mediaPedido(5);
SELECT mediaPedido(6);
