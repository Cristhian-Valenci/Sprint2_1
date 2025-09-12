-- TIENDA
/* 1 */ SELECT nombre FROM producto;
/* 2 */ SELECT nombre, precio FROM producto;
/* 3 */ SHOW COLUMNS FROM producto;
/* 4 */SELECT nombre, precio, precio * 1.16 FROM producto;
/* 5 */SELECT nombre, precio AS euros, precio * 1.16 AS dolares_estadounidenses FROM producto;
/* 6 */SELECT UPPER(nomb8re), precio FROM producto;
/* 7 */SELECT LOWER(nombre), precio FROM producto;
/* 8 */SELECT nombre, UPPER(LEFT(nombre, 2)) FROM fabricante;
/* 9 */SELECT nombre, ROUND(precio) FROM producto;
/* 10 */SELECT nombre, TRUNCATE(precio, 0) FROM producto;
/* 11 */SELECT codigo_fabricante FROM producto;
/* 12 */SELECT DISTINCT codigo_fabricante FROM producto;
/* 13 */SELECT nombre FROM fabricante ORDER BY nombre ASC;
/* 14 */SELECT nombre FROM fabricante ORDER BY nombre DESC;
/* 15 */SELECT nombre FROM producto ORDER BY nombre ASC, precio DESC;
/* 16 */SELECT * FROM fabricante LIMIT 5;
/* 17 */SELECT * FROM fabricante LIMIT 2 OFFSET 3;
/* 18 */SELECT nombre, precio FROM producto ORDER BY precio ASC LIMIT 1;
/* 19 */SELECT nombre, precio FROM producto ORDER BY precio DESC LIMIT 1;
/* 20 */SELECT nombre FROM producto WHERE codigo_fabricante LIKE 2;
/* 21 */SELECT producto.nombre, producto.precio, fabricante.nombre FROM producto
JOIN fabricante ON producto.codigo_fabricante = fabricante.codigo;
/* 22 */SELECT producto.nombre, producto.precio, fabricante.nombre FROM producto
JOIN fabricante ON producto.codigo_fabricante = fabricante.codigo
ORDER BY fabricante.nombre ASC;
/* 23 */SELECT producto.nombre, producto.codigo, fabricante.codigo, fabricante.nombre FROM producto
JOIN fabricante ON producto.codigo_fabricante = fabricante.codigo;
/* 24 */SELECT producto.nombre, producto.precio, fabricante.nombre FROM producto
JOIN fabricante ON producto.codigo_fabricante = fabricante.codigo
ORDER BY producto.precio ASC LIMIT 1;
/* 25 */SELECT producto.nombre, producto.precio, fabricante.nombre FROM producto
JOIN fabricante ON producto.codigo_fabricante = fabricante.codigo
ORDER BY producto.precio DESC LIMIT 1;
/* 26 */SELECT * FROM producto
JOIN fabricante ON producto.codigo_fabricante = fabricante.codigo
WHERE fabricante.nombre LIKE 'Lenovo';
/* 27 */SELECT * FROM producto
JOIN fabricante ON producto.codigo_fabricante = fabricante.codigo
WHERE fabricante.nombre LIKE 'Crucial'
AND producto.precio <= 200;
/* 28 */SELECT * FROM producto
JOIN fabricante ON producto.codigo_fabricante = fabricante.codigo
WHERE fabricante.nombre LIKE 'Asus'
OR fabricante.nombre LIKE 'Hewlett-Packard'
OR fabricante.nombre LIKE 'Seagate';
/* 29 */SELECT * FROM producto
JOIN fabricante ON producto.codigo_fabricante = fabricante.codigo
WHERE fabricante.nombre IN ('Asus','Hewlett-Packard', 'Seagate');
/* 30 */SELECT producto.nombre, producto.precio FROM producto
JOIN fabricante ON producto.codigo_fabricante = fabricante.codigo
WHERE fabricante.nombre LIKE '%e';
/* 31 */SELECT producto.nombre, producto.precio FROM producto
JOIN fabricante ON producto.codigo_fabricante = fabricante.codigo
WHERE fabricante.nombre LIKE '%w%';
/* 32 */SELECT producto.nombre, producto.precio, fabricante.nombre FROM producto
JOIN fabricante ON producto.codigo_fabricante = fabricante.codigo
WHERE producto.precio >= 180
ORDER BY producto.precio DESC, producto.nombre ASC;
/* 33 */SELECT DISTINCT fabricante.nombre, fabricante.codigo FROM fabricante
JOIN producto ON producto.codigo_fabricante = fabricante.codigo;
/* 34 */SELECT fabricante.nombre, producto.nombre FROM fabricante
LEFT JOIN producto ON producto.codigo_fabricante = fabricante.codigo;
/* 35 */SELECT fabricante.nombre FROM fabricante
LEFT JOIN producto ON producto.codigo_fabricante = fabricante.codigo
WHERE producto.nombre IS NULL;
/* 36 */SELECT nombre FROM producto
WHERE codigo_fabricante IN (
    SELECT codigo
    FROM fabricante
    WHERE nombre LIKE 'Lenovo' );
