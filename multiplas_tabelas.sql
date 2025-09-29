use restaurante;

SELECT produtos.id_produto, produtos.nome, produtos.descricao, ingredientes FROM produtos
JOIN info_produtos ON produtos.id_produto = info_produtos.id_produto;

SELECT pedidos.id_cliente, pedidos.quantidade, pedidos.data_pedido, pedidos.id_pedido, clientes.nome, clientes.email FROM pedidos
JOIN clientes ON pedidos.id_cliente = clientes.id_cliente;

SELECT pedidos.data_pedido, pedidos.id_pedido, pedidos.id_cliente, clientes.nome AS "Nome do Cliente", pedidos.quantidade, pedidos.id_funcionario, funcionarios.nome AS "Nome do Funcionário" 
FROM pedidos 
JOIN clientes ON pedidos.id_cliente = clientes.id_cliente
JOIN funcionarios ON pedidos.id_funcionario = funcionarios.id_funcionario;

SELECT pedidos.id_pedido, pedidos.quantidade, pedidos.data_pedido, clientes.nome AS NomeCliente, clientes.email AS EmailCliente, funcionarios.nome AS NomeFuncionario, produtos.nome AS ProdutoComprado, produtos.preco
FROM pedidos
LEFT JOIN clientes ON pedidos.id_cliente = clientes.id_cliente
LEFT JOIN funcionarios ON pedidos.id_funcionario = funcionarios.id_funcionario
LEFT JOIN produtos ON pedidos.id_produto = produtos.id_produto;

SELECT clientes.nome, pedidos.status_pedido
FROM clientes
JOIN pedidos ON clientes.id_cliente = pedidos.id_cliente
HAVING pedidos.status_pedido = 'Pendente'
ORDER BY pedidos.id_pedido DESC;

SELECT clientes.nome, pedidos.id_pedido
FROM clientes
LEFT JOIN pedidos ON clientes.id_cliente = pedidos.id_cliente WHERE pedidos.id_cliente IS NULL;

SELECT clientes.nome, COUNT(pedidos.id_pedido) AS TotalPedidos
FROM clientes
INNER JOIN pedidos ON clientes.id_cliente = pedidos.id_cliente
GROUP BY clientes.nome;

SELECT pedidos.id_pedido, SUM(produtos.preco * pedidos.quantidade) AS PreçoTotalPedido
FROM clientes
INNER JOIN pedidos ON clientes.id_cliente = pedidos.id_cliente
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
GROUP BY pedidos.id_pedido
ORDER BY PreçoTotalPedido ASC