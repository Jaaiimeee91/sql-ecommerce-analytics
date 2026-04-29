create database loja_online;
show databases;
use loja_online;

create table Produtos (
Id_produtos int primary key auto_increment,
Nome varchar(255),
Preco decimal (10,2) not null,
Categoria_id int);

insert into Produtos(Nome, Preco, Categoria_id) values
("a",35.00,1),
("b",40.00,2),
("c",50.00,3),
("d",60.00,4),
("e",30.00,5),
("f",15.00,6),
("g",20.00,7),
("h",66.00,8),
("i",55.00,9),
("j",10.00,10);

create table Clientes (
Id int primary key auto_increment,
Nome varchar(255),
Email varchar (255),
Data_cadastro date not null);

insert into Clientes(Nome, Email, Data_cadastro) values
("k","k@gmail.com","2024-01-01"),
("l","l@gmail.com","2024-02-02"),
("m","m@gmail.com","2024-03-03"),
("n","n@gmail.com","2024-04-04"),
("o","o@gmail.com","2024-05-05"),
("p","p@gmail.com","2024-06-06"),
("q","q@gmail.com","2024-07-07"),
("r","r@gmail.com","2024-08-08"),
("s","s@gmail.com","2024-09-09"),
("t","t@gmail.com","2024-10-10");

create table Pedidos(
Id_Pedido int,
Id_Cliente int,
Id_Produto int,
Quantidade int,
Data_pedido date not null,
Status_pedido varchar (255));

insert into Pedidos( Id_Pedido, Id_ClientE, Id_Produto, Quantidade, Data_pedido, Status_pedido) values
(1,2,3,50,"2024-01-01","Pago"),
(3,1,2,40,"2024-02-02","Pago"),
(2,3,1,30,"2024-03-03","Não Pago"),
(4,1,5,20,"2024-04-04","Não Pago"),
(2,3,4,10,"2024-05-05","Não Pago"),
(6,2,3,60,"2024-06-06","Pago"),
(1,5,3,70,"2024-07-07","Pago"),
(9,4,7,25,"2024-08-08","Pago"),
(8,2,8,35,"2024-09-09","Pago"),
(3,2,8,55,"2024-10-10","Não Pago");

create table Estoque(
Id_Produto_estoque int,
Qtd_estoque int);

insert into Estoque (Id_Produto_estoque, Qtd_estoque) values
(1,100),
(3,200),
(4,300),
(5,400),
(1,500),
(8,600),
(2,700),
(6,800),
(7,900),
(2,1000);

create table Pagamentos(
Id_Pedido int,
Metodo_pagamento varchar (50),
Data_pagamento date not null);

insert into Pagamentos(Id_Pedido, Metodo_pagamento, Data_pagamento) values
(2,"Cartão","2024-01-01"),
(3,"Dinheiro","2024-02-02"),
(4,"Pix","2024-03-03"),
(6,"Cartão","2024-04-04"),
(1,"Cartão","2024-05-05"),
(2,"Cartão","2024-06-06"),
(3,"Cartão/Crédito","2024-07-07"),
(1,"Cartão/Crédito","2024-08-08"),
(4,"Pix","2024-09-09"),
(7,"Pix","2024-10-10");
 

SELECT nome, Qtd_estoque FROM Produtos INNER JOIN Estoque ON Id_produtos = Id_produto_estoque where Qtd_estoque < 10;

SELECT nome, Status_pedido FROM Produtos INNER JOIN Pedidos ON Id_produtos = Id_produto where Status_pedido <> "Pago";

SELECT DATE_FORMAT(Data_pedido, '%Y-%m') AS MES,
SUM(Preco * Quantidade) AS TOTAL_VENDAS FROM Pedidos JOIN Produtos ON id_produto = id_produtos
where Data_pedido BETWEEN DATE_SUB(CURRENT_DATE(),
INTERVAL 6 MONTH) AND CURRENT_DATE()
GROUP BY MES
ORDER BY MES;

-- Tabela Clientes que não fizeram pedido --
SELECT Clientes.* FROM Clientes LEFT JOIN Pedidos ON Clientes.Id = Pedidos.Id_pedido
AND Pedidos.Data_pedido >=
DATE_SUB(CURRENT_DATE(), 
INTERVAL 90 DAY) AND CURRENT_DATE() WHERE Pedidos.Id_Pedido IS NULL; 

-- Produtos mais vendidos em cada categoria -- 
SELECT Categoria_id, Nome AS produto_mais_vendido,
COUNT(*) AS total_pedidos FROM Pedidos JOIN Produtos ON Pedidos.Id_pedido = Produtos.Id_produtos 
GROUP BY Categoria_id ORDER BY Categoria_id, total_pedidos DESC;

-- Total de receita gerado por cada cliente nos ultimos 12 meses --
SELECT Clientes.id, Clientes.Nome, SUM(Produtos.Preco * Pedidos.Quantidade) AS receita_total FROM Clientes JOIN Pedidos
ON Clientes.id = Pedidos.Id_pedido JOIN Produtos ON Pedidos.Id_pedido = Produtos.Id_produtos WHERE
Pedidos.Data_pedido >= DATE_SUB(CURDATE(), 
INTERVAL 12 MONTH) AND CURRENT_DATE() GROUP BY Clientes.id, Clientes.Nome;

-- Pedidos que ainda não foram pagos --
SELECT * FROM Pedidos WHERE Status_pedido <> 'Concluído';
