
CREATE DATABASE IF NOT EXISTS arc_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE arc_db;

-- 1. DIRECCION GENERAL
CREATE TABLE direccion_general (
    id_direccion_general INT AUTO_INCREMENT NOT NULL,
    nombre VARCHAR(150) NOT NULL,
    direccion VARCHAR(255) NOT NULL,
    nombreMunicipio VARCHAR(100) NOT NULL,
    telefono VARCHAR(20),

    CONSTRAINT pk_direccion_general
    PRIMARY KEY (id_direccion_general)
) ENGINE=InnoDB;


-- 2. REGIONALES
CREATE TABLE regionales (
    id_regional INT AUTO_INCREMENT NOT NULL,
    id_direccion_general INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    codigo VARCHAR(20) NOT NULL,
    telefono VARCHAR(20),

    CONSTRAINT pk_regionales
    PRIMARY KEY (id_regional),

    CONSTRAINT fk_regionales_direccion_general
    FOREIGN KEY (id_direccion_general)
    REFERENCES direccion_general(id_direccion_general)
    ON UPDATE CASCADE
) ENGINE=InnoDB;


-- 3. CENTRO
CREATE TABLE centro (
    id_centro INT AUTO_INCREMENT NOT NULL,
    id_regional INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(255) NOT NULL,
    telefono VARCHAR(50),

    CONSTRAINT pk_centro
    PRIMARY KEY (id_centro),

    CONSTRAINT fk_centro_regional
    FOREIGN KEY (id_regional)
    REFERENCES regionales(id_regional)
    ON UPDATE CASCADE
) ENGINE=InnoDB;


-- 4. ROL
CREATE TABLE rol (
    id_rol INT AUTO_INCREMENT NOT NULL,
    nombre_rol VARCHAR(255) NOT NULL,

    CONSTRAINT pk_rol
    PRIMARY KEY (id_rol),

    CONSTRAINT uq_nombre_rol
    UNIQUE (nombre_rol)
) ENGINE=InnoDB;


-- 5. CARGO
CREATE TABLE cargo (
    id_cargo INT AUTO_INCREMENT NOT NULL,
    id_rol INT NOT NULL,
    nombre_cargo VARCHAR(255) NOT NULL,

    CONSTRAINT pk_cargo
    PRIMARY KEY (id_cargo),

    CONSTRAINT uq_cargo_rol
    UNIQUE (id_cargo, id_rol),

    CONSTRAINT uq_nombre_cargo_rol
    UNIQUE (nombre_cargo, id_rol),

    CONSTRAINT fk_cargo_rol
    FOREIGN KEY (id_rol)
    REFERENCES rol(id_rol)
    ON UPDATE CASCADE
) ENGINE=InnoDB;


-- 6. USUARIOS
CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    telefono VARCHAR(50),
    numero_identificacion VARCHAR(30) NOT NULL,
    email VARCHAR(255) NOT NULL,
    password VARCHAR(255) NOT NULL,
    fecha DATETIME DEFAULT CURRENT_TIMESTAMP,
    id_rol INT NOT NULL,
    id_cargo INT DEFAULT NULL,
    activo TINYINT(1) DEFAULT 1,
    id_centro INT NOT NULL,

    CONSTRAINT pk_usuarios
    PRIMARY KEY (id_usuario),

    CONSTRAINT uq_email
    UNIQUE (email),

    CONSTRAINT uq_numero_identificacion
    UNIQUE (numero_identificacion),

    CONSTRAINT fk_usuarios_rol
    FOREIGN KEY (id_rol)
    REFERENCES rol(id_rol)
    ON UPDATE CASCADE,

    CONSTRAINT fk_usuarios_cargo_rol
    FOREIGN KEY (id_cargo, id_rol)
    REFERENCES cargo(id_cargo, id_rol)
    ON UPDATE CASCADE,

    CONSTRAINT fk_usuarios_centro
    FOREIGN KEY (id_centro)
    REFERENCES centro(id_centro)
    ON UPDATE CASCADE
) ENGINE=InnoDB;


