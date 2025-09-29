use restaurante;

SELECT COUNT(*) FROM pedidos;

SELECT COUNT(DISTINCT id_cliente) FROM pedidos;

SELECT AVG(preco) FROM produtos;

SELECT MIN(preco) FROM produtos;
SELECT MAX(preco) FROM produtos;

SELECT nome, preco FROM produtos ORDER BY preco DESC LIMIT 5;

SELECT categoria, AVG(preco) FROM produtos GROUP BY categoria;

SELECT fornecedor, COUNT(id_produto) FROM info_produtos GROUP BY fornecedor;

SELECT fornecedor, COUNT(*) FROM info_produtos GROUP BY fornecedor HAVING COUNT(*) >= 2;

SELECT id_cliente, COUNT(*) FROM pedidos GROUP BY id_pedido HAVING COUNT(*) = 1; 
