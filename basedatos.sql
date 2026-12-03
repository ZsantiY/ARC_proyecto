
SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS arc_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE arc_db;


-- 1. DIRECCION GENERAL
CREATE TABLE direccion_general (
    id_direccion_general INT(11) AUTO_INCREMENT NOT NULL,
    nombre VARCHAR(150) NOT NULL,
    direccion VARCHAR(255) NOT NULL,
    nombreMunicipio VARCHAR(100) NOT NULL,
    telefono VARCHAR(20),

    CONSTRAINT pk_direccion_general PRIMARY KEY (id_direccion_general)
) ENGINE=InnoDB;


-- 2. REGIONALES
CREATE TABLE regionales (
    id_regional INT(11) AUTO_INCREMENT NOT NULL,
    id_direccion_general INT(11) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    codigo VARCHAR(20) NOT NULL,
    telefono VARCHAR(20),

    CONSTRAINT pk_regionales PRIMARY KEY (id_regional),
    CONSTRAINT fk_regionales_direccion_general FOREIGN KEY (id_direccion_general) REFERENCES direccion_general(id_direccion_general)
    ON UPDATE CASCADE
) ENGINE=InnoDB;


-- 3. CENTRO
CREATE TABLE centro (
    id_centro INT(11) AUTO_INCREMENT NOT NULL,
    id_regional INT(11) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(255) NOT NULL,
    telefono VARCHAR(50),

    CONSTRAINT pk_centro PRIMARY KEY (id_centro),
    CONSTRAINT fk_centro_regional FOREIGN KEY (id_regional) REFERENCES regionales(id_regional)
    ON UPDATE CASCADE
) ENGINE=InnoDB;


-- 4. ROL
CREATE TABLE rol (
    id_rol INT(11) AUTO_INCREMENT NOT NULL,
    nombre_rol VARCHAR(255) NOT NULL,

    CONSTRAINT pk_rol PRIMARY KEY (id_rol),
    CONSTRAINT uq_nombre_rol UNIQUE (nombre_rol)
) ENGINE=InnoDB;


-- 5. USUARIOS
CREATE TABLE usuarios (
    id_usuario INT(11) AUTO_INCREMENT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    telefono VARCHAR(50),
    numero_identificacion VARCHAR(30) NOT NULL,
    email VARCHAR(255) NOT NULL,
    password VARCHAR(255) NOT NULL,
    fecha DATETIME DEFAULT CURRENT_TIMESTAMP,
    id_rol INT(11) NOT NULL,
    activo TINYINT(1) DEFAULT 1,
    id_regional INT(11) NOT NULL,
    id_centro INT(11) NOT NULL,

    CONSTRAINT pk_usuarios PRIMARY KEY (id_usuario),
    CONSTRAINT uq_email UNIQUE (email),
    CONSTRAINT uq_numero_identificacion UNIQUE (numero_identificacion),
    CONSTRAINT fk_usuarios_rol FOREIGN KEY (id_rol) REFERENCES rol(id_rol)
    ON UPDATE CASCADE,
    CONSTRAINT fk_usuarios_regional FOREIGN KEY (id_regional) REFERENCES regionales(id_regional)
    ON UPDATE CASCADE,
    CONSTRAINT fk_usuarios_centro FOREIGN KEY (id_centro) REFERENCES centro(id_centro) 
    ON UPDATE CASCADE
) ENGINE=InnoDB;


-- 6. REGISTROS CALIFICADOS
CREATE TABLE registros_calificados (
    id_registro_calificado INT(11) AUTO_INCREMENT NOT NULL,
    id_programa INT(11) NOT NULL,
    id_centro INT(11) NOT NULL,
    id_usuario INT(11) NOT NULL,
    codigo_registro VARCHAR(200) UNIQUE,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    fecha_renovacion = DATE NOT NULL,
    fecha_1erAutoEva = DATE NOT NULL,
     fecha_2doAutoEva = DATE NOT NULL

    CONSTRAINT pk_registros_calificados PRIMARY KEY (id_registro_calificado),
    CONSTRAINT fk_registros_calificados_usuario FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
    ON UPDATE CASCADE,
    CONSTRAINT fk_registros_calificados_centro FOREIGN KEY (id_centro) REFERENCES centro(id_centro)
    ON UPDATE CASCADE
) ENGINE=InnoDB;


-- 7. AUTOEVALUACIONES
CREATE TABLE autoevaluaciones (
    id_autoevaluacion INT(11) AUTO_INCREMENT NOT NULL,
    id_usuario INT(11) NOT NULL,
    nombre_autoevaluacion VARCHAR(255) NOT NULL,

    CONSTRAINT pk_autoevaluaciones PRIMARY KEY (id_autoevaluacion),
    CONSTRAINT fk_autoevaluaciones_usuario FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
    ON UPDATE CASCADE
) ENGINE=InnoDB;


-- 8. CONDICIONES
CREATE TABLE condiciones (
    id_condicion INT(11) AUTO_INCREMENT NOT NULL,
    nombre_condicion VARCHAR(255) NOT NULL,

    CONSTRAINT pk_condiciones PRIMARY KEY (id_condicion)
) ENGINE=InnoDB;


-- 9. EVIDENCIAS (ITEMS)
CREATE TABLE evidencias (
    id_evidencia INT(11) AUTO_INCREMENT NOT NULL,
    nombre_evidencia VARCHAR(255) NOT NULL,

    CONSTRAINT pk_evidencias PRIMARY KEY (id_evidencia)
) ENGINE=InnoDB;