-- 7. REGISTROS CALIFICADOS
CREATE TABLE registros_calificados (
    id_registro_calificado INT AUTO_INCREMENT NOT NULL,
    id_usuario INT NOT NULL,
    nombre_registro_calificado VARCHAR(255) NOT NULL,

    CONSTRAINT pk_registros_calificados
    PRIMARY KEY (id_registro_calificado),

    CONSTRAINT fk_registros_calificados_usuario
    FOREIGN KEY (id_usuario)
    REFERENCES usuarios(id_usuario)
    ON UPDATE CASCADE
) ENGINE=InnoDB;


-- 8. AUTOEVALUACIONES
CREATE TABLE autoevaluaciones (
    id_autoevaluacion INT AUTO_INCREMENT NOT NULL,
    id_usuario INT NOT NULL,
    nombre_autoevaluacion VARCHAR(255) NOT NULL,

    CONSTRAINT pk_autoevaluaciones
    PRIMARY KEY (id_autoevaluacion),

    CONSTRAINT fk_autoevaluaciones_usuario
    FOREIGN KEY (id_usuario)
    REFERENCES usuarios(id_usuario)
    ON UPDATE CASCADE
) ENGINE=InnoDB;


-- 9. CONDICIONES
CREATE TABLE condiciones (
    id_condicion INT AUTO_INCREMENT NOT NULL,
    id_usuario INT NOT NULL,
    nombre_condicion VARCHAR(255) NOT NULL,

    CONSTRAINT pk_condiciones
    PRIMARY KEY (id_condicion),

    CONSTRAINT fk_condiciones_usuario
    FOREIGN KEY (id_usuario)
    REFERENCES usuarios(id_usuario)
    ON UPDATE CASCADE
) ENGINE=InnoDB;


-- 10. EVIDENCIAS
CREATE TABLE evidencias (
    id_evidencia INT AUTO_INCREMENT NOT NULL,
    id_usuario INT NOT NULL,
    nombre_evidencia VARCHAR(255) NOT NULL,

    CONSTRAINT pk_evidencias
    PRIMARY KEY (id_evidencia),

    CONSTRAINT fk_evidencias_usuario
    FOREIGN KEY (id_usuario)
    REFERENCES usuarios(id_usuario)
    ON UPDATE CASCADE
) ENGINE=InnoDB;


-- 11. EVIDENCIAS DOCUMENTALES
CREATE TABLE evidencias_documentales (
    id_evidencia_documental INT AUTO_INCREMENT NOT NULL,
    id_usuario INT NOT NULL,
    nombre_evidencia_documental VARCHAR(255) NOT NULL,

    CONSTRAINT pk_evidencias_documentales
    PRIMARY KEY (id_evidencia_documental),

    CONSTRAINT fk_evidencias_documentales_usuario
    FOREIGN KEY (id_usuario)
    REFERENCES usuarios(id_usuario)
    ON UPDATE CASCADE
) ENGINE=InnoDB;


-- 12. PROGRAMAS
CREATE TABLE programas (
    id_programa INT AUTO_INCREMENT NOT NULL,
    id_usuario INT NOT NULL,
    nombre_programa VARCHAR(255) NOT NULL,

    CONSTRAINT pk_programas
    PRIMARY KEY (id_programa),

    CONSTRAINT fk_programas_usuario
    FOREIGN KEY (id_usuario)
    REFERENCES usuarios(id_usuario)
    ON UPDATE CASCADE
) ENGINE=InnoDB;


-- INSERTAR ROLES
INSERT INTO rol (nombre_rol) VALUES
('Aseguramiento de calidad'),
('Coordinador'),
('Evaluador');


-- INSERTAR CARGOS
INSERT INTO cargo (id_rol, nombre_cargo) VALUES
(3, 'Aprendiz'),
(3, 'Instructor'),
(3, 'Lider de programa');
