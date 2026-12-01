CREATE DATABASE IF NOT EXISTS arc_db;
use arc_db;

CREATE TABLE direccion_general(
    id_direccion_general         int(11) auto_increment not null,
    nombre      varchar(150) not null,
    direccion   varchar(255) not null,
    nombreMunicipio   varchar(10) not null,
    telefono    varchar(20) not null,
    CONSTRAINT pk_direccion_general PRIMARY KEY(id_direccion_general)
)ENGINE=InnoDb;

CREATE TABLE regionales(
    id_regional         int(11) auto_increment not null,
    nombre      varchar(100) not null,
    codigo   varchar(255) not null,
    telefono    varchar(255) not null,
    CONSTRAINT pk_regionales PRIMARY KEY(id_regional),
    CONSTRAINT fk_regionales_direccion_general FOREIGN KEY(id_direccion_general) REFERENCES direccion_general(id_direccion_general) 
)ENGINE=InnoDb;

CREATE TABLE centro(
    id_centro          int(11) auto_increment not null,
    id_regional        int(11) not null,
    nombre      varchar(100) not null,
    direccion   varchar(255) not null,
    telefono    varchar(255) not null,
    CONSTRAINT pk_centro PRIMARY KEY(id_centro),
    CONSTRAINT fk_centro_regional FOREIGN KEY(id_regional) REFERENCES regionales(id_regional)
)ENGINE=InnoDb;

CREATE TABLE usuarios(
    id_usuario          int(25) auto_increment not null,
    nombre      varchar(100),
    telefono    varchar(50) not null,
    numero_identificacion    varchar(500) not null,
    email       varchar(255) not null,
    password    varchar(255) not null,
    fecha       date not null,
    id_cargo    int(25) not null,
    activo     boolean not null,
    id_centro   int(25) not null,
    CONSTRAINT pk_usuarios PRIMARY KEY(id_usuario),
    CONSTRAINT uq_email UNIQUE(email)
)EMGINE=InnoDb;

CREATE TABLE rol(
    id_rol      int(25) auto_increment not null,
    id_usuario  int(25) not null,
    nombre_rol   varchar(255) not null,
    CONSTRAINT pk_rol PRIMARY KEY(id_rol),
    CONSTRAINT fk_rol_usuario FOREIGN KEY(id_usuario) REFERENCES usuarios(id_usuario)
)ENGINE=InnoDB

INSERT INTO rol (nombre_rol) VALUES
('Aseguramiento de calidad'),
('Coordinador'),
('Evaluador');


CREATE TABLE cargo(
    id_cargo        int(25) auto_increment not null,
    id_usuario      int(25) not null,
    nombre_cargo    varchar(255) not null,
    CONSTRAINT pk_cargo PRIMARY KEY(id_cargo),
    CONSTRAINT fk_cargo_usuario FOREIGN KEY(id_usuario) REFERENCES usuarios(id_usuario)
)ENGINE=InnoDB;

INSERT INTO cargo (nombre_cargo) VALUES
('Aprendiz'),
('Instructor'),
('Lider de programa');


CREATE TABLE registros_calificados(
    id_registro_calificado        int(25) auto_increment not null,
    id_usuario                    int(25) not null,
    nombre_registro_calificado    varchar(255) not null,
    CONSTRAINT pk_registros_calificados PRIMARY KEY(id_registro_calificado),
    CONSTRAINT fk_registros_calificados_usuario FOREIGN KEY(id_usuario) REFERENCES usuarios(id)
)ENGINE=InnoDB;


CREATE TABLE autoevaluaciones(
    id_autoevaluacion        int(25) auto_increment not null,
    id_usuario               int(25) not null,
    nombre_autoevaluacion    varchar(255) not null,
    CONSTRAINT pk_autoevaluaciones PRIMARY KEY(id_autoevaluacion),
    CONSTRAINT fk_autoevaluaciones_usuario FOREIGN KEY(id_usuario) REFERENCES usuarios(id)
)ENGINE=InnoDB;

CREATE TABLE condiciones(
    id_condicion        int(25) auto_increment not null,
    id_usuario          int(25) not null,
    nombre_condicion    varchar(255) not null,
    CONSTRAINT pk_condiciones PRIMARY KEY(id_condicion),
    CONSTRAINT fk_condiciones_usuario FOREIGN KEY(id_usuario) REFERENCES usuarios(id)
)ENGINE=InnoDB;

CREATE TABLE evidencias(
    id_evidencia        int(25) auto_increment not null,
    id_usuario          int(25) not null,
    nombre_evidencia    varchar(255) not null,
    CONSTRAINT pk_evidencias PRIMARY KEY(id_evidencia),
    CONSTRAINT fk_evidencias_usuario FOREIGN KEY(id_usuario) REFERENCES usuarios(id)
)ENGINE=InnoDB;

CREATE TABLE evidencias_documentales(
    id_evidencia_documental        int(25) auto_increment not null,
    id_usuario                     int(25) not null,
    nombre_evidencia_documental    varchar(255) not null,
    CONSTRAINT pk_evidencias_documentales PRIMARY KEY(id_evidencia_documental),
    CONSTRAINT fk_evidencias_documentales_usuario FOREIGN KEY(id_usuario) REFERENCES usuarios(id)
)ENGINE=InnoDB;

CREATE TABLE programas(
    id_programa         int(25) auto_increment not null,
    id_usuario          int(25) not null,
    nombre_programa     varchar(255) not null,
    CONSTRAINT pk_programas PRIMARY KEY(id_programa),
    CONSTRAINT fk_programas_usuario FOREIGN KEY(id_usuario) REFERENCES usuarios(id)
)ENGINE=InnoDB;