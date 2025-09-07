CREATE TABLE Clientes (
    IdCliente INT PRIMARY KEY IDENTITY(1,1),
    Nome NVARCHAR(100) NOT NULL,
    Cidade NVARCHAR(100) NOT NULL
);


CREATE TABLE Pedidos(
    idPedido INT PRIMARY KEY IDENTITY(1,1),
    IdCliente INT NOT NULL,
    DataPedido Date NOT NULL,
    Valor Decimal(10,2) NOT NULL,

   FOREIGN KEY (IdCliente) REFERENCES Clientes(IdCliente)
);

INSERT INTO Clientes (Nome, Cidade) VALUES
('Ana Souza', 'Rio de Janeiro'),
('Carlos Pereira', 'São Paulo'),
('Fernanda Lima', 'Belo Horizonte'),
('João Mendes', 'Curitiba'),
('Mariana Alves', 'Rio de Janeiro'),
('Pedro Santos', 'Porto Alegre'),
('Luiza Rocha', 'Fortaleza'),
('Ricardo Silva', 'Salvador'),
('Beatriz Gomes', 'São Paulo'),
('Gustavo Oliveira', 'Recife');

INSERT INTO Pedidos (IdCliente, DataPedido, Valor) VALUES
(1, '2024-11-15', 800.00),
(2, '2025-01-10', 1200.00),
(2, '2025-03-05', 600.00),
(3, '2024-12-22', 450.00),
(3, '2025-02-14', 900.00),
(4, '2025-04-01', 2000.00),
(4, '2025-05-12', 750.00),
(4, '2025-07-20', 500.00),
(5, '2024-08-30', 300.00),
(6, '2025-03-15', 1800.00),
(7, '2025-06-25', 950.00),
(8, '2024-09-10', 400.00),
(8, '2025-02-28', 1100.00),
(9, '2025-01-18', 2500.00),
(9, '2025-02-10', 700.00),
(9, '2025-05-05', 1500.00),
(10, '2025-03-22', 650.00);
---1--
SELECT Nome FROM Clientes
--2--
SELECT Nome, Cidade FROM Clientes Where Cidade !='Rio de Janeiro'

--3--
SELECT * From Pedidos 
Order BY Valor DESC

--4--
SELECT * FROM Pedidos Where Year(DataPedido)='2025'
ORDER BY DataPedido ASC;

--5--
SELECT Nome, COUNT(IdPedido) FROM Clientes 
INNER JOIN Pedidos  ON Clientes.IdCliente = pedidos.IdCliente
GROUP BY Nome;

--6--
SELECT Nome, SUM(Valor)FROM Clientes 
 INNER JOIN Pedidos  ON Clientes.IdCliente = Pedidos.IdCliente
GROUP BY Nome;
--7--
SELECT Nome FROM Clientes 
LEFT JOIN Pedidos ON Clientes.IdCliente = Pedidos.IdCliente
WHERE IdPedido IS NULL;

--8--
SELECT Nome, MAX(Valor) FROM Clientes 
JOIN Pedidos ON Clientes.IdCliente = Pedidos.IdCliente
GROUP BY Nome ;

--9--
SELECT Nome, AVG(Valor)FROM Clientes 
JOIN Pedidos ON Clientes.IdCliente = Pedidos.IdCliente
GROUP BY Nome
HAVING COUNT(IdPedido) >= 3;

--10--

SELECT Nome FROM Clientes
JOIN Pedidos ON Clientes.IdCliente = Pedidos.IdCliente
WHERE Valor > (SELECT AVG(Valor) FROM Pedidos);


--11--
SELECT TOP 5 Nome, SUM(Valor)AS TotalGasto
FROM Clientes 
JOIN Pedidos ON Clientes.IdCliente = Pedidos.IdCliente
GROUP BY Nome ORDER BY TotalGasto Asc;

--12--

SELECT Cidade, COUNT(IdPedido)
FROM Clientes JOIN Pedidos ON Clientes.IdCliente = Pedidos.IdCliente
GROUP BY Cidade
HAVING COUNT(IdPedido) >= 2;
