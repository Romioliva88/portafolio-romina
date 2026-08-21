CREATE DATABASE IF NOT EXISTS portafolio_romina;

USE portafolio_romina;

CREATE TABLE IF NOT EXISTS proyectos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255) NOT NULL,
    tecnologia VARCHAR(150) NOT NULL
);

CREATE TABLE IF NOT EXISTS habilidades (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    nivel VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS mensajes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(150) NOT NULL,
    mensaje TEXT NOT NULL,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO proyectos (nombre, descripcion, tecnologia)
VALUES
(
    'Sistema de gestión para barbería',
    'Aplicación para gestionar reservas, clientes, profesionales, servicios y caja.',
    'Flutter, Firebase, Firestore'
),
(
    'Sistema Escolar',
    'Proyecto para organizar información escolar y datos académicos.',
    'HTML, CSS, JavaScript'
),
(
    'Sistema de Inventario',
    'Aplicación para registrar productos y controlar stock.',
    'JavaScript, Bootstrap, Base de datos'
);

INSERT INTO habilidades (nombre, nivel)
VALUES
('HTML', 'En aprendizaje'),
('CSS', 'En aprendizaje'),
('JavaScript', 'En aprendizaje'),
('Bootstrap', 'En aprendizaje'),
('Flutter', 'En aprendizaje'),
('Firebase', 'En aprendizaje');