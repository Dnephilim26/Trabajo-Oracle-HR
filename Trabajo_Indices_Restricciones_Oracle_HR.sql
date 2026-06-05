-- ==========================================================
-- TRABAJO: ÍNDICES Y RESTRICCIONES EN ORACLE - ESQUEMA HR
-- ESTUDIANTE: DIDIER FERNANDEZ TROCHEZ
-- PROGRAMA: Ingeniería Informática
-- DESCRIPCIÓN:
-- Script consolidado de todas las instrucciones ejecutadas
-- en la práctica sobre índices, restricciones y transacciones.
-- ==========================================================

-- ==========================================================
-- 1. CONSULTA DE ÍNDICES EN EMPLOYEES Y DEPARTMENTS
-- ==========================================================

SELECT index_name,
table_name,
uniqueness
FROM user_indexes
WHERE table_name IN ('EMPLOYEES', 'DEPARTMENTS')
ORDER BY table_name;

-- ==========================================================
-- 2. DESACTIVACIÓN DE RESTRICCIONES
-- ==========================================================

-- EMPLOYEES
ALTER TABLE employees DISABLE CONSTRAINT emp_manager_fk;
ALTER TABLE employees DISABLE CONSTRAINT emp_dept_fk;
ALTER TABLE employees DISABLE CONSTRAINT emp_job_fk;
ALTER TABLE employees DISABLE CONSTRAINT emp_emp_id_pk CASCADE;

-- DEPARTMENTS
ALTER TABLE departments DISABLE CONSTRAINT dept_mgr_fk;
ALTER TABLE departments DISABLE CONSTRAINT dept_loc_fk;
ALTER TABLE departments DISABLE CONSTRAINT dept_id_pk CASCADE;

-- ==========================================================
-- 3. INSERCIÓN DE REGISTROS INVÁLIDOS
-- ==========================================================

-- Registro inválido en DEPARTMENTS
INSERT INTO departments
(department_id, department_name, manager_id, location_id)
VALUES
(999, 'Departamento Prueba', 9999, 9999);

-- Registro inválido en EMPLOYEES
INSERT INTO employees
(employee_id, first_name, last_name, email,
phone_number, hire_date, job_id,
salary, manager_id, department_id)
VALUES
(9999, 'Didier', 'Prueba', 'DPRUEBA',
'300.123.4567',
SYSDATE,
'XX_JOB',
8000,
9999,
999);

-- ==========================================================
-- 4. REACTIVACIÓN DE RESTRICCIONES
-- ==========================================================

ALTER TABLE employees ENABLE CONSTRAINT emp_emp_id_pk;
ALTER TABLE employees ENABLE CONSTRAINT emp_job_fk;
ALTER TABLE employees ENABLE CONSTRAINT emp_manager_fk;

ALTER TABLE departments ENABLE CONSTRAINT dept_id_pk;
ALTER TABLE departments ENABLE CONSTRAINT dept_mgr_fk;
ALTER TABLE departments ENABLE CONSTRAINT dept_loc_fk;

-- ==========================================================
-- 5. ELIMINACIÓN DE REGISTROS INVÁLIDOS
-- ==========================================================

DELETE FROM departments
WHERE department_id = 999;

DELETE FROM employees
WHERE employee_id = 9999;

-- ==========================================================
-- 6. RESTAURACIÓN CORRECTA DE RESTRICCIONES
-- ==========================================================

ALTER TABLE employees ENABLE CONSTRAINT emp_job_fk;
ALTER TABLE employees ENABLE CONSTRAINT emp_manager_fk;

ALTER TABLE departments ENABLE CONSTRAINT dept_loc_fk;

-- ==========================================================
-- 7. CREACIÓN DE TABLA DUPLICADA
-- ==========================================================

CREATE TABLE departments2 AS
SELECT *
FROM departments;

-- ==========================================================
-- 8. INSERCIÓN DE TRES TUPLAS EN DEPARTMENTS2
-- ==========================================================

INSERT INTO departments2
VALUES (300, 'Tecnología Educativa', 100, 1700);

INSERT INTO departments2
VALUES (301, 'Innovación', 101, 1700);

INSERT INTO departments2
VALUES (302, 'Investigación', 102, 1700);

-- Consulta de verificación
SELECT *
FROM departments2
WHERE department_id >= 300;

-- ==========================================================
-- 9. CONSULTA DESPUÉS DE REINICIAR SESIÓN
-- ==========================================================

SELECT *
FROM departments2
WHERE department_id >= 300;

-- ==========================================================
-- 10. BLOQUE ANÓNIMO PL/SQL SOBRE TRANSACCIONES
-- ==========================================================

SET SERVEROUTPUT ON;

BEGIN
DBMS_OUTPUT.PUT_LINE(
'Inicio de la transacción sobre DEPARTMENTS2'
);

INSERT INTO departments2
VALUES (
303,
'Laboratorio Oracle',
103,
1700
);

DBMS_OUTPUT.PUT_LINE(
'Fin de la transacción sobre DEPARTMENTS2'
);

COMMIT;
END;
/

-- ==========================================================
-- 11. EJEMPLO DE ROLLBACK
-- ==========================================================

INSERT INTO departments2
VALUES (
400,
'Departamento Temporal',
100,
1700
);

-- Verificar inserción
SELECT *
FROM departments2
WHERE department_id = 400;

-- Deshacer cambios
ROLLBACK;

-- Verificar eliminación
SELECT *
FROM departments2
WHERE department_id = 400;

-- ==========================================================
-- FIN DEL SCRIPT
-- ==========================================================
