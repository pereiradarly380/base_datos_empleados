CREATE DATABASE Empresa;
USE Empresa;

CREATE TABLE Departamentos (
	ID_Departamento INT PRIMARY KEY AUTO_INCREMENT,
	Nombre_Departamento VARCHAR(100) NOT NULL
);

CREATE TABLE Empleados(
	ID_Empleados INT PRIMARY KEY AUTO_INCREMENT,
	Nombre_Empleado VARCHAR(100) NOT NULL,
    Cargo VARCHAR(100) NOT NULL,
    Salario DECIMAL(10,2) NOT NULL,
    ID_Departamento INT,
    
    FOREIGN KEY (ID_Departamento)
    REFERENCES Departamentos(ID_Departamento)
    );
    
INSERT INTO Departamentos (Nombre_Departamento)
VALUES
('Recursos Humanos'),
('Contabilidad'),
('Sistemas'),
('Ventas');
SELECT * FROM Departamentos;

INSERT INTO Empleados (Nombre_Empleado, cargo, salario, ID_Departamento)
VALUES
('Ana Perez', 'Contadora', 2500000, 2),
('Juan Gomez', 'Analista', 3000000, 3),
('Maria Lopez', 'Vendedora', 18000000, 4),
('Carlos Ruiz', 'Gerente', 4500000, 1),
('Laura Torres', 'Auxiliar', 2000000, 2);
SELECT * FROM Empleados;

SELECT
	Empleados.Nombre_Empleado,
    Empleados.Cargo,
    Empleados.Salario,
    Departamentos.Nombre_Departamento
FROM Empleados
INNER JOIN Departamentos
ON Empleados.ID_Departamento = Departamentos.ID_Departamento;

SELECT * FROM Departamentos;
SELECT * FROM Empleados;

SELECT
    E.ID_Empleados,
    E.Nombre_Empleado,
    E.Cargo,
    E.Salario,
    D.Nombre_Departamento
FROM Empleados E
INNER JOIN Departamentos D
ON E.ID_Departamento = D.ID_Departamento;
	