-- 10. EVIDENCIAS DOCUMENTALES
CREATE TABLE evidencias_documentales (
    id_evidencia_documental INT(11) AUTO_INCREMENT NOT NULL,
    id_autoevaluacion INT(11) NOT NULL,
    id_condicion INT(11) NOT NULL,
    id_usuario INT(11) NOT NULL,
    nombre_evidencia_documental VARCHAR(255) NOT NULL,

    CONSTRAINT pk_evidencias_documentales PRIMARY KEY (id_evidencia_documental),
    CONSTRAINT fk_evidencias_documentales_autoevaluacion FOREIGN KEY (id_autoevaluacion)
    REFERENCES autoevaluaciones(id_autoevaluacion)
    ON UPDATE CASCADE,
    CONSTRAINT fk_evidencias_documentales_condicion FOREIGN KEY (id_condicion) REFERENCES condiciones(id_condicion)
    ON UPDATE CASCADE,
    CONSTRAINT fk_evidencias_documentales_usuario FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
    ON UPDATE CASCADE
) ENGINE=InnoDB;


-- 11. PROGRAMAS
CREATE TABLE programas (
    id_programa INT(11) AUTO_INCREMENT NOT NULL,
    codigo VARCHAR(20) NOT NULL,
    nombre_programa VARCHAR(255) NOT NULL,

    CONSTRAINT pk_programas PRIMARY KEY (id_programa),
    CONSTRAINT uq_programa_codigo UNIQUE (codigo)
) ENGINE=InnoDB;


-- RELACIONAR REGISTROS CALIFICADOS CON PROGRAMAS
ALTER TABLE registros_calificados
ADD CONSTRAINT fk_registros_calificados_programa
FOREIGN KEY (id_programa)
REFERENCES programas(id_programa)
ON UPDATE CASCADE;


-- --------------------------------------------------------
-- INSERTAR DIRECCION GENERAL
-- --------------------------------------------------------
INSERT INTO direccion_general
(nombre, direccion, nombreMunicipio, telefono)
VALUES
('Dirección General SENA', 'Calle 57 No. 8-69', 'Bogotá D.C.', '6015461500');


-- --------------------------------------------------------
-- INSERTAR REGIONALES
-- --------------------------------------------------------
INSERT INTO regionales
(id_direccion_general, nombre, codigo, telefono)
VALUES
(1, 'Regional Cauca', 'REG-CAU', NULL),
(1, 'Regional Valle', 'REG-VAL', NULL),
(1, 'Regional Antioquia', 'REG-ANT', NULL);


-- --------------------------------------------------------
-- INSERTAR CENTROS
-- --------------------------------------------------------
INSERT INTO centro
(id_regional, nombre, direccion, telefono)
VALUES
(1, 'Centro Agropecuario', 'SENA NORTE', NULL),
(1, 'Centro de Teleinformática y Producción Industrial', 'SENA NORTE', NULL),
(1, 'Centro de Comercio y Servicios', 'SENA NORTE', NULL);


-- --------------------------------------------------------
-- INSERTAR ROLES
-- --------------------------------------------------------
INSERT INTO rol (nombre_rol) VALUES
('Instructor'),
('Instructor SENNOVA'),
('Coordinador de Formación'),
('Coordinador Académico'),
('Coordinador Administración Educativa'),
('Subdirector'),
('Aseguramiento de Calidad'),
('Aprendiz'),
('Egresado'),
('EPC'),
('ENI'),
('SIGA'),
('Dinamizador SENNOVA'),
('Dinamizador Planeación'),
('Profesional Diseño Curricular'),
('Etapa Productiva'),
('Líder Contrato de Aprendizaje'),
('Profesional Bienestar al Aprendiz'),
('Líder Emprendimiento')
('Aseguramiento de Calidad Direccion General'),;


-- --------------------------------------------------------
-- INSERTAR PROGRAMAS
-- --------------------------------------------------------
INSERT INTO programas (codigo, nombre_programa) VALUES
('228118', 'Análisis y Desarrollo de Software'),
('228142', 'Implementación y Mantenimiento de Sistemas Informáticos'),
('228185', 'Gestión de Redes de Datos'),
('228120', 'Implementación y Gestión de Bases de Datos'),
('133100', 'Gestión Contable y de Información Financiera'),
('122115', 'Gestión Administrativa'),
('121105', 'Gestión Logística'),
('230101', 'Seguridad y Salud en el Trabajo'),
('821221', 'Producción Agropecuaria Ecológica'),
('821222', 'Gestión de Empresas Agropecuarias'),
('821223', 'Producción Ganadera'),
('821224', 'Acuicultura'),
('821225', 'Gestión de Recursos Naturales'),
('821226', 'Control Ambiental'),
('821227', 'Procesamiento de Alimentos');


-- --------------------------------------------------------
-- INSERTAR CONDICIONES
-- --------------------------------------------------------
INSERT INTO condiciones (nombre_condicion) VALUES
('Denominación del programa'),
('Justificación'),
('Aspectos curriculares'),
('Organización de actividades académicas'),
('Investigación, innovación y creación'),
('Relación con el sector externo'),
('Profesores (instructores)'),
('Medios educativos'),
('Infraestructura física y tecnológica');
