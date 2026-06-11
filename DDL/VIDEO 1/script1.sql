/* ============================================================
   SCRIPT DDL - SQL
   DDL significa Data Definition Language.
   Sirve para crear, modificar y eliminar estructuras de base de datos.
   Ejemplos: CREATE, ALTER, DROP, TRUNCATE.
   ============================================================ */


/* ============================================================
   1. CREAR UNA BASE DE DATOS
   ============================================================ */

CREATE DATABASE colegio_db;

-- Esta sentencia crea una base de datos llamada colegio_db.
-- En algunos motores como PostgreSQL o MySQL, luego debes conectarte a ella.


/* ============================================================
   2. CREAR UN ESQUEMA
   ============================================================ */

CREATE SCHEMA academico;

-- Un esquema sirve para organizar objetos dentro de una base de datos.
-- Por ejemplo: tablas, vistas, funciones, etc.


/* ============================================================
   3. CREAR UNA TABLA
   ============================================================ */

CREATE TABLE academico.alumnos (
    id_alumno      INT PRIMARY KEY,
    nombre         VARCHAR(100) NOT NULL,
    apellido       VARCHAR(100) NOT NULL,
    edad           INT,
    correo         VARCHAR(150),
    fecha_registro DATE
);

-- CREATE TABLE crea una tabla.
-- id_alumno es la clave primaria, es decir, identifica de forma única a cada alumno.
-- NOT NULL significa que el campo es obligatorio.
-- VARCHAR se usa para textos.
-- INT se usa para números enteros.
-- DATE se usa para fechas.


/* ============================================================
   4. CREAR OTRA TABLA CON CLAVE FORÁNEA
   ============================================================ */

CREATE TABLE academico.cursos (
    id_curso   INT PRIMARY KEY,
    nombre     VARCHAR(100) NOT NULL,
    creditos   INT NOT NULL
);

-- Esta tabla guarda los cursos disponibles.


CREATE TABLE academico.matriculas (
    id_matricula INT PRIMARY KEY,
    id_alumno    INT NOT NULL,
    id_curso     INT NOT NULL,
    fecha_matricula DATE NOT NULL,

    CONSTRAINT fk_matricula_alumno
        FOREIGN KEY (id_alumno)
        REFERENCES academico.alumnos(id_alumno),

    CONSTRAINT fk_matricula_curso
        FOREIGN KEY (id_curso)
        REFERENCES academico.cursos(id_curso)
);

-- Esta tabla relaciona alumnos con cursos.
-- FOREIGN KEY crea una relación entre tablas.
-- id_alumno se conecta con la tabla alumnos.
-- id_curso se conecta con la tabla cursos.


/* ============================================================
   5. AGREGAR UNA COLUMNA A UNA TABLA
   ============================================================ */

ALTER TABLE academico.alumnos
ADD telefono VARCHAR(20);

-- ALTER TABLE permite modificar la estructura de una tabla.
-- En este caso agregamos la columna telefono.


/* ============================================================
   6. MODIFICAR EL TIPO DE DATO DE UNA COLUMNA
   ============================================================ */

ALTER TABLE academico.alumnos
ALTER COLUMN telefono TYPE VARCHAR(30);

-- Esta sintaxis funciona en PostgreSQL.
-- Cambia el tamaño permitido del campo telefono de 20 a 30 caracteres.

-- En MySQL sería así:
-- ALTER TABLE academico.alumnos MODIFY telefono VARCHAR(30);


/* ============================================================
   7. AGREGAR UNA RESTRICCIÓN UNIQUE
   ============================================================ */

ALTER TABLE academico.alumnos
ADD CONSTRAINT uq_alumnos_correo UNIQUE (correo);

-- UNIQUE evita que se repita un valor.
-- En este caso, no puede haber dos alumnos con el mismo correo.


/* ============================================================
   8. AGREGAR UNA RESTRICCIÓN CHECK
   ============================================================ */

ALTER TABLE academico.alumnos
ADD CONSTRAINT chk_alumnos_edad CHECK (edad >= 0);

-- CHECK valida una condición.
-- En este ejemplo, la edad no puede ser negativa.


/* ============================================================
   9. CREAR UN ÍNDICE
   ============================================================ */

CREATE INDEX idx_alumnos_apellido
ON academico.alumnos(apellido);

-- Un índice ayuda a que las búsquedas sean más rápidas.
-- Por ejemplo, si buscamos alumnos por apellido.


/* ============================================================
   10. CREAR UNA VISTA
   ============================================================ */

CREATE VIEW academico.vw_alumnos_matriculados AS
SELECT
    a.id_alumno,
    a.nombre,
    a.apellido,
    c.nombre AS curso,
    m.fecha_matricula
FROM academico.alumnos a
JOIN academico.matriculas m
    ON a.id_alumno = m.id_alumno
JOIN academico.cursos c
    ON m.id_curso = c.id_curso;

-- Una vista es como una consulta guardada.
-- No necesariamente guarda datos físicamente.
-- Sirve para consultar información ya preparada.


/* ============================================================
   11. RENOMBRAR UNA TABLA
   ============================================================ */

ALTER TABLE academico.cursos
RENAME TO asignaturas;

-- Cambia el nombre de la tabla cursos a asignaturas.
-- Ojo: si otras tablas dependen de ella, debes tener cuidado.


/* ============================================================
   12. ELIMINAR UNA COLUMNA
   ============================================================ */

ALTER TABLE academico.alumnos
DROP COLUMN telefono;

-- Elimina la columna telefono de la tabla alumnos.
-- Cuidado: también se eliminan los datos guardados en esa columna.


/* ============================================================
   13. VACIAR UNA TABLA
   ============================================================ */

TRUNCATE TABLE academico.matriculas;

-- TRUNCATE elimina todos los registros de una tabla.
-- Es más rápido que DELETE, pero no elimina la estructura de la tabla.
-- La tabla sigue existiendo.


/* ============================================================
   14. ELIMINAR UNA VISTA
   ============================================================ */

DROP VIEW academico.vw_alumnos_matriculados;

-- Elimina la vista creada anteriormente.


/* ============================================================
   15. ELIMINAR UNA TABLA
   ============================================================ */

DROP TABLE academico.matriculas;

-- DROP TABLE elimina la tabla completa.
-- Se pierde la estructura y también los datos.


/* ============================================================
   16. ELIMINAR UN ESQUEMA
   ============================================================ */

DROP SCHEMA academico;

-- Elimina el esquema.
-- Si tiene tablas u otros objetos dentro, puede fallar.
-- En PostgreSQL podrías usar:
-- DROP SCHEMA academico CASCADE;


/* ============================================================
   17. ELIMINAR UNA BASE DE DATOS
   ============================================================ */

DROP DATABASE colegio_db;

-- Elimina completamente la base de datos.
-- Cuidado: esta operación borra todo lo que contiene.