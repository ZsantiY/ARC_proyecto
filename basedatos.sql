-- =============================================================
-- BASE DE DATOS: arc_db
-- Sistema de Autoevaluación de Registros Calificados (ARC)
-- Compatible: MariaDB 10.5+ / MySQL 5.7+
-- =============================================================

SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS arc_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE arc_db;


-- =============================================================
-- 1. DIRECCION GENERAL
-- =============================================================
CREATE TABLE direccion_general (
    id_direccion_general INT(11) AUTO_INCREMENT NOT NULL,
    nombre VARCHAR(150) NOT NULL,
    direccion VARCHAR(255) NOT NULL,
    nombreMunicipio VARCHAR(100) NOT NULL,
    telefono VARCHAR(20),

    CONSTRAINT pk_direccion_general PRIMARY KEY (id_direccion_general)
) ENGINE=InnoDB;


-- =============================================================
-- 2. REGIONALES
-- =============================================================
CREATE TABLE regionales (
    id_regional INT(11) AUTO_INCREMENT NOT NULL,
    id_direccion_general INT(11) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    codigo VARCHAR(20) NOT NULL,
    telefono VARCHAR(20),

    CONSTRAINT pk_regionales PRIMARY KEY (id_regional),
    CONSTRAINT fk_regionales_direccion_general FOREIGN KEY (id_direccion_general)
        REFERENCES direccion_general(id_direccion_general)
        ON UPDATE CASCADE
) ENGINE=InnoDB;


-- =============================================================
-- 3. CENTRO
-- =============================================================
CREATE TABLE centro (
    id_centro INT(11) AUTO_INCREMENT NOT NULL,
    id_regional INT(11) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(255) NOT NULL,
    telefono VARCHAR(50),

    CONSTRAINT pk_centro PRIMARY KEY (id_centro),
    CONSTRAINT fk_centro_regional FOREIGN KEY (id_regional)
        REFERENCES regionales(id_regional)
        ON UPDATE CASCADE
) ENGINE=InnoDB;


-- =============================================================
-- 4. ROL
-- =============================================================
CREATE TABLE rol (
    id_rol INT(11) AUTO_INCREMENT NOT NULL,
    nombre_rol VARCHAR(255) NOT NULL,

    CONSTRAINT pk_rol PRIMARY KEY (id_rol),
    CONSTRAINT uq_nombre_rol UNIQUE (nombre_rol)
) ENGINE=InnoDB;


-- =============================================================
-- 5. USUARIOS
-- =============================================================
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
    CONSTRAINT fk_usuarios_rol FOREIGN KEY (id_rol)
        REFERENCES rol(id_rol)
        ON UPDATE CASCADE,
    CONSTRAINT fk_usuarios_regional FOREIGN KEY (id_regional)
        REFERENCES regionales(id_regional)
        ON UPDATE CASCADE,
    CONSTRAINT fk_usuarios_centro FOREIGN KEY (id_centro)
        REFERENCES centro(id_centro)
        ON UPDATE CASCADE
) ENGINE=InnoDB;


-- =============================================================
-- 6. PROGRAMAS
-- =============================================================
CREATE TABLE programas (
    id_programa INT(11) AUTO_INCREMENT NOT NULL,
    codigo VARCHAR(20) NOT NULL,
    nombre_programa VARCHAR(255) NOT NULL,
    id_centro INT(11) DEFAULT NULL,

    CONSTRAINT pk_programas PRIMARY KEY (id_programa),
    CONSTRAINT uq_programa_codigo UNIQUE (codigo),
    CONSTRAINT fk_programas_centro FOREIGN KEY (id_centro)
        REFERENCES centro(id_centro)
        ON UPDATE CASCADE
) ENGINE=InnoDB;


-- =============================================================
-- 7. REGISTROS CALIFICADOS
-- =============================================================
CREATE TABLE registros_calificados (
    id_registro_calificado INT(11) AUTO_INCREMENT NOT NULL,
    id_programa INT(11) NOT NULL,
    id_centro INT(11) NOT NULL,
    id_usuario INT(11) NOT NULL,
    codigo_registro VARCHAR(200) UNIQUE,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    fecha_renovacion DATE DEFAULT NULL,
    fecha_1erAutoEva DATE DEFAULT NULL,
    fecha_2doAutoEva DATE DEFAULT NULL,

    CONSTRAINT pk_registros_calificados PRIMARY KEY (id_registro_calificado),
    CONSTRAINT fk_registros_calificados_usuario FOREIGN KEY (id_usuario)
        REFERENCES usuarios(id_usuario)
        ON UPDATE CASCADE,
    CONSTRAINT fk_registros_calificados_centro FOREIGN KEY (id_centro)
        REFERENCES centro(id_centro)
        ON UPDATE CASCADE,
    CONSTRAINT fk_registros_calificados_programa FOREIGN KEY (id_programa)
        REFERENCES programas(id_programa)
        ON UPDATE CASCADE
) ENGINE=InnoDB;


-- =============================================================
-- 8. CONDICIONES
-- =============================================================
CREATE TABLE condiciones (
    id_condicion INT(11) AUTO_INCREMENT NOT NULL,
    nombre_condicion VARCHAR(255) NOT NULL,

    CONSTRAINT pk_condiciones PRIMARY KEY (id_condicion)
) ENGINE=InnoDB;


-- =============================================================
-- 9. AUTOEVALUACIONES
-- =============================================================
CREATE TABLE autoevaluaciones (
    id_autoevaluacion INT(11) AUTO_INCREMENT NOT NULL,
    id_usuario INT(11) NOT NULL,
    fk_id_registro_calificados INT(11) DEFAULT NULL,
    periodo INT(11) DEFAULT NULL,
    estado INT(11) DEFAULT NULL,
    fecha INT(11) DEFAULT NULL,
    id_registro_calificado INT(11) NOT NULL,

    CONSTRAINT pk_autoevaluaciones PRIMARY KEY (id_autoevaluacion),
    CONSTRAINT fk_autoevaluaciones_usuario FOREIGN KEY (id_usuario)
        REFERENCES usuarios(id_usuario)
        ON UPDATE CASCADE,
    CONSTRAINT fk_autoevaluaciones_registro FOREIGN KEY (id_registro_calificado)
        REFERENCES registros_calificados(id_registro_calificado)
        ON UPDATE CASCADE
) ENGINE=InnoDB;


-- =============================================================
-- 10. EVIDENCIAS (ITEMS)
-- =============================================================
CREATE TABLE evidencias (
    id_evidencia INT(11) AUTO_INCREMENT NOT NULL,
    nombre_evidenciua VARCHAR(500) DEFAULT NULL,
    id_condicion INT(11) DEFAULT NULL,

    CONSTRAINT pk_evidencias PRIMARY KEY (id_evidencia)
) ENGINE=InnoDB;


-- =============================================================
-- 11. EVIDENCIAS DOCUMENTALES
-- =============================================================
CREATE TABLE evidencias_documentales (
    id_evidencia_documental INT(11) AUTO_INCREMENT NOT NULL,
    id_autoevaluacion INT(11) NOT NULL,
    id_programa INT(11) NOT NULL,
    id_evidencias INT(11) DEFAULT NULL,
    id_condicion INT(11) NOT NULL,
    id_usuario INT(11) NOT NULL,
    nombre_evidencia_documental VARCHAR(255) NOT NULL,

    CONSTRAINT pk_evidencias_documentales PRIMARY KEY (id_evidencia_documental),
    CONSTRAINT fk_evidencias_documentales_autoevaluacion FOREIGN KEY (id_autoevaluacion)
        REFERENCES autoevaluaciones(id_autoevaluacion)
        ON UPDATE CASCADE,
    CONSTRAINT fk_evidencias_documentales_condicion FOREIGN KEY (id_condicion)
        REFERENCES condiciones(id_condicion)
        ON UPDATE CASCADE,
    CONSTRAINT fk_evidencias_documentales_usuario FOREIGN KEY (id_usuario)
        REFERENCES usuarios(id_usuario)
        ON UPDATE CASCADE,
    CONSTRAINT fk_evidencias_documentales_evidencias FOREIGN KEY (id_evidencias)
        REFERENCES evidencias(id_evidencia)
        ON UPDATE CASCADE,
    CONSTRAINT fk_evidencias_documentales_programa FOREIGN KEY (id_programa)
        REFERENCES programas(id_programa)
) ENGINE=InnoDB;


-- =============================================================
-- 12. EVALUACIONES
-- =============================================================
CREATE TABLE evaluaciones (
    id_evaluacion INT(11) AUTO_INCREMENT NOT NULL,
    id_autoevaluacion INT(11) NOT NULL,
    id_evidencia_documental INT(11) NOT NULL,
    id_evaluador INT(11) NOT NULL,
    calificacion DECIMAL(3,2) NOT NULL,
    fecha_evaluacion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_evaluaciones PRIMARY KEY (id_evaluacion),
    CONSTRAINT uq_eval_autoeval_evidencia_evaluador UNIQUE
        (id_autoevaluacion, id_evidencia_documental, id_evaluador),
    CONSTRAINT fk_evaluaciones_autoevaluacion FOREIGN KEY (id_autoevaluacion)
        REFERENCES autoevaluaciones(id_autoevaluacion)
        ON UPDATE CASCADE,
    CONSTRAINT fk_evaluaciones_evaluador FOREIGN KEY (id_evaluador)
        REFERENCES usuarios(id_usuario)
        ON UPDATE CASCADE,
    CONSTRAINT fk_evaluaciones_evidencia FOREIGN KEY (id_evidencia_documental)
        REFERENCES evidencias_documentales(id_evidencia_documental)
        ON UPDATE CASCADE,
    CONSTRAINT chk_evaluaciones_calificacion CHECK (calificacion BETWEEN 0 AND 5)
) ENGINE=InnoDB;