/* 37 */SELECT nombre FROM producto
    WHERE codigo_fabricante IN (
      SELECT codigo
      FROM fabricante 
      WHERE nombre = 'Lenovo')
	AND precio = (
    SELECT MAX(precio) FROM producto
    WHERE codigo_fabricante IN (
    SELECT codigo
    FROm fabricante 
    WHERE nombre = 'Lenovo') );
/* 38 */SELECT * FROM producto
INNER JOIN fabricante ON producto.codigo_fabricante = fabricante.codigo
WHERE fabricante.nombre LIKE  'Lenovo'
ORDER BY producto.precio DESC LIMIT 1;
/* 39 */SELECT * FROM producto
INNER JOIN fabricante ON producto.codigo_fabricante = fabricante.codigo
WHERE fabricante.nombre LIKE  'Hewlett-Packard'
ORDER BY producto.precio ASC LIMIT 1;
/* 40 */SELECT producto.nombre FROM producto
 JOIN fabricante ON producto.codigo_fabricante = fabricante.codigo
WHERE producto.precio <= ( SELECT MAX(producto.precio) FROM producto
                            JOIN fabricante ON producto.codigo_fabricante = fabricante.codigo
                            WHERE fabricante.nombre = 'Lenovo' );
                            
                            
-- UNIVERSIDAD
/* 1 */SELECT apellido1, apellido2, nombre FROM persona
WHERE tipo LIKE  'alumno'
ORDER BY apellido1 ASC, apellido2 ASC, nombre ASC;
/* 2 */SELECT apellido1, apellido2, nombre FROM persona
WHERE tipo LIKE  'alumno'
AND telefono IS NULL;
/* 3 */SELECT apellido1, apellido2, nombre FROM persona
WHERE tipo LIKE  'alumno'
AND YEAR(fecha_nacimiento) = 1999;
/* 4 */SELECT apellido1, apellido2, nombre FROM persona
WHERE tipo LIKE  'profesor'
AND telefono IS NULL
AND nif LIKE '%K';
/* 5 */SELECT * FROM asignatura
WHERE cuatrimestre LIKE '1'
AND curso LIKE '3'
AND id_grado LIKE '7';
/* 6 */SELECT persona.apellido1, persona.apellido2, persona.nombre, departamento.nombre FROM persona
JOIN departamento ON persona.id = departamento.id
WHERE persona.tipo LIKE 'profesor'
ORDER BY persona.apellido1 ASC, persona.apellido2 ASC, persona.nombre ASC;
/* 7 */SELECT asignatura.nombre, curso_escolar.anyo_inicio, curso_escolar.anyo_fin FROM alumno_se_matricula_asignatura
JOIN curso_escolar ON curso_escolar.id = alumno_se_matricula_asignatura.id_curso_escolar
JOIN asignatura ON asignatura.id = alumno_se_matricula_asignatura.id_asignatura
JOIN persona ON persona.id = alumno_se_matricula_asignatura.id_alumno
WHERE persona.nif LIKE '26902806M';
/* 8 */SELECT DISTINCT departamento.nombre FROM asignatura
JOIN profesor ON profesor.id_profesor = asignatura.id_profesor
JOIN departamento ON departamento.id = profesor.id_departamento
WHERE asignatura.id_grado = 4
AND asignatura.id_profesor IS NOT NULL;
/* 9 */SELECT DISTINCT persona.nombre, persona.apellido1, persona.apellido2 FROM persona
JOIN alumno_se_matricula_asignatura ON alumno_se_matricula_asignatura.id_alumno = persona.id
WHERE persona.tipo LIKE 'alumno'
AND alumno_se_matricula_asignatura.id_curso_escolar LIKE '5'
AND alumno_se_matricula_asignatura.id_asignatura IS NOT NULL;


