use database juan_practica
-- BD Sistema ventas

CREATE DATABASE SistemaVentas;
GO

USE SistemaVentas;

-- Crear tabla de Clientes
CREATE TABLE Clientes (
    ClienteID INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(50),
    Apellido VARCHAR(50),
    Email VARCHAR(50),
    Telefono INT
);

-- Crear tabla Productos
CREATE TABLE Productos (
    ProductoID INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(50),
    Precio DECIMAL(10,2),
    Stock INT,
    CategoriaID INT,
    FOREIGN KEY (CategoriaID) REFERENCES Categorias(CategoriaID)
);

-- Crear tabla Categorias
CREATE TABLE Categorias (
    CategoriaID INT PRIMARY KEY IDENTITY(1,1),
    NombreCategoria VARCHAR(50)
);

-- Crear tabla Pedidos
CREATE TABLE Pedidos (
    PedidoID INT PRIMARY KEY IDENTITY(1,1),
    Fecha DATE,
    Total DECIMAL(10,2),
    ClienteID INT,
    FOREIGN KEY (ClienteID) REFERENCES Clientes(ClienteID)
);

-- Crear tabla DetallesPedidos
CREATE TABLE Detalle_Pedidos (
    DetalleID INT PRIMARY KEY IDENTITY(1,1),
    Cantidad INT,
    PrecioUnitario DECIMAL(10,2),
    PedidoID INT,
    ProductoID INT,
    FOREIGN KEY (PedidoID) REFERENCES Pedidos(PedidoID),
    FOREIGN KEY (ProductoID) REFERENCES Productos(ProductoID)
);
-----------------------------------------------------------------
-- BD Sistema Educativo

CREATE DATABASE SistemaEducativo;
GO

USE SistemaEducativo;

-- Crear tabla de Alumnos
CREATE TABLE Alumnos (
    AlumnoID INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(50),
    Apellido VARCHAR(50),
    DNI INT,
    Email VARCHAR(50)
);

-- Crear tabla Profesores
CREATE TABLE Profesores (
    ProfesorID INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(50),
    Apellido VARCHAR(50),
    Titulo VARCHAR(100)
);

-- Crear tabla Cursos
CREATE TABLE Cursos (
    CursoID INT PRIMARY KEY IDENTITY(1,1),
    NombreCurso VARCHAR(50),
    Año INT,
    ProfesorID INT,
    FOREIGN KEY (ProfesorID) REFERENCES Profesores(ProfesorID)
);

-- Crear tabla Materias
CREATE TABLE Materias (
    MateriaID INT PRIMARY KEY IDENTITY(1,1),
    NombreMateria VARCHAR(100),
    CargaHoraria INT,
    CursoID INT,
    FOREIGN KEY (CursoID) REFERENCES Cursos(CursoID)
);

-- Crear tabla Inscripciones
CREATE TABLE Inscripciones (
    IdInscripcion INT PRIMARY KEY IDENTITY(1,1),
    FechaInscripcion DATE,
    AlumnoID INT,
    CursoID INT,
    FOREIGN KEY (AlumnoID) REFERENCES Alumnos(AlumnoID),
    FOREIGN KEY (CursoID) REFERENCES Cursos(CursoID)
);

------------------------------------------------------------------

-- BD Sistema Hospitalario

CREATE DATABASE SistemaHospital;
GO

USE SistemaHospital;

-- Crear tabla de Pacientes
CREATE TABLE Pacientes (
    PacienteID INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(50),
    Apellido VARCHAR(50),
    DNI INT,
    FechaNacimiento DATE
);

-- Crear tabla Medicos
CREATE TABLE Medicos (
    MedicoID INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(50),
    Apellido VARCHAR(50),
    EspecialidadId INT,
    FOREIGN KEY (EspecialidadId) REFERENCES Especialidades(EspecialidadId)
);

-- Crear tabla Especialidades
CREATE TABLE Especialidades (
    EspecialidadID INT PRIMARY KEY IDENTITY(1,1),
    NombreEspecialidad VARCHAR(100)
);

-- Crear tabla Turnos
CREATE TABLE Turnos (
    Turno INT PRIMARY KEY IDENTITY(1,1),
    Fecha DATE,
    Hora TIME,
    PacienteID INT,
    MedicoID INT,
    FOREIGN KEY (PacienteID) REFERENCES Pacientes(PacienteID),
    FOREIGN KEY (MedicoID) REFERENCES Medicos(MedicoID)
);

-- Crear tabla Historias Clinicas
CREATE TABLE Historias_Clinicas (
    HistoriaID INT PRIMARY KEY IDENTITY(1,1),
    Diagnostico VARCHAR(100),
    Tratamiento VARCHAR(100),
    Fecha DATE,
    PacienteID INT,
    FOREIGN KEY (PacienteID) REFERENCES Pacientes(PacienteID)
);