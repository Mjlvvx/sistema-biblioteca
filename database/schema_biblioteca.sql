CREATE DATABASE biblioteca_universidad;

USE biblioteca_universidad;

CREATE TABLE usuario (
    id INT PRIMARY KEY NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    primer_apellido VARCHAR(50) NOT NULL,
    segundo_apellido VARCHAR(50) NULL,
    correo_electronico VARCHAR(100) UNIQUE NOT NULL,
    n_telefonico VARCHAR(15) NOT NULL
);

CREATE TABLE estudiante (
    id INT PRIMARY KEY NOT NULL,
    carrera VARCHAR(100) NOT NULL,
    n_carnet VARCHAR(20) UNIQUE NOT NULL,
    estado_academico VARCHAR(20) NOT NULL,
    vencimiento_carnet DATE NOT NULL,
    CONSTRAINT estudiante_usuario FOREIGN KEY (id) REFERENCES usuario (id)
);

CREATE TABLE profesor (
    id INT PRIMARY KEY NOT NULL,
    facultad VARCHAR(100) NOT NULL,
    CONSTRAINT profesor_usuario FOREIGN KEY (id) REFERENCES usuario (id)
);

CREATE TABLE personal_admin (
    id INT PRIMARY KEY NOT NULL,
    cargo VARCHAR(30) NOT NULL,
    CONSTRAINT personal_admin_usuario FOREIGN KEY (id) REFERENCES usuario (id)
);

CREATE TABLE bibliotecario (
    id INT PRIMARY KEY NOT NULL,
    CONSTRAINT bibliotecario_usuario FOREIGN KEY (id) REFERENCES usuario (id)
);

CREATE TABLE auxiliar (
    id INT PRIMARY KEY NOT NULL,
    CONSTRAINT auxiliar_usuario FOREIGN KEY (id) REFERENCES usuario (id)
);

CREATE TABLE libro (
    id INT PRIMARY KEY NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    isbn VARCHAR(20) UNIQUE NOT NULL,
    anio_publicacion INT,
    categoria VARCHAR(150),
    editorial VARCHAR(100) NOT NULL
);

CREATE TABLE ejemplar (
    id INT PRIMARY KEY NOT NULL,
    estado_ejemplar VARCHAR(30) NOT NULL,
    ubicacion VARCHAR(50) NOT NULL,
    id_asociado INT NOT NULL,
    CONSTRAINT ejemplar_libro FOREIGN KEY (id_asociado) REFERENCES libro (id)
);

CREATE TABLE prestamo (
    id INT PRIMARY KEY NOT NULL,
    fecha_prestamo DATE NOT NULL,
    fecha_limite DATE NOT NULL,
    estado_prestamo VARCHAR(100) NOT NULL,
    id_usuario INT NOT NULL,
    id_ejemplar INT NOT NULL,
    CONSTRAINT prestamo_usuario FOREIGN KEY (id_usuario) REFERENCES usuario (id),
    CONSTRAINT prestamo_ejemplar FOREIGN KEY (id_ejemplar) REFERENCES ejemplar (id)
);

CREATE TABLE autor (
    id INT PRIMARY KEY NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    primer_apellido VARCHAR(50) NOT NULL,
    segundo_apellido VARCHAR(50) NULL
);

CREATE TABLE multa (
    id INT PRIMARY KEY NOT NULL,
    id_usuario INT NOT NULL,
    dias_atraso INT NOT NULL,
    importe_multa DECIMAL(10,2) NOT NULL,
    estado_pago VARCHAR(100) NOT NULL,
    CONSTRAINT multa_usuario FOREIGN KEY (id_usuario) REFERENCES usuario (id)
);

CREATE TABLE devolucion (
    id INT PRIMARY KEY NOT NULL,
    fecha_devolucion DATE NOT NULL,
    id_prestamo_asociado INT NOT NULL,
    CONSTRAINT devolucion_prestamo FOREIGN KEY (id_prestamo_asociado) REFERENCES prestamo (id)
);