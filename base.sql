-- =========================================================================
-- 1. CREACIÓN DE LAS TABLAS (Estructura de la Base de Datos)
-- =========================================================================

-- Tabla de Autores
CREATE TABLE Autores (
    id_autor INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    nacionalidad VARCHAR(50),
    fecha_nacimiento DATE
);

-- Tabla de Obras (Depende de Autores)
CREATE TABLE Obras (
    id_obra INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    id_autor INT,
    sinopsis TEXT,
    genero VARCHAR(50),
    duracion_minutos INT,
    anio_estreno INT,
    FOREIGN KEY (id_autor) REFERENCES Autores(id_autor) ON DELETE SET NULL
);

-- Tabla de Personajes (Depende de Obras)
CREATE TABLE Personajes (
    id_personaje INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion_rol TEXT,
    id_obra INT NOT NULL,
    FOREIGN KEY (id_obra) REFERENCES Obras(id_obra) ON DELETE CASCADE
);

-- Tabla de Elenco / Actores
CREATE TABLE Actores (
    id_actor INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    telefono VARCHAR(20),
    email VARCHAR(100) UNIQUE
);

-- Tabla de Relación: Reparto (Une Actores y Personajes de forma directa)
CREATE TABLE Reparto (
    id_actor INT,
    id_personaje INT,
    PRIMARY KEY (id_actor, id_personaje),
    FOREIGN KEY (id_actor) REFERENCES Actores(id_actor) ON DELETE CASCADE,
    FOREIGN KEY (id_personaje) REFERENCES Personajes(id_personaje) ON DELETE CASCADE
);

-- Tabla de Funciones (Depende de Obras)
CREATE TABLE Funciones (
    id_funcion INT AUTO_INCREMENT PRIMARY KEY,
    id_obra INT NOT NULL,
    fecha_hora DATETIME NOT NULL,
    lugar_sala VARCHAR(100) NOT NULL,
    precio_entrada DECIMAL(10,2) NOT NULL,
    aforo INT NOT NULL,
    FOREIGN KEY (id_obra) REFERENCES Obras(id_obra) ON DELETE CASCADE
);


-- =========================================================================
-- 2. CONSULTAS DE REPARTO (Uso de JOINs)
-- =========================================================================

-- Consulta A: Buscar el reparto completo filtrando por el ID de la función
SELECT 
    f.id_funcion,
    o.titulo AS obra_titulo,
    f.fecha_hora,
    p.nombre AS personaje,
    p.descripcion_rol AS rol,
    CONCAT(a.nombre, ' ', a.apellido) AS actor_nombre
FROM Funciones f
JOIN Obras o ON f.id_obra = o.id_obra
JOIN Personajes p ON o.id_obra = p.id_obra
JOIN Reparto r ON p.id_personaje = r.id_personaje
JOIN Actores a ON r.id_actor = a.id_actor
WHERE f.id_funcion = 1 -- <--- Cambia este número por el ID que busques
ORDER BY p.nombre ASC;


-- Consulta B: Buscar el reparto filtrando por Título de Obra y Fecha
SELECT 
    f.fecha_hora,
    f.lugar_sala,
    o.titulo AS obra_titulo,
    p.nombre AS personaje,
    CONCAT(a.nombre, ' ', a.apellido) AS actor_nombre
FROM Funciones f
JOIN Obras o ON f.id_obra = o.id_obra
JOIN Personajes p ON o.id_obra = p.id_obra
JOIN Reparto r ON p.id_personaje = r.id_personaje
JOIN Actores a ON r.id_actor = a.id_actor
WHERE o.titulo LIKE '%Hamlet%'            -- <--- Cambia el texto para buscar otra obra
  AND DATE(f.fecha_hora) = '2026-05-25'   -- <--- Cambia la fecha de la función
ORDER BY p.nombre ASC;