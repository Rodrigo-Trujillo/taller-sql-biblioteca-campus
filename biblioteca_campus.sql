-- =====================================================
-- Ejercicio 2. Biblioteca Campus
-- Estudiante: Rodrigo Andrés Trujillo Cortés
-- =====================================================

-- ===== PARTE 1. DDL =====
DROP DATABASE IF EXISTS biblioteca_campus;
CREATE DATABASE biblioteca_campus;
USE biblioteca_campus;

CREATE TABLE autor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    nacionalidad VARCHAR(50)
);

CREATE TABLE libro (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    genero VARCHAR(50),
    anio INT,
    id_autor INT NOT NULL,
    CONSTRAINT fk_libro_autor FOREIGN KEY (id_autor) REFERENCES autor(id)
);

-- socio se crea SIN clave primaria
CREATE TABLE socio (
    id INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    programa VARCHAR(100),
    telefono VARCHAR(10)
);

ALTER TABLE socio ADD PRIMARY KEY (id);
ALTER TABLE socio MODIFY telefono VARCHAR(15);
ALTER TABLE libro ADD COLUMN ejemplares INT DEFAULT 1;

CREATE TABLE prestamo (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_libro INT NOT NULL,
    id_socio INT NOT NULL,
    fecha_prestamo DATE NOT NULL,
    fecha_devolucion DATE NULL,   -- NULL = aún no devuelto
    CONSTRAINT fk_prestamo_libro FOREIGN KEY (id_libro) REFERENCES libro(id),
    CONSTRAINT fk_prestamo_socio FOREIGN KEY (id_socio) REFERENCES socio(id)
);

-- ===== PARTE 2. DML =====
-- 2.1 INSERT (orden: autor → libro → socio → prestamo)
INSERT INTO autor (id, nombre, nacionalidad) VALUES
(1, 'Gabriel García Márquez', 'Colombiana'),
(2, 'Isabel Allende', 'Chilena'),
(3, 'Julio Cortázar', 'Argentina'),
(4, 'Carlos Fuentes', 'Mexicana'),
(5, 'Robert C. Martin', 'Estadounidense');

INSERT INTO libro (id, titulo, genero, anio, id_autor, ejemplares) VALUES
(101, 'La muerte de Artemio Cruz', 'Novela', 1962, 4, 2),
(102, 'Rayuela', 'Novela', 1963, 3, 2),
(103, 'Cien años de soledad', 'Novela', 1967, 1, 3),
(104, 'La casa de los espíritus', 'Novela', 1982, 2, 1),
(105, 'El amor en los tiempos del cólera', 'Novela', 1985, 1, 3),
(106, 'Eva Luna', 'Novela', 1987, 2, 2),
(107, 'Crónica de una muerte anunciada', 'Novela', 1981, 1, 1),
(108, 'Clean Code', 'Tecnología', 2008, 5, 4),
(109, 'Clean Architecture', 'Tecnología', 2017, 5, 2);

INSERT INTO socio (id, nombre, programa, telefono) VALUES
(1, 'Carlos Ramírez', 'Ingeniería de Sistemas', '3001112233'),
(2, 'Laura Gómez', 'Derecho', '3012223344'),
(3, 'Marta Pérez', 'Medicina', '3023334455'),
(4, 'Jorge Torres', 'Ingeniería Civil', '3104445566'),
(5, 'Sofía Rojas', 'Psicología', '3115556677'),
(6, 'Andrés Castro', 'Administración', '3206667788');

INSERT INTO prestamo (id_libro, id_socio, fecha_prestamo, fecha_devolucion) VALUES
(103, 2, '2026-09-01', '2026-09-10'),
(101, 3, '2026-09-05', '2026-09-15'),
(108, 4, '2026-10-02', NULL),
(104, 5, '2026-10-05', '2026-10-12'),
(102, 1, '2026-10-20', NULL),
(105, 6, '2026-10-08', '2026-10-20'),
(106, 2, '2026-10-15', '2026-10-25'),
(109, 1, '2026-11-03', NULL),
(103, 5, '2026-11-10', NULL),
(107, 3, '2026-10-28', '2026-11-05'),
(105, 2, '2026-11-20', NULL),
(108, 6, '2026-09-20', '2026-09-30');

-- Desactiva el modo seguro de Workbench (permite el UPDATE por genero)
SET SQL_SAFE_UPDATES = 0;

-- 2.2 Carlos devolvió "Rayuela" el 2026-11-16
UPDATE prestamo SET fecha_devolucion = '2026-11-16' WHERE id = 5;

-- 2.3 Teléfono de Jorge (socio 4)
UPDATE socio SET telefono = '+573186665544' WHERE id = 4;

-- 2.4 Un ejemplar más a cada libro de Tecnología (una sola sentencia)
UPDATE libro SET ejemplares = ejemplares + 1 WHERE genero = 'Tecnología';

-- 2.5 Retiro de Andrés (socio 6): primero sus préstamos, luego el socio
-- El orden importa: la FK de prestamo impide borrar un socio con préstamos
-- (error 1451, integridad referencial).
DELETE FROM prestamo WHERE id_socio = 6;
DELETE FROM socio WHERE id = 6;

SET SQL_SAFE_UPDATES = 1;

-- ===== PARTE 3. DQL =====
-- Q1 Libros publicados antes de 1980, del más antiguo al más reciente
SELECT * FROM libro WHERE anio < 1980 ORDER BY anio ASC;

-- Q2 Novelas publicadas en 1980 o después
SELECT * FROM libro WHERE genero = 'Novela' AND anio >= 1980;

-- Q3 Libros que no son novelas o tienen 3 ejemplares o más
SELECT * FROM libro WHERE NOT genero = 'Novela' OR ejemplares >= 3;

-- Q4 Préstamos pendientes por devolver
SELECT * FROM prestamo WHERE fecha_devolucion IS NULL;

-- ===== VERIFICACIÓN =====
SHOW TABLES;
DESCRIBE autor;
DESCRIBE libro;
DESCRIBE socio;
DESCRIBE prestamo;