-- LEF JOIN AND RIGHT JOIN
/* 1 */SELECT departamento.nombre, persona.apellido1, persona.apellido2, persona.nombre FROM persona
LEFT JOIN departamento ON departamento.id = persona.id
WHERE persona.tipo LIKE 'profesor'
ORDER BY departamento.nombre ASC,
persona.apellido1 ASC,
persona.apellido2 ASC,
persona.nombre ASC;
/* 2 */SELECT persona.apellido1, persona.apellido2, persona.nombre FROM persona
LEFT JOIN profesor ON profesor.id_profesor = persona.id
LEFT JOIN departamento ON departamento.id = profesor.id_departamento
WHERE persona.tipo LIKE 'profesor'
AND profesor.id_departamento IS NULL; -- todos los profesores estan asociados a un departamento.
/* 3 */SELECT departamento.nombre FROM departamento
LEFT JOIN profesor ON profesor.id_departamento = departamento.id
WHERE profesor.id_profesor IS NULL;
/* 4 */SELECT persona.nombre, persona.apellido1, persona.apellido2 FROM persona
LEFT JOIN profesor ON profesor.id_profesor = persona.id
LEFT JOIN asignatura ON asignatura.id_profesor = profesor.id_profesor
WHERE asignatura.id_profesor IS NULL
AND persona.tipo LIKE 'profesor';
/* 5 */SELECT * FROM profesor
RIGHT JOIN asignatura ON profesor.id_profesor = asignatura.id_profesor
WHERE asignatura.id_profesor IS NULL;

-- CONSULTAS RESUMEN:
/* 1 */SELECT COUNT(id) FROM persona
WHERE tipo LIKE 'alumno';
/* 2 */SELECT COUNT(id) FROM persona
WHERE tipo LIKE 'alumno' AND fecha_nacimiento LIKE '1999%';
/* 3 */SELECT COUNT(profesor.id_profesor), departamento.nombre FROM profesor
JOIN departamento ON profesor.id_departamento = departamento.id
GROUP BY departamento.nombre
ORDER BY COUNT(profesor.id_profesor) DESC;
/* 4 */SELECT departamento.nombre, COUNT(profesor.id_profesor) FROM departamento
LEFT JOIN profesor ON profesor.id_departamento = departamento.id
GROUP BY departamento.nombre;
/* 5 */SELECT grado.nombre, COUNT(asignatura.id) FROM grado
LEFT JOIN asignatura ON asignatura.id_grado = grado.id
GROUP BY grado.nombre
ORDER BY COUNT(asignatura.id) DESC;
/* 6 */SELECT grado.nombre, COUNT(asignatura.id) FROM grado
LEFT JOIN asignatura ON asignatura.id_grado = grado.id
GROUP BY grado.nombre
HAVING COUNT(asignatura.id) > 40;
/* 7 */SELECT grado.nombre, asignatura.tipo, SUM(asignatura.creditos) FROM grado
LEFT JOIN asignatura ON asignatura.id_grado = grado.id
GROUP BY grado.nombre, asignatura.tipo;
/* 8 */SELECT curso_escolar.anyo_inicio, COUNT(alumno_se_matricula_asignatura.id_alumno) FROM curso_escolar
LEFT JOIN alumno_se_matricula_asignatura ON alumno_se_matricula_asignatura.id_curso_escolar = curso_escolar.id
GROUP BY curso_escolar.anyo_inicio;
/* 9 */SELECT persona.id, persona.nombre, persona.apellido1, persona.apellido2, COUNT(asignatura.id)  FROM persona
LEFT JOIN profesor ON profesor.id_profesor = persona.id
LEFT JOIN asignatura ON asignatura.id_profesor = profesor.id_profesor
WHERE persona.tipo = 'profesor'
GROUP BY persona.id, persona.nombre, persona.apellido1, persona.apellido2
ORDER BY asignatura.id DESC;
/* 10 */SELECT * FROM persona
WHERE tipo LIKE 'alumno'
ORDER BY fecha_nacimiento DESC LIMIT 1;
/* 11 */SELECT profesor.id_profesor FROM profesor
 LEFT JOIN asignatura ON asignatura.id_profesor = profesor.id_profesor
WHERE profesor.id_departamento IS NOT NULL
AND asignatura.id_profesor IS NULL;






