-- =============================================================
-- 13. ASIGNACION EVALUADORES CONDICION
-- =============================================================
CREATE TABLE asignacion_evaluadores_condicion (
    id_asignacion INT(11) AUTO_INCREMENT NOT NULL,
    id_autoevaluacion INT(11) NOT NULL,
    id_condicion INT(11) NOT NULL,
    id_evaluador INT(11) NOT NULL,

    CONSTRAINT pk_asignacion PRIMARY KEY (id_asignacion),
    CONSTRAINT uq_evaluador_condicion UNIQUE
        (id_autoevaluacion, id_condicion, id_evaluador),
    CONSTRAINT fk_asignacion_condicion_autoevaluacion FOREIGN KEY (id_autoevaluacion)
        REFERENCES autoevaluaciones(id_autoevaluacion)
        ON UPDATE CASCADE,
    CONSTRAINT fk_asignacion_condicion_condicion FOREIGN KEY (id_condicion)
        REFERENCES condiciones(id_condicion)
        ON UPDATE CASCADE,
    CONSTRAINT fk_asignacion_condicion_evaluador FOREIGN KEY (id_evaluador)
        REFERENCES usuarios(id_usuario)
        ON UPDATE CASCADE
) ENGINE=InnoDB;


-- =============================================================
-- 14. CATALOGO EVIDENCIAS ROLES
-- =============================================================
CREATE TABLE catalogo_evidencias_roles (
    id_catalogo INT(11) AUTO_INCREMENT NOT NULL,
    codigo_programa VARCHAR(20) NOT NULL DEFAULT '228118',
    nombre_programa VARCHAR(200) NOT NULL DEFAULT 'Análisis y Desarrollo de Software (ADSO)',
    nombre_condicion VARCHAR(300) NOT NULL,
    codigo_evidencia VARCHAR(30) NOT NULL,
    descripcion_evidencia TEXT DEFAULT NULL,
    nombre_rol_permitido VARCHAR(150) NOT NULL,

    CONSTRAINT pk_catalogo PRIMARY KEY (id_catalogo),
    CONSTRAINT uq_evidencia_rol UNIQUE
        (codigo_programa, codigo_evidencia, nombre_rol_permitido)
) ENGINE=InnoDB;


-- =============================================================
-- DATOS INICIALES
-- =============================================================

-- --------------------------------------------------------
-- 1. DIRECCION GENERAL
-- --------------------------------------------------------
INSERT INTO direccion_general (id_direccion_general, nombre, direccion, nombreMunicipio, telefono) VALUES
(1, 'Dirección General SENA', 'Calle 57 No. 8-69', 'Bogotá D.C.', '6015461500');


-- --------------------------------------------------------
-- 2. REGIONALES
-- --------------------------------------------------------
INSERT INTO regionales (id_regional, id_direccion_general, nombre, codigo, telefono) VALUES
(1, 1, 'Regional Cauca', 'REG-CAU', NULL),
(2, 1, 'Regional Valle', 'REG-VAL', NULL),
(3, 1, 'Regional Antioquia', 'REG-ANT', NULL);


-- --------------------------------------------------------
-- 3. CENTROS
-- --------------------------------------------------------
INSERT INTO centro (id_centro, id_regional, nombre, direccion, telefono) VALUES
(1, 1, 'Centro Agropecuario', 'SENA NORTE', NULL),
(2, 1, 'Centro de Teleinformática y Producción Industrial', 'SENA NORTE', NULL),
(3, 1, 'Centro de Comercio y Servicios', 'SENA NORTE', NULL);


-- --------------------------------------------------------
-- 4. ROLES
-- --------------------------------------------------------
INSERT INTO rol (id_rol, nombre_rol) VALUES
(1, 'Instructor'),
(2, 'Instructor SENNOVA'),
(3, 'Coordinador de Formación'),
(4, 'Coordinador Académico'),
(5, 'Coordinador Administración Educativa'),
(6, 'Subdirector'),
(7, 'Aseguramiento de Calidad'),
(8, 'Aprendiz'),
(9, 'Egresado'),
(10, 'EPC'),
(11, 'ENI'),
(12, 'SIGA'),
(13, 'Dinamizador SENNOVA'),
(14, 'Dinamizador Planeación'),
(15, 'Profesional Diseño Curricular'),
(16, 'Etapa Productiva'),
(17, 'Líder Contrato de Aprendizaje'),
(18, 'Profesional Bienestar al Aprendiz'),
(19, 'Líder Emprendimiento'),
(20, 'Aseguramiento de Calidad Direccion General');


