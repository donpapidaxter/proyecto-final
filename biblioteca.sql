CREATE DATABASE sistema_biblioteca;
USE sistema_biblioteca;

CREATE TABLE roles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE categorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE libros (
    id INT AUTO_INCREMENT PRIMARY KEY,
    codigo VARCHAR(50) UNIQUE NOT NULL,
    titulo VARCHAR(255) NOT NULL,
    autor VARCHAR(150) NOT NULL,
    editorial VARCHAR(150) NOT NULL,
    anio_publicacion INT NOT NULL,
    id_categoria INT NOT NULL,
    url_archivo VARCHAR(255) NOT NULL,
    tamano_mb DECIMAL(5,2) NOT NULL,
    fecha_subida TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_categoria) REFERENCES categorias(id) ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_completo VARCHAR(150) NOT NULL,
    correo VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    id_rol INT NOT NULL,
    carnet VARCHAR(20) UNIQUE NULL, 
    carrera VARCHAR(100) NULL,
    codigo_docente VARCHAR(20) UNIQUE NULL,
    estado ENUM('activo', 'desactivo') DEFAULT 'activo',
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_rol) REFERENCES roles(id) ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE prestamos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_libro INT NOT NULL,
    fecha_acceso TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    tipo_accion ENUM('lectura_en_linea', 'descarga') NOT NULL,
    ip_origen VARCHAR(45) NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_libro) REFERENCES libros(id) ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO roles (id, nombre) VALUES 
(1, 'Administrador'), 
(2, 'Personal'), 
(3, 'Docente'), 
(4, 'Estudiante'),
(5, 'Usuario');

INSERT INTO categorias (nombre) VALUES 
('Desarrollo de Software'), 
('Sistemas Operativos'), 
('Seguridad Informática'),
('Bases de Datos');