-- --------------------------------------------------------
-- 5. USUARIOS
-- --------------------------------------------------------
INSERT INTO usuarios (id_usuario, nombre, apellido, telefono, numero_identificacion, email, password, fecha, id_rol, activo, id_regional, id_centro) VALUES
(1, 'Santiago', 'Rodriguez', NULL, '1059241322', 'santiago.yandy12@gmail.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '2026-12-02 16:45:07', 7, 1, 1, 1),
(2, 'Pepito', 'Ramirez', NULL, '1024659874', 'pepin@gmail.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '2026-12-02 17:27:05', 3, 1, 1, 3),
(3, 'Martin', 'Omega', NULL, '1032647566', 'martin@gmail.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '2026-12-03 06:36:04', 20, 1, 1, 1),
(4, 'juan', 'olave', NULL, '1023423122', 'juan@gmail.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '2026-12-05 06:41:28', 8, 1, 1, 1),
(5, 'Luis', 'Yandy', NULL, '1065732455', 'luis@gmail.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '2026-12-05 06:43:27', 15, 1, 1, 1),
(6, 'felix', 'martines', NULL, '1789453266', 'felix@gmail.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '2026-12-05 06:45:33', 1, 1, 1, 1),
(7, 'julian', 'rodriguez', NULL, '1098564122', 'julian@gmail.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '2026-12-05 06:46:38', 4, 1, 1, 1),
(8, 'sandra', 'gomez', NULL, '10876522409', 'sandra@gmail.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '2026-12-05 06:47:38', 3, 1, 1, 1);


-- --------------------------------------------------------
-- 6. PROGRAMAS
-- --------------------------------------------------------
INSERT INTO programas (id_programa, codigo, nombre_programa, id_centro) VALUES
(1, '228118', 'Análisis y Desarrollo de Software', NULL),
(2, '228142', 'Implementación y Mantenimiento de Sistemas Informáticos', NULL),
(3, '228185', 'Gestión de Redes de Datos', NULL),
(4, '228120', 'Implementación y Gestión de Bases de Datos', NULL),
(5, '133100', 'Gestión Contable y de Información Financiera', NULL),
(6, '122115', 'Gestión Administrativa', NULL),
(7, '121105', 'Gestión Logística', NULL),
(8, '230101', 'Seguridad y Salud en el Trabajo', NULL),
(9, '821221', 'Producción Agropecuaria Ecológica', NULL),
(10, '821222', 'Gestión de Empresas Agropecuarias', NULL),
(11, '821223', 'Producción Ganadera', NULL),
(12, '821224', 'Acuicultura', NULL),
(13, '821225', 'Gestión de Recursos Naturales', NULL),
(14, '821226', 'Control Ambiental', NULL),
(15, '821227', 'Procesamiento de Alimentos', NULL);


-- --------------------------------------------------------
-- 7. REGISTROS CALIFICADOS
-- --------------------------------------------------------
INSERT INTO registros_calificados (id_registro_calificado, id_programa, id_centro, id_usuario, codigo_registro, fecha_inicio, fecha_fin, fecha_renovacion, fecha_1erAutoEva, fecha_2doAutoEva) VALUES
(1, 1, 1, 1, 'regi123', '2026-12-03', '2033-12-03', '2026-12-05', '2029-06-03', '2034-12-05');


-- --------------------------------------------------------
-- 8. CONDICIONES
-- --------------------------------------------------------
INSERT INTO condiciones (id_condicion, nombre_condicion) VALUES
(1, 'Denominación del programa'),
(2, 'Justificación'),
(3, 'Aspectos curriculares'),
(4, 'Organización de actividades académicas'),
(5, 'Investigación, innovación y creación'),
(6, 'Relación con el sector externo'),
(7, 'Profesores (instructores)'),
(8, 'Medios educativos'),
(9, 'Infraestructura física y tecnológica');


-- --------------------------------------------------------
-- 9. AUTOEVALUACIONES
-- --------------------------------------------------------
INSERT INTO autoevaluaciones (id_autoevaluacion, id_usuario, fk_id_registro_calificados, periodo, estado, fecha, id_registro_calificado) VALUES
(1, 1, NULL, NULL, NULL, NULL, 1),
(2, 1, NULL, NULL, NULL, NULL, 1),
(3, 1, NULL, NULL, NULL, NULL, 1),
(4, 1, NULL, NULL, NULL, NULL, 1);


-- --------------------------------------------------------
-- 10. EVIDENCIAS (ITEMS)
-- --------------------------------------------------------
INSERT INTO evidencias (id_evidencia, nombre_evidenciua, id_condicion) VALUES
(1,  '1.1.1.1 Documento de Análisis de la vigencia de la correlación y correspondencia de la denominación con los contenidos curriculares', 1),
(2,  '2.1.1.1 Documento de Análisis: Periodicidad de la oferta, inscritos, matriculados, permanencia', 2),
(3,  '2.1.1.2 Documento de Análisis de Empleabilidad de los egresados', 2),
(4,  '2.1.1.3 Documento de Análisis de la Matriz de pertinencia', 2),
(5,  '3.1.1.1 Participación en eventos internacionales y nacionales (WorldSkills, simposios, etc.)', 3),
(6,  '3.1.1.3 Soportes del vínculo con el sector productivo (etapa lectiva y productiva)', 3),
(7,  '3.2.2.1 Capacitaciones en pedagogía recibidas por los instructores', 3),
(8,  '3.2.2.2 Productos de innovación pedagógica y didáctica', 3),
(9,  '3.2.2.3 Acto administrativo del equipo pedagógico y actas de reunión', 3),
(10, '3.3.1.1 Conceptualización teórica y epistemológica del programa', 3),
(11, '3.4.1.1 Seguimiento y evaluación etapa productiva (GFPI-F-023)', 3),
(12, '3.4.1.2 Lista de verificación aplicación ejecución de la Formación (GFPI-F-025)', 3),
(13, '3.4.1.3 Reporte Juicios Evaluativos (Sofia Plus)', 3),
(14, '3.4.1.4 Actas generadas de equipo Ejecutor del programa', 3),
(15, '3.4.1.5 Acta de cierre de la formación', 3),
(16, '3.4.1.6 Actas de Comité de evaluación y seguimiento de aprendices', 3),
(17, '3.4.1.7 Planes de mejoramiento de aprendices', 3),
(18, '4.1.1.1 Correlación de horas del programa vs horas ficha cargadas', 4),
(19, '4.1.1.2 Planeación Pedagógica del Programa', 4),
(20, '4.1.1.3 Organización de actividades en LMS', 4),
(21, '5.1.1.1 Soporte que el programa imparte la competencia de Investigación e innovación', 5),
(22, '5.1.1.2 Capacitación en investigación a instructores', 5),
(23, '5.2.1.1 Grupo de investigación, líneas y semilleros asociados al programa', 5),
(24, '5.2.1.2 Reporte de asignación de horas para investigación', 5),
(25, '5.3.1.1 Proyectos y productos de investigación asociados al Programa', 5),
(26, '6.1.1.1 Acuerdos, alianzas, convenios para el desarrollo del programa', 6),
(27, '6.1.2.1 Proyectos Fondo Emprender, emprendimiento, producción de centros', 6),
(28, '6.1.2.2 Proyectos desarrollados articulados con el Sector externo', 6),
(29, '6.1.2.3 Soportes del vínculo con el sector productivo (etapas lectiva-productiva)', 6),
(30, '7.1.1.1 Plantilla de Instructores con horas de dedicación y perfil', 7),
(31, '7.1.1.2 Plan de contratación y actas de comité de selección', 7),
(32, '7.1.1.3 Reporte de contratos del sistema de información de contratistas', 7),
(33, '7.2.1.1 Reportes SEMMI, Plan de Estímulos, bienestar de instructores', 7),
(34, '7.2.1.2 Informe de capacitaciones en pedagogía técnica y trasversal (ENI)', 7),
(35, '7.3.1.2 Evaluación del desempeño, supervisión de contratos, seguimiento GFPI-F-025', 7),
(36, '8.1.1.1 Plantilla validación medios Educativos del programa', 8),
(37, '8.1.2.1 Plan de mantenimiento, actualización y reposición de medios educativos', 8),
(38, '8.2.1.1 Informe de biblioteca: capacitación y estadísticas de uso de recursos', 8),
(39, '9.1.1.1 Fichas técnicas de ambientes de formación y descripción de infraestructura', 9),
(40, '9.1.1.2 Plantilla de infraestructura del programa de formación', 9),
(41, '9.1.1.3 Descripción de la infraestructura tecnológica', 9);


-- --------------------------------------------------------
-- 11. EVIDENCIAS DOCUMENTALES
-- --------------------------------------------------------
INSERT INTO evidencias_documentales (id_evidencia_documental, id_autoevaluacion, id_programa, id_evidencias, id_condicion, id_usuario, nombre_evidencia_documental) VALUES
(1, 1, 1, NULL, 1, 1, 'EVIDENCIA1'),
(2, 4, 1, 1, 1, 1, 'C:\\xampp\\htdocs\\ARC_proyecto\\evidencias_documentales\\Ejemplo_Evidencia_1.1.1.1_Analisis_Denominacion_Curricular.pdf'),
(3, 4, 1, 2, 2, 1, 'C:\\xampp\\htdocs\\ARC_proyecto\\evidencias_documentales\\Ejemplo_Evidencia_1.1.1.1_Analisis_Denominacion_Curricular.pdf'),
(4, 4, 1, 3, 2, 1, 'C:\\xampp\\htdocs\\ARC_proyecto\\evidencias_documentales\\Ejemplo_Evidencia_2.1.1.2_Analisis_Empleabilidad_Egresados.pdf'),
(5, 4, 1, 4, 2, 1, 'C:\\xampp\\htdocs\\ARC_proyecto\\evidencias_documentales\\Ejemplo_Evidencia_2.1.1.3_Analisis_Matriz_Pertinencia.pdf');


-- --------------------------------------------------------
-- 12. EVALUACIONES
-- --------------------------------------------------------
INSERT INTO evaluaciones (id_evaluacion, id_autoevaluacion, id_evidencia_documental, id_evaluador, calificacion, fecha_evaluacion) VALUES
(1, 4, 2, 7, 4.00, '2026-12-05 09:27:15');


-- --------------------------------------------------------
-- 13. ASIGNACION EVALUADORES CONDICION
-- --------------------------------------------------------
INSERT INTO asignacion_evaluadores_condicion (id_asignacion, id_autoevaluacion, id_condicion, id_evaluador) VALUES
(1, 4, 1, 7),
(2, 4, 1, 6);


-- --------------------------------------------------------
-- 14. CATALOGO EVIDENCIAS ROLES (164 registros)
-- --------------------------------------------------------
INSERT INTO catalogo_evidencias_roles (id_catalogo, codigo_programa, nombre_programa, nombre_condicion, codigo_evidencia, descripcion_evidencia, nombre_rol_permitido) VALUES
(1,   '228118', 'Análisis y Desarrollo de Software (ADSO)', '1. Denominación', '1.1.1.1', 'Documento de Análisis de la vigencia de la correlación y correspondencia de la denominación con los contenidos curriculares teniendo en cuenta los siguientes elementos:\nDiseño curricular, Acta de validación técnica y metodológica, NSCL/ Normas de competencia laboral que se encuentran en el diseño curricular del programa de formación, Soporte del Análisis de variables relacionadas a las Tendencias Sectoriales.', 'Profesional Diseño Curricular'),
(2,   '228118', 'Análisis y Desarrollo de Software (ADSO)', '1. Denominación', '1.1.1.1', 'Documento de Análisis de la vigencia de la correlación y correspondencia de la denominación con los contenidos curriculares teniendo en cuenta los siguientes elementos:\nDiseño curricular, Acta de validación técnica y metodológica, NSCL/ Normas de competencia laboral que se encuentran en el diseño curricular del programa de formación, Soporte del Análisis de variables relacionadas a las Tendencias Sectoriales.', 'Instructor'),
(3,   '228118', 'Análisis y Desarrollo de Software (ADSO)', '1. Denominación', '1.1.1.1', 'Documento de Análisis de la vigencia de la correlación y correspondencia de la denominación con los contenidos curriculares teniendo en cuenta los siguientes elementos:\nDiseño curricular, Acta de validación técnica y metodológica, NSCL/ Normas de competencia laboral que se encuentran en el diseño curricular del programa de formación, Soporte del Análisis de variables relacionadas a las Tendencias Sectoriales.', 'Coordinador Académico'),
(4,   '228118', 'Análisis y Desarrollo de Software (ADSO)', '1. Denominación', '1.1.1.1', 'Documento de Análisis de la vigencia de la correlación y correspondencia de la denominación con los contenidos curriculares teniendo en cuenta los siguientes elementos:\nDiseño curricular, Acta de validación técnica y metodológica, NSCL/ Normas de competencia laboral que se encuentran en el diseño curricular del programa de formación, Soporte del Análisis de variables relacionadas a las Tendencias Sectoriales.', 'Coordinadora de Formación'),
(5,   '228118', 'Análisis y Desarrollo de Software (ADSO)', '2. Justificacion', '2.1.1.1', 'Documento de Análisis que contenga los siguientes elementos:\na) Periodicidad de la oferta (Oferta regular y oferta especial empresarial): Detalle de la oferta del programa, indicando si se aperturó o canceló por falta de demanda.\nb) Número de personas inscritas y matriculadas\nc) Número de matriculados vs número de certificados\nd) Permanencia - Retención', 'Subdirector'),
(6,   '228118', 'Análisis y Desarrollo de Software (ADSO)', '2. Justificacion', '2.1.1.1', 'Documento de Análisis que contenga los siguientes elementos:\na) Periodicidad de la oferta (Oferta regular y oferta especial empresarial): Detalle de la oferta del programa, indicando si se aperturó o canceló por falta de demanda.\nb) Número de personas inscritas y matriculadas\nc) Número de matriculados vs número de certificados\nd) Permanencia - Retención', 'Instructor'),
(7,   '228118', 'Análisis y Desarrollo de Software (ADSO)', '2. Justificacion', '2.1.1.1', 'Documento de Análisis que contenga los siguientes elementos:\na) Periodicidad de la oferta (Oferta regular y oferta especial empresarial): Detalle de la oferta del programa, indicando si se aperturó o canceló por falta de demanda.\nb) Número de personas inscritas y matriculadas\nc) Número de matriculados vs número de certificados\nd) Permanencia - Retención', 'Profesional de diseño curricular'),
(8,   '228118', 'Análisis y Desarrollo de Software (ADSO)', '2. Justificacion', '2.1.1.1', 'Documento de Análisis que contenga los siguientes elementos:\na) Periodicidad de la oferta (Oferta regular y oferta especial empresarial): Detalle de la oferta del programa, indicando si se aperturó o canceló por falta de demanda.\nb) Número de personas inscritas y matriculadas\nc) Número de matriculados vs número de certificados\nd) Permanencia - Retención', 'Coordinador de Administración Educativa'),
(9,   '228118', 'Análisis y Desarrollo de Software (ADSO)', '2. Justificacion', '2.1.1.2', 'Documento de Análisis que contega la Empleabilidad de los egresados del programa.', 'Egresado'),
(10,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '2. Justificacion', '2.1.1.2', 'Documento de Análisis que contega la Empleabilidad de los egresados del programa.', 'Aseguramiento de Calidad'),
(11,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '2. Justificacion', '2.1.1.2', 'Documento de Análisis que contega la Empleabilidad de los egresados del programa.', 'Lider Egresados'),
(12,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '2. Justificacion', '2.1.1.2', 'Documento de Análisis que contega la Empleabilidad de los egresados del programa.', 'Coordinador de Administración Educativa'),
(13,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '2. Justificacion', '2.1.1.3', 'Documento que contenga el análisis de la Matriz de pertinencia asociada al programa de formación.', 'Instructor'),
(14,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '2. Justificacion', '2.1.1.3', 'Documento que contenga el análisis de la Matriz de pertinencia asociada al programa de formación.', 'EPC'),
(15,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '2. Justificacion', '2.1.1.3', 'Documento que contenga el análisis de la Matriz de pertinencia asociada al programa de formación.', 'Subdirector'),
(16,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '2. Justificacion', '2.1.1.3', 'Documento que contenga el análisis de la Matriz de pertinencia asociada al programa de formación.', 'Aprendiz'),
(17,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.1.1.1', 'Evidencia que soporte la participación de aprendices e instructores en eventos internacionales, Nacionales (Locales y regionales) relacionados con  el programa de formación, tales como: WorldSkills, proyectos para el fortalecimiento tecnológico de los programas de formación del SENA, Simposios, congresos, ponencias, proyectos de investigación, transferencias, entre otros.\n\nEsta evidencia se puede fortalecer con:\n* Acuerdos internacionales aplicables al programa de formación.\n* Convenios con instituciones (IES y otras)\n* Actividades que favorecen la internacionalización de instructores y aprendices (movilidad, transferencias de conocimiento, investigación con grupos internacionales, intercambio, bilingüismo, etc.)\n* Giras técnicas.', 'Aprendiz'),
(18,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.1.1.1', 'Evidencia que soporte la participación de aprendices e instructores en eventos internacionales, Nacionales (Locales y regionales) relacionados con  el programa de formación, tales como: WorldSkills, proyectos para el fortalecimiento tecnológico de los programas de formación del SENA, Simposios, congresos, ponencias, proyectos de investigación, transferencias, entre otros.\n\nEsta evidencia se puede fortalecer con:\n* Acuerdos internacionales aplicables al programa de formación.\n* Convenios con instituciones (IES y otras)\n* Actividades que favorecen la internacionalización de instructores y aprendices (movilidad, transferencias de conocimiento, investigación con grupos internacionales, intercambio, bilingüismo, etc.)\n* Giras técnicas.', 'Instructor'),
(19,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.1.1.1', 'Evidencia que soporte la participación de aprendices e instructores en eventos internacionales, Nacionales (Locales y regionales) relacionados con  el programa de formación, tales como: WorldSkills, proyectos para el fortalecimiento tecnológico de los programas de formación del SENA, Simposios, congresos, ponencias, proyectos de investigación, transferencias, entre otros.\n\nEsta evidencia se puede fortalecer con:\n* Acuerdos internacionales aplicables al programa de formación.\n* Convenios con instituciones (IES y otras)\n* Actividades que favorecen la internacionalización de instructores y aprendices (movilidad, transferencias de conocimiento, investigación con grupos internacionales, intercambio, bilingüismo, etc.)\n* Giras técnicas.', 'Lider bienestar al aprendiz'),
(20,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.1.1.1', 'Evidencia que soporte la participación de aprendices e instructores en eventos internacionales, Nacionales (Locales y regionales) relacionados con  el programa de formación, tales como: WorldSkills, proyectos para el fortalecimiento tecnológico de los programas de formación del SENA, Simposios, congresos, ponencias, proyectos de investigación, transferencias, entre otros.\n\nEsta evidencia se puede fortalecer con:\n* Acuerdos internacionales aplicables al programa de formación.\n* Convenios con instituciones (IES y otras)\n* Actividades que favorecen la internacionalización de instructores y aprendices (movilidad, transferencias de conocimiento, investigación con grupos internacionales, intercambio, bilingüismo, etc.)\n* Giras técnicas.', 'Coordinador de Formacion Profesional'),
(21,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.1.1.3', 'Soportes del vínculo con el sector productivo teniendo en cuenta la etapa Lectiva y productiva del programa de formación.\nEsta evidencia se puede fortalecer con:\nSoportes de la vinculación de aprendices para el desarrollo de la etapa productiva (Relación de Contratos de Aprendizaje), entre otras modalidades.', 'Egresado'),
(22,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.1.1.3', 'Soportes del vínculo con el sector productivo teniendo en cuenta la etapa Lectiva y productiva del programa de formación.\nEsta evidencia se puede fortalecer con:\nSoportes de la vinculación de aprendices para el desarrollo de la etapa productiva (Relación de Contratos de Aprendizaje), entre otras modalidades.', 'Etapa Productiva'),
(23,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.1.1.3', 'Soportes del vínculo con el sector productivo teniendo en cuenta la etapa Lectiva y productiva del programa de formación.\nEsta evidencia se puede fortalecer con:\nSoportes de la vinculación de aprendices para el desarrollo de la etapa productiva (Relación de Contratos de Aprendizaje), entre otras modalidades.', 'Profesional de Aseguramiento de Calidad'),
(24,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.1.1.3', 'Soportes del vínculo con el sector productivo teniendo en cuenta la etapa Lectiva y productiva del programa de formación.\nEsta evidencia se puede fortalecer con:\nSoportes de la vinculación de aprendices para el desarrollo de la etapa productiva (Relación de Contratos de Aprendizaje), entre otras modalidades.', 'Coordinadora de Formación'),
(25,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.2.2.1', 'Soportes de capacitaciones o formación en pedagogía que hayan recibido los instructores del programa.\nEsta evidencia se puede fortalecer con:\nAcompañamientos de equipo pedagógico, Acompañamientos técnicos pedagógicos.', 'Instructor'),
(26,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.2.2.1', 'Soportes de capacitaciones o formación en pedagogía que hayan recibido los instructores del programa.\nEsta evidencia se puede fortalecer con:\nAcompañamientos de equipo pedagógico, Acompañamientos técnicos pedagógicos.', 'EPC'),
(27,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.2.2.1', 'Soportes de capacitaciones o formación en pedagogía que hayan recibido los instructores del programa.\nEsta evidencia se puede fortalecer con:\nAcompañamientos de equipo pedagógico, Acompañamientos técnicos pedagógicos.', 'Coordinador Académico'),
(28,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.2.2.1', 'Soportes de capacitaciones o formación en pedagogía que hayan recibido los instructores del programa.\nEsta evidencia se puede fortalecer con:\nAcompañamientos de equipo pedagógico, Acompañamientos técnicos pedagógicos.', 'ENI'),
(29,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.2.2.2', 'Soporte de Productos de innovación pedagógica y didáctica del equipo ejecutor del programa (Productos de investigación pedagógica, productos técnicos pedagógicos, entre otros)', 'Instructor'),
(30,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.2.2.2', 'Soporte de Productos de innovación pedagógica y didáctica del equipo ejecutor del programa (Productos de investigación pedagógica, productos técnicos pedagógicos, entre otros)', 'Coordinador Académico'),
(31,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.2.2.2', 'Soporte de Productos de innovación pedagógica y didáctica del equipo ejecutor del programa (Productos de investigación pedagógica, productos técnicos pedagógicos, entre otros)', 'Instructor Sennova'),
(32,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.2.2.2', 'Soporte de Productos de innovación pedagógica y didáctica del equipo ejecutor del programa (Productos de investigación pedagógica, productos técnicos pedagógicos, entre otros)', 'EPC'),
(33,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.2.2.3', 'Acto administrativo de conformación del equipo pedagógico del centro de formación y las respectivas actas de reunión periódicas.', 'Coordinadora de Formación'),
(34,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.2.2.3', 'Acto administrativo de conformación del equipo pedagógico del centro de formación y las respectivas actas de reunión periódicas.', 'EPC'),
(35,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.2.2.3', 'Acto administrativo de conformación del equipo pedagógico del centro de formación y las respectivas actas de reunión periódicas.', 'Profesional de diseño curricular'),
(36,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.2.2.3', 'Acto administrativo de conformación del equipo pedagógico del centro de formación y las respectivas actas de reunión periódicas.', 'ENI'),
(37,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.3.1.1', 'Evidencia actualizada de conceptualización teórica y epistemológica del programa.', 'INSTRUCTOR'),
(38,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.3.1.1', 'Evidencia actualizada de conceptualización teórica y epistemológica del programa.', 'INSTRUCTOR SENOVA'),
(39,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.3.1.1', 'Evidencia actualizada de conceptualización teórica y epistemológica del programa.', 'Coordinador Académico'),
(40,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.3.1.1', 'Evidencia actualizada de conceptualización teórica y epistemológica del programa.', 'ASEGURAMIENTO'),
(41,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.1', 'Seguimiento y evaluación etapa productiva (GFPI-F-023) de aprendices del programa.', 'Egresado'),
(42,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.1', 'Seguimiento y evaluación etapa productiva (GFPI-F-023) de aprendices del programa.', 'ADMON EDUCAT'),
(43,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.1', 'Seguimiento y evaluación etapa productiva (GFPI-F-023) de aprendices del programa.', 'Dinamizador SIGA'),
(44,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.1', 'Seguimiento y evaluación etapa productiva (GFPI-F-023) de aprendices del programa.', 'ETAP PROUCT'),
(45,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.2', 'Lista de verificación aplicación de la ejecución de la Formación (GFPI-F- 025) y/o documentos complementarios utilizados para la verificación de las formaciones presenciales y virtuales.', 'INSTRUCTOR'),
(46,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.2', 'Lista de verificación aplicación de la ejecución de la Formación (GFPI-F- 025) y/o documentos complementarios utilizados para la verificación de las formaciones presenciales y virtuales.', 'Coordinador Academico'),
(47,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.2', 'Lista de verificación aplicación de la ejecución de la Formación (GFPI-F- 025) y/o documentos complementarios utilizados para la verificación de las formaciones presenciales y virtuales.', 'ADMON EDUCAT'),
(48,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.2', 'Lista de verificación aplicación de la ejecución de la Formación (GFPI-F- 025) y/o documentos complementarios utilizados para la verificación de las formaciones presenciales y virtuales.', 'DINAMIZADOR SIGA'),
(49,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.3', 'Reporte Juicios Evaluativos (Sofia Plus) del programa de formación.', 'Aprendiz'),
(50,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.3', 'Reporte Juicios Evaluativos (Sofia Plus) del programa de formación.', 'COOR ADMO EDUCA'),
(51,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.3', 'Reporte Juicios Evaluativos (Sofia Plus) del programa de formación.', 'Coordinador Académico'),
(52,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.3', 'Reporte Juicios Evaluativos (Sofia Plus) del programa de formación.', 'ETAP PROUCT'),
(53,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.4', 'Actas generadas de equipo Ejecutor del programa.', 'Coordinador Académico'),
(54,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.4', 'Actas generadas de equipo Ejecutor del programa.', 'INSTRUCTOR'),
(55,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.4', 'Actas generadas de equipo Ejecutor del programa.', 'Profesional de diseño curricular'),
(56,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.4', 'Actas generadas de equipo Ejecutor del programa.', 'SIGA'),
(57,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.5', 'Acta de cierre de la formación (revisión y pertinencia, deserción, diseño de programa) de acuerdo al procedimiento de la ejecución de la Formación.', 'INSTRUCTOR'),
(58,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.5', 'Acta de cierre de la formación (revisión y pertinencia, deserción, diseño de programa) de acuerdo al procedimiento de la ejecución de la Formación.', 'SUBDIRECTOR'),
(59,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.5', 'Acta de cierre de la formación (revisión y pertinencia, deserción, diseño de programa) de acuerdo al procedimiento de la ejecución de la Formación.', 'EPC'),
(60,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.5', 'Acta de cierre de la formación (revisión y pertinencia, deserción, diseño de programa) de acuerdo al procedimiento de la ejecución de la Formación.', 'ASEGURAMIENTO'),
(61,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.6', 'Actas de Comité de evaluación y seguimiento de aprendices del programa de formación.', 'INSTRUCTOR'),
(62,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.6', 'Actas de Comité de evaluación y seguimiento de aprendices del programa de formación.', 'COORDI FORMA'),
(63,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.6', 'Actas de Comité de evaluación y seguimiento de aprendices del programa de formación.', 'ADMON EDUCAT'),
(64,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.6', 'Actas de Comité de evaluación y seguimiento de aprendices del programa de formación.', 'SIGA'),
(65,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.7', 'Planes de mejoramiento de aprendices del programa.', 'Profesional Bienestar al Aprendiz'),
(66,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.7', 'Planes de mejoramiento de aprendices del programa.', 'Instructor'),
(67,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.7', 'Planes de mejoramiento de aprendices del programa.', 'Coordinador de Formacion Profesional'),
(68,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '3. Aspectos Curriculares', '3.4.1.7', 'Planes de mejoramiento de aprendices del programa.', 'Aprendiz'),
(69,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '4. Organización de actividades académicas y Proceso Formativo', '4.1.1.1', 'Documento que de cuenta de la correlación de las horas del programa de formación (según diseño curricular y el Registro Calificado del programa) frente a las horas ficha del programa cargadas a la ejecución,  teniendo como fuente el Panel de monitoreo y vigilancia.', 'Instructor'),
(70,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '4. Organización de actividades académicas y Proceso Formativo', '4.1.1.1', 'Documento que de cuenta de la correlación de las horas del programa de formación (según diseño curricular y el Registro Calificado del programa) frente a las horas ficha del programa cargadas a la ejecución,  teniendo como fuente el Panel de monitoreo y vigilancia.', 'Subdirector'),
(71,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '4. Organización de actividades académicas y Proceso Formativo', '4.1.1.1', 'Documento que de cuenta de la correlación de las horas del programa de formación (según diseño curricular y el Registro Calificado del programa) frente a las horas ficha del programa cargadas a la ejecución,  teniendo como fuente el Panel de monitoreo y vigilancia.', 'EPC'),
(72,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '4. Organización de actividades académicas y Proceso Formativo', '4.1.1.1', 'Documento que de cuenta de la correlación de las horas del programa de formación (según diseño curricular y el Registro Calificado del programa) frente a las horas ficha del programa cargadas a la ejecución,  teniendo como fuente el Panel de monitoreo y vigilancia.', 'Aseguramiento'),
(73,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '4. Organización de actividades académicas y Proceso Formativo', '4.1.1.2', 'Planeación Pedagógica del Programa', 'Instructor'),
(74,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '4. Organización de actividades académicas y Proceso Formativo', '4.1.1.2', 'Planeación Pedagógica del Programa', 'Coordinado Academico'),
(75,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '4. Organización de actividades académicas y Proceso Formativo', '4.1.1.2', 'Planeación Pedagógica del Programa', 'Subdirector'),
(76,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '4. Organización de actividades académicas y Proceso Formativo', '4.1.1.2', 'Planeación Pedagógica del Programa', 'EPC'),
(77,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '4. Organización de actividades académicas y Proceso Formativo', '4.1.1.3', 'Evidencia de la Organización de actividades en LMS, en concordancia con la planeación pedagógica y modalidad del programa.', 'Coordinador Académico'),
(78,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '4. Organización de actividades académicas y Proceso Formativo', '4.1.1.3', 'Evidencia de la Organización de actividades en LMS, en concordancia con la planeación pedagógica y modalidad del programa.', 'EPC'),
(79,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '4. Organización de actividades académicas y Proceso Formativo', '4.1.1.3', 'Evidencia de la Organización de actividades en LMS, en concordancia con la planeación pedagógica y modalidad del programa.', 'INSTRUCTOR'),
(80,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '4. Organización de actividades académicas y Proceso Formativo', '4.1.1.3', 'Evidencia de la Organización de actividades en LMS, en concordancia con la planeación pedagógica y modalidad del programa.', 'ASEGURAMIENTO'),
(81,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '5. Investigación innovación y/o creación artística y cultural.', '5.1.1.1', 'Soporte que el programa imparte la competencia relacionada con Investigación e innovación.', 'EPC'),
(82,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '5. Investigación innovación y/o creación artística y cultural.', '5.1.1.1', 'Soporte que el programa imparte la competencia relacionada con Investigación e innovación.', 'INST SENNOVA'),
(83,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '5. Investigación innovación y/o creación artística y cultural.', '5.1.1.1', 'Soporte que el programa imparte la competencia relacionada con Investigación e innovación.', 'Egresado'),
(84,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '5. Investigación innovación y/o creación artística y cultural.', '5.1.1.1', 'Soporte que el programa imparte la competencia relacionada con Investigación e innovación.', 'DISEÑO CURRICU'),
(85,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '5. Investigación innovación y/o creación artística y cultural.', '5.1.1.2', 'Soporte de capacitación y/o trasferencia de conocimiento en investigación a instructores del programa de formación', 'DINAMI SENNOVA'),
(86,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '5. Investigación innovación y/o creación artística y cultural.', '5.1.1.2', 'Soporte de capacitación y/o trasferencia de conocimiento en investigación a instructores del programa de formación', 'INSTRUC SENNOVA'),
(87,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '5. Investigación innovación y/o creación artística y cultural.', '5.1.1.2', 'Soporte de capacitación y/o trasferencia de conocimiento en investigación a instructores del programa de formación', 'Subdirector'),
(88,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '5. Investigación innovación y/o creación artística y cultural.', '5.1.1.2', 'Soporte de capacitación y/o trasferencia de conocimiento en investigación a instructores del programa de formación', 'ENI'),
(89,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '5. Investigación innovación y/o creación artística y cultural.', '5.2.1.1', 'Evidencia que contenga:\n1). Soporte del grupo de investigación y las líneas de investigacion asociadas al programa Formación\n2). Registro de Semilleros de investigación Asociados al programa de Formación', 'PROFESIONAL ASEGURAMIENTO DE LA CALIDAD'),
(90,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '5. Investigación innovación y/o creación artística y cultural.', '5.2.1.1', 'Evidencia que contenga:\n1). Soporte del grupo de investigación y las líneas de investigacion asociadas al programa Formación\n2). Registro de Semilleros de investigación Asociados al programa de Formación', 'DINAMI SENNOVA'),
(91,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '5. Investigación innovación y/o creación artística y cultural.', '5.2.1.1', 'Evidencia que contenga:\n1). Soporte del grupo de investigación y las líneas de investigacion asociadas al programa Formación\n2). Registro de Semilleros de investigación Asociados al programa de Formación', 'Coordinador Académico'),
(92,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '5. Investigación innovación y/o creación artística y cultural.', '5.2.1.1', 'Evidencia que contenga:\n1). Soporte del grupo de investigación y las líneas de investigacion asociadas al programa Formación\n2). Registro de Semilleros de investigación Asociados al programa de Formación', 'INSTRUCTO SENNOVA'),
(93,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '5. Investigación innovación y/o creación artística y cultural.', '5.2.1.2', 'Reporte de la asignación de horas a instructores para investigación en el programa de Formación.', 'Egresado'),
(94,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '5. Investigación innovación y/o creación artística y cultural.', '5.2.1.2', 'Reporte de la asignación de horas a instructores para investigación en el programa de Formación.', 'INSTRUCTOR'),
(95,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '5. Investigación innovación y/o creación artística y cultural.', '5.2.1.2', 'Reporte de la asignación de horas a instructores para investigación en el programa de Formación.', 'Coordinador Académico'),
(96,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '5. Investigación innovación y/o creación artística y cultural.', '5.2.1.2', 'Reporte de la asignación de horas a instructores para investigación en el programa de Formación.', 'DINAMI SENNOVA'),
(97,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '5. Investigación innovación y/o creación artística y cultural.', '5.3.1.1', 'Evidencia que contenga:\n1). Reporte de los proyectos de investigación del Centro de Formación asociados al programa.\n2). Productos de investigación asociados al Programa (Libros, Capítulos, artículos, patentes, revistas, publicaciones, entre otros)', 'DINAMI SENNOVA'),
(98,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '5. Investigación innovación y/o creación artística y cultural.', '5.3.1.1', 'Evidencia que contenga:\n1). Reporte de los proyectos de investigación del Centro de Formación asociados al programa.\n2). Productos de investigación asociados al Programa (Libros, Capítulos, artículos, patentes, revistas, publicaciones, entre otros)', 'INSTRUCTOR SENOVA'),
(99,  '228118', 'Análisis y Desarrollo de Software (ADSO)', '5. Investigación innovación y/o creación artística y cultural.', '5.3.1.1', 'Evidencia que contenga:\n1). Reporte de los proyectos de investigación del Centro de Formación asociados al programa.\n2). Productos de investigación asociados al Programa (Libros, Capítulos, artículos, patentes, revistas, publicaciones, entre otros)', 'Aprendiz'),
(100, '228118', 'Análisis y Desarrollo de Software (ADSO)', '5. Investigación innovación y/o creación artística y cultural.', '5.3.1.1', 'Evidencia que contenga:\n1). Reporte de los proyectos de investigación del Centro de Formación asociados al programa.\n2). Productos de investigación asociados al Programa (Libros, Capítulos, artículos, patentes, revistas, publicaciones, entre otros)', 'ASEGURAMIENTO'),
(101, '228118', 'Análisis y Desarrollo de Software (ADSO)', '6.Relación con el sector externo', '6.1.1.1', 'Adjunte las evidencias que apliquen al programa de formación:\n* Acuerdos y /o Alianzas para el desarrollo del programa de formación \n* Convenios Docencia Servicio (si aplica)\n* Actas de intención y proyectos, para el fortalecimiento tecnológico y de los programas de formación del SENA\n* Convenios derivados para la cadena de formación con las IES.\n*Entre otros documentos que pueda demostrar la articulación del programa de formación con el sector externo.', 'Egresado'),
(102, '228118', 'Análisis y Desarrollo de Software (ADSO)', '6.Relación con el sector externo', '6.1.1.1', 'Adjunte las evidencias que apliquen al programa de formación:\n* Acuerdos y /o Alianzas para el desarrollo del programa de formación \n* Convenios Docencia Servicio (si aplica)\n* Actas de intención y proyectos, para el fortalecimiento tecnológico y de los programas de formación del SENA\n* Convenios derivados para la cadena de formación con las IES.\n*Entre otros documentos que pueda demostrar la articulación del programa de formación con el sector externo.', 'INSTRUCTOR'),
(103, '228118', 'Análisis y Desarrollo de Software (ADSO)', '6.Relación con el sector externo', '6.1.1.1', 'Adjunte las evidencias que apliquen al programa de formación:\n* Acuerdos y /o Alianzas para el desarrollo del programa de formación \n* Convenios Docencia Servicio (si aplica)\n* Actas de intención y proyectos, para el fortalecimiento tecnológico y de los programas de formación del SENA\n* Convenios derivados para la cadena de formación con las IES.\n*Entre otros documentos que pueda demostrar la articulación del programa de formación con el sector externo.', 'Profesional de Aseguramiento de Calidad'),
(104, '228118', 'Análisis y Desarrollo de Software (ADSO)', '6.Relación con el sector externo', '6.1.1.1', 'Adjunte las evidencias que apliquen al programa de formación:\n* Acuerdos y /o Alianzas para el desarrollo del programa de formación \n* Convenios Docencia Servicio (si aplica)\n* Actas de intención y proyectos, para el fortalecimiento tecnológico y de los programas de formación del SENA\n* Convenios derivados para la cadena de formación con las IES.\n*Entre otros documentos que pueda demostrar la articulación del programa de formación con el sector externo.', 'COORD. FORMAC'),
(105, '228118', 'Análisis y Desarrollo de Software (ADSO)', '6.Relación con el sector externo', '6.1.2.1', 'Adjunte las evidencias que apliquen al programa de formación:\n*Reporte de proyectos presentados por aprendices y/o egresados del programa de formacion a Fondo emprender u Otras fuentes de financiación.\n* Reporte o acciones del área de emprendimiento asociados al programa.\n* Soportes de Producción de centros. (si Aplica)\n* Servicios tecnológicos prestados desde el programa de formación. (Si aplica)\n*Entre otros documentos que pueda demostrar la interacción con el sector externo que logre evidenciar la vinculación de la comunidad y sector productivo, social, cultural, público y privado.', 'Egresado'),
(106, '228118', 'Análisis y Desarrollo de Software (ADSO)', '6.Relación con el sector externo', '6.1.2.1', 'Adjunte las evidencias que apliquen al programa de formación:\n*Reporte de proyectos presentados por aprendices y/o egresados del programa de formacion a Fondo emprender u Otras fuentes de financiación.\n* Reporte o acciones del área de emprendimiento asociados al programa.\n* Soportes de Producción de centros. (si Aplica)\n* Servicios tecnológicos prestados desde el programa de formación. (Si aplica)\n*Entre otros documentos que pueda demostrar la interacción con el sector externo que logre evidenciar la vinculación de la comunidad y sector productivo, social, cultural, público y privado.', 'ADMON EDUCAT'),
(107, '228118', 'Análisis y Desarrollo de Software (ADSO)', '6.Relación con el sector externo', '6.1.2.1', 'Adjunte las evidencias que apliquen al programa de formación:\n*Reporte de proyectos presentados por aprendices y/o egresados del programa de formacion a Fondo emprender u Otras fuentes de financiación.\n* Reporte o acciones del área de emprendimiento asociados al programa.\n* Soportes de Producción de centros. (si Aplica)\n* Servicios tecnológicos prestados desde el programa de formación. (Si aplica)\n*Entre otros documentos que pueda demostrar la interacción con el sector externo que logre evidenciar la vinculación de la comunidad y sector productivo, social, cultural, público y privado.', 'LIDER EMPRENDIMIENTO'),
(108, '228118', 'Análisis y Desarrollo de Software (ADSO)', '6.Relación con el sector externo', '6.1.2.1', 'Adjunte las evidencias que apliquen al programa de formación:\n*Reporte de proyectos presentados por aprendices y/o egresados del programa de formacion a Fondo emprender u Otras fuentes de financiación.\n* Reporte o acciones del área de emprendimiento asociados al programa.\n* Soportes de Producción de centros. (si Aplica)\n* Servicios tecnológicos prestados desde el programa de formación. (Si aplica)\n*Entre otros documentos que pueda demostrar la interacción con el sector externo que logre evidenciar la vinculación de la comunidad y sector productivo, social, cultural, público y privado.', 'ETAPA PROUCTIVA'),
(109, '228118', 'Análisis y Desarrollo de Software (ADSO)', '6.Relación con el sector externo', '6.1.2.2', 'Proyectos desarrollados articulados con el Sector externo (Investigación, Productivos, otros)', 'Cordinación Formación'),
(110, '228118', 'Análisis y Desarrollo de Software (ADSO)', '6.Relación con el sector externo', '6.1.2.2', 'Proyectos desarrollados articulados con el Sector externo (Investigación, Productivos, otros)', 'DINAMI SENNOVA'),
(111, '228118', 'Análisis y Desarrollo de Software (ADSO)', '6.Relación con el sector externo', '6.1.2.2', 'Proyectos desarrollados articulados con el Sector externo (Investigación, Productivos, otros)', 'INSTRUCTOR'),
(112, '228118', 'Análisis y Desarrollo de Software (ADSO)', '6.Relación con el sector externo', '6.1.2.2', 'Proyectos desarrollados articulados con el Sector externo (Investigación, Productivos, otros)', 'ASEGURAMIENTO'),
(113, '228118', 'Análisis y Desarrollo de Software (ADSO)', '6.Relación con el sector externo', '6.1.2.3', 'Soportes del vínculo con el sector productivo en las diferentes etapas (Lectiva- productiva) y modalidades de etapa productiva, del programa de formación.', 'Aprendiz'),
(114, '228118', 'Análisis y Desarrollo de Software (ADSO)', '6.Relación con el sector externo', '6.1.2.3', 'Soportes del vínculo con el sector productivo en las diferentes etapas (Lectiva- productiva) y modalidades de etapa productiva, del programa de formación.', 'Egresado'),
(115, '228118', 'Análisis y Desarrollo de Software (ADSO)', '6.Relación con el sector externo', '6.1.2.3', 'Soportes del vínculo con el sector productivo en las diferentes etapas (Lectiva- productiva) y modalidades de etapa productiva, del programa de formación.', 'Profesional de Aseguramiento de Calidad'),
(116, '228118', 'Análisis y Desarrollo de Software (ADSO)', '6.Relación con el sector externo', '6.1.2.3', 'Soportes del vínculo con el sector productivo en las diferentes etapas (Lectiva- productiva) y modalidades de etapa productiva, del programa de formación.', 'Lider Contrato de Aprendizaje'),
(117, '228118', 'Análisis y Desarrollo de Software (ADSO)', '7. Instructores', '7.1.1.1', 'Plantilla de Instructores - Incluyendo las horas de  dedicación al  programa, con el perfil del instructor asociado, a la competencia del programa', 'Aprendiz'),
(118, '228118', 'Análisis y Desarrollo de Software (ADSO)', '7. Instructores', '7.1.1.1', 'Plantilla de Instructores - Incluyendo las horas de  dedicación al  programa, con el perfil del instructor asociado, a la competencia del programa', 'Egresado'),
(119, '228118', 'Análisis y Desarrollo de Software (ADSO)', '7. Instructores', '7.1.1.1', 'Plantilla de Instructores - Incluyendo las horas de  dedicación al  programa, con el perfil del instructor asociado, a la competencia del programa', 'Coordinador Académico'),
(120, '228118', 'Análisis y Desarrollo de Software (ADSO)', '7. Instructores', '7.1.1.1', 'Plantilla de Instructores - Incluyendo las horas de  dedicación al  programa, con el perfil del instructor asociado, a la competencia del programa', 'diseño curricular'),
(121, '228118', 'Análisis y Desarrollo de Software (ADSO)', '7. Instructores', '7.1.1.2', 'Anexo 2 Plan de contratación del periodo de Autoevaluación (inicial de cada vigencia)\nActas de comité de selección de banco de instructores', 'Subdirector'),
(122, '228118', 'Análisis y Desarrollo de Software (ADSO)', '7. Instructores', '7.1.1.2', 'Anexo 2 Plan de contratación del periodo de Autoevaluación (inicial de cada vigencia)\nActas de comité de selección de banco de instructores', 'Dinamizador Planeación'),
(123, '228118', 'Análisis y Desarrollo de Software (ADSO)', '7. Instructores', '7.1.1.2', 'Anexo 2 Plan de contratación del periodo de Autoevaluación (inicial de cada vigencia)\nActas de comité de selección de banco de instructores', 'ADMON EDUCAT'),
(124, '228118', 'Análisis y Desarrollo de Software (ADSO)', '7. Instructores', '7.1.1.2', 'Anexo 2 Plan de contratación del periodo de Autoevaluación (inicial de cada vigencia)\nActas de comité de selección de banco de instructores', 'ASEGURAMIENTO'),
(125, '228118', 'Análisis y Desarrollo de Software (ADSO)', '7. Instructores', '7.1.1.3', 'Reporte de contratos del sistema de información de contratistas.', 'Subdirector'),
(126, '228118', 'Análisis y Desarrollo de Software (ADSO)', '7. Instructores', '7.1.1.3', 'Reporte de contratos del sistema de información de contratistas.', 'Coordinador Academico'),
(127, '228118', 'Análisis y Desarrollo de Software (ADSO)', '7. Instructores', '7.1.1.3', 'Reporte de contratos del sistema de información de contratistas.', 'ADMON EDUCAT'),
(128, '228118', 'Análisis y Desarrollo de Software (ADSO)', '7. Instructores', '7.1.1.3', 'Reporte de contratos del sistema de información de contratistas.', 'Dinamizador Planeación'),
(129, '228118', 'Análisis y Desarrollo de Software (ADSO)', '7. Instructores', '7.2.1.1', 'Evidencias de Talento Humano que contenga:\n1) Reportes SEMMI (vinculación / actual) según periodo a evaluar.\n2) Participación de instructores del programa en el Plan de Estímulos\n3) Informe estadístico de la Participación de instructores en el plan de bienestar', 'ENI'),
(130, '228118', 'Análisis y Desarrollo de Software (ADSO)', '7. Instructores', '7.2.1.1', 'Evidencias de Talento Humano que contenga:\n1) Reportes SEMMI (vinculación / actual) según periodo a evaluar.\n2) Participación de instructores del programa en el Plan de Estímulos\n3) Informe estadístico de la Participación de instructores en el plan de bienestar', 'Instructor'),
(131, '228118', 'Análisis y Desarrollo de Software (ADSO)', '7. Instructores', '7.2.1.1', 'Evidencias de Talento Humano que contenga:\n1) Reportes SEMMI (vinculación / actual) según periodo a evaluar.\n2) Participación de instructores del programa en el Plan de Estímulos\n3) Informe estadístico de la Participación de instructores en el plan de bienestar', 'ADMON EDUCAT'),
(132, '228118', 'Análisis y Desarrollo de Software (ADSO)', '7. Instructores', '7.2.1.1', 'Evidencias de Talento Humano que contenga:\n1) Reportes SEMMI (vinculación / actual) según periodo a evaluar.\n2) Participación de instructores del programa en el Plan de Estímulos\n3) Informe estadístico de la Participación de instructores en el plan de bienestar', 'ASEGURAMIENTO'),
(133, '228118', 'Análisis y Desarrollo de Software (ADSO)', '7. Instructores', '7.2.1.2', 'Informe de capacitaciones o formación en pedagogía técnica y trasversal que hayan recibido los instructores del programa (ENI)', 'EPC'),
(134, '228118', 'Análisis y Desarrollo de Software (ADSO)', '7. Instructores', '7.2.1.2', 'Informe de capacitaciones o formación en pedagogía técnica y trasversal que hayan recibido los instructores del programa (ENI)', 'Instructor'),
(135, '228118', 'Análisis y Desarrollo de Software (ADSO)', '7. Instructores', '7.2.1.2', 'Informe de capacitaciones o formación en pedagogía técnica y trasversal que hayan recibido los instructores del programa (ENI)', 'Coordinador de Formacion Profesional'),
(136, '228118', 'Análisis y Desarrollo de Software (ADSO)', '7. Instructores', '7.2.1.2', 'Informe de capacitaciones o formación en pedagogía técnica y trasversal que hayan recibido los instructores del programa (ENI)', 'ENI'),
(137, '228118', 'Análisis y Desarrollo de Software (ADSO)', '7. Instructores', '7.3.1.2', 'Evidencia que contenga:\n1) Consolidado resultados evaluación  del desempeño de instructores del programa.\n2) Informes de Supervisión de Contratos.\n3) Seguimiento Ejecución de la Formación del programa por medio del GFPI-F-025 y/o documentos complementarios utilizados para la verificación de las formaciones presenciales y virtuales.\n4) Reporte de horas asignadas a los instructores del programa de formación registrados en SOFIA Plus en el P02-Gestión de Tiempos labores formativas, académicas, docentes, científicas, culturales y de extensión, Diagrama del instructor.', 'Subdirector'),
(138, '228118', 'Análisis y Desarrollo de Software (ADSO)', '7. Instructores', '7.3.1.2', 'Evidencia que contenga:\n1) Consolidado resultados evaluación  del desempeño de instructores del programa.\n2) Informes de Supervisión de Contratos.\n3) Seguimiento Ejecución de la Formación del programa por medio del GFPI-F-025 y/o documentos complementarios utilizados para la verificación de las formaciones presenciales y virtuales.\n4) Reporte de horas asignadas a los instructores del programa de formación registrados en SOFIA Plus en el P02-Gestión de Tiempos labores formativas, académicas, docentes, científicas, culturales y de extensión, Diagrama del instructor.', 'Coordinador Academico'),
(139, '228118', 'Análisis y Desarrollo de Software (ADSO)', '7. Instructores', '7.3.1.2', 'Evidencia que contenga:\n1) Consolidado resultados evaluación  del desempeño de instructores del programa.\n2) Informes de Supervisión de Contratos.\n3) Seguimiento Ejecución de la Formación del programa por medio del GFPI-F-025 y/o documentos complementarios utilizados para la verificación de las formaciones presenciales y virtuales.\n4) Reporte de horas asignadas a los instructores del programa de formación registrados en SOFIA Plus en el P02-Gestión de Tiempos labores formativas, académicas, docentes, científicas, culturales y de extensión, Diagrama del instructor.', 'ADMON EDUCAT'),
(140, '228118', 'Análisis y Desarrollo de Software (ADSO)', '7. Instructores', '7.3.1.2', 'Evidencia que contenga:\n1) Consolidado resultados evaluación  del desempeño de instructores del programa.\n2) Informes de Supervisión de Contratos.\n3) Seguimiento Ejecución de la Formación del programa por medio del GFPI-F-025 y/o documentos complementarios utilizados para la verificación de las formaciones presenciales y virtuales.\n4) Reporte de horas asignadas a los instructores del programa de formación registrados en SOFIA Plus en el P02-Gestión de Tiempos labores formativas, académicas, docentes, científicas, culturales y de extensión, Diagrama del instructor.', 'EPC'),
(141, '228118', 'Análisis y Desarrollo de Software (ADSO)', '8. Medios Educativos', '8.1.1.1', 'Plantilla validación medios Educativos del programa\nsi aplica: Verificación a través la plantilla de los medios educativos en el caso que existan convenios, escenarios de prácticas o ambientes externos.', 'Profesional Bienestar al Aprendiz'),
(142, '228118', 'Análisis y Desarrollo de Software (ADSO)', '8. Medios Educativos', '8.1.1.1', 'Plantilla validación medios Educativos del programa\nsi aplica: Verificación a través la plantilla de los medios educativos en el caso que existan convenios, escenarios de prácticas o ambientes externos.', 'Instructor'),
(143, '228118', 'Análisis y Desarrollo de Software (ADSO)', '8. Medios Educativos', '8.1.1.1', 'Plantilla validación medios Educativos del programa\nsi aplica: Verificación a través la plantilla de los medios educativos en el caso que existan convenios, escenarios de prácticas o ambientes externos.', 'Subdirector'),
(144, '228118', 'Análisis y Desarrollo de Software (ADSO)', '8. Medios Educativos', '8.1.1.1', 'Plantilla validación medios Educativos del programa\nsi aplica: Verificación a través la plantilla de los medios educativos en el caso que existan convenios, escenarios de prácticas o ambientes externos.', 'Aprendiz'),
(145, '228118', 'Análisis y Desarrollo de Software (ADSO)', '8. Medios Educativos', '8.1.2.1', 'Plan de mantenimiento, actualización y reposición de los medios educativos.', 'Egresado'),
(146, '228118', 'Análisis y Desarrollo de Software (ADSO)', '8. Medios Educativos', '8.1.2.1', 'Plan de mantenimiento, actualización y reposición de los medios educativos.', 'Instructor'),
(147, '228118', 'Análisis y Desarrollo de Software (ADSO)', '8. Medios Educativos', '8.1.2.1', 'Plan de mantenimiento, actualización y reposición de los medios educativos.', 'Servicios Tecnológicos'),
(148, '228118', 'Análisis y Desarrollo de Software (ADSO)', '8. Medios Educativos', '8.1.2.1', 'Plan de mantenimiento, actualización y reposición de los medios educativos.', 'Dinamizador Planeación'),
(149, '228118', 'Análisis y Desarrollo de Software (ADSO)', '8. Medios Educativos', '8.2.1.1', 'Informe de biblioteca que contenga capacitación y estadísticas de los aprendices e instructores frente al uso de recursos bibliograficos (físicos y digitales) del programa de formación.', 'Instructor SENNOVA'),
(150, '228118', 'Análisis y Desarrollo de Software (ADSO)', '8. Medios Educativos', '8.2.1.1', 'Informe de biblioteca que contenga capacitación y estadísticas de los aprendices e instructores frente al uso de recursos bibliograficos (físicos y digitales) del programa de formación.', 'Instructor'),
(151, '228118', 'Análisis y Desarrollo de Software (ADSO)', '8. Medios Educativos', '8.2.1.1', 'Informe de biblioteca que contenga capacitación y estadísticas de los aprendices e instructores frente al uso de recursos bibliograficos (físicos y digitales) del programa de formación.', 'Aprendiz'),
(152, '228118', 'Análisis y Desarrollo de Software (ADSO)', '8. Medios Educativos', '8.2.1.1', 'Informe de biblioteca que contenga capacitación y estadísticas de los aprendices e instructores frente al uso de recursos bibliograficos (físicos y digitales) del programa de formación.', 'ASEGURAMIENTO'),
(153, '228118', 'Análisis y Desarrollo de Software (ADSO)', '9. Infraestructura física y tecnológica', '9.1.1.1', 'Evidencia que contenga:\n1. Fichas técnicas de los ambientes de formación\n2. Descripción general de la infraestructura que contribuye al desarrollo de la formación\n\nY convenios o contratos vigentes de infraestructura. (si aplica)', 'Subdirector'),
(154, '228118', 'Análisis y Desarrollo de Software (ADSO)', '9. Infraestructura física y tecnológica', '9.1.1.1', 'Evidencia que contenga:\n1. Fichas técnicas de los ambientes de formación\n2. Descripción general de la infraestructura que contribuye al desarrollo de la formación\n\nY convenios o contratos vigentes de infraestructura. (si aplica)', 'Instructor'),
(155, '228118', 'Análisis y Desarrollo de Software (ADSO)', '9. Infraestructura física y tecnológica', '9.1.1.1', 'Evidencia que contenga:\n1. Fichas técnicas de los ambientes de formación\n2. Descripción general de la infraestructura que contribuye al desarrollo de la formación\n\nY convenios o contratos vigentes de infraestructura. (si aplica)', 'Egresado'),
(156, '228118', 'Análisis y Desarrollo de Software (ADSO)', '9. Infraestructura física y tecnológica', '9.1.1.1', 'Evidencia que contenga:\n1. Fichas técnicas de los ambientes de formación\n2. Descripción general de la infraestructura que contribuye al desarrollo de la formación\n\nY convenios o contratos vigentes de infraestructura. (si aplica)', 'Aprendiz'),
(157, '228118', 'Análisis y Desarrollo de Software (ADSO)', '9. Infraestructura física y tecnológica', '9.1.1.2', 'Plantilla de infraestructura del programa de formación.\nNota: (si aplica) En el caso de programas de formación del área de la salud, relacione Actas y/o Informes con análisis de las acciones que realizan conjuntamente el programa con los escenarios de práctica, en sus procesos de certificación, acreditación, reconocimiento como hospital universitario y acciones de mejora. Relacione: Actas y/o Informes que evidencie, en el caso de programas de formación del área de la salud.', 'Coordinador Academico'),
(158, '228118', 'Análisis y Desarrollo de Software (ADSO)', '9. Infraestructura física y tecnológica', '9.1.1.2', 'Plantilla de infraestructura del programa de formación.\nNota: (si aplica) En el caso de programas de formación del área de la salud, relacione Actas y/o Informes con análisis de las acciones que realizan conjuntamente el programa con los escenarios de práctica, en sus procesos de certificación, acreditación, reconocimiento como hospital universitario y acciones de mejora. Relacione: Actas y/o Informes que evidencie, en el caso de programas de formación del área de la salud.', 'Instructor'),
(159, '228118', 'Análisis y Desarrollo de Software (ADSO)', '9. Infraestructura física y tecnológica', '9.1.1.2', 'Plantilla de infraestructura del programa de formación.\nNota: (si aplica) En el caso de programas de formación del área de la salud, relacione Actas y/o Informes con análisis de las acciones que realizan conjuntamente el programa con los escenarios de práctica, en sus procesos de certificación, acreditación, reconocimiento como hospital universitario y acciones de mejora. Relacione: Actas y/o Informes que evidencie, en el caso de programas de formación del área de la salud.', 'Subdirector'),
(160, '228118', 'Análisis y Desarrollo de Software (ADSO)', '9. Infraestructura física y tecnológica', '9.1.1.2', 'Plantilla de infraestructura del programa de formación.\nNota: (si aplica) En el caso de programas de formación del área de la salud, relacione Actas y/o Informes con análisis de las acciones que realizan conjuntamente el programa con los escenarios de práctica, en sus procesos de certificación, acreditación, reconocimiento como hospital universitario y acciones de mejora. Relacione: Actas y/o Informes que evidencie, en el caso de programas de formación del área de la salud.', 'Egresado'),
(161, '228118', 'Análisis y Desarrollo de Software (ADSO)', '9. Infraestructura física y tecnológica', '9.1.1.3', 'Descripción de la infraestructura tecnológica por parte del operador de servicios tecnológicos.', 'Coordinador Academico'),
(162, '228118', 'Análisis y Desarrollo de Software (ADSO)', '9. Infraestructura física y tecnológica', '9.1.1.3', 'Descripción de la infraestructura tecnológica por parte del operador de servicios tecnológicos.', 'Instructor'),
(163, '228118', 'Análisis y Desarrollo de Software (ADSO)', '9. Infraestructura física y tecnológica', '9.1.1.3', 'Descripción de la infraestructura tecnológica por parte del operador de servicios tecnológicos.', 'Servicios Tecnológicos'),
(164, '228118', 'Análisis y Desarrollo de Software (ADSO)', '9. Infraestructura física y tecnológica', '9.1.1.3', 'Descripción de la infraestructura tecnológica por parte del operador de servicios tecnológicos.', 'Dinamizador Planeación');