Ejercicio 1 Crear Base de Datos 
Crear una base de datos llamada veterinaria_patitas_felices

CREATE TABLE veterinaria_patitas_felices;

Ejercicio 2 Crear tabla duenos 
Crear la tabla duenos con las siguientes columnas: 

CREATE TABLE duenos (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(50) NOT NULL,
  apellido VARCHAR(50) NOT NULL,
  telefono VARCHAR(20) NOT NULL,
  direccion VARCHAR(100)
);

Ejercicio 3 Crear tabla mascotas 
Crear la tabla mascotas con las siguientes columnas:

CREATE TABLE mascotas (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(50) NOT NULL,
  especie VARCHAR(30) NOT NULL,
  fecha_nacimiento DATE,
  id_dueno INT,
  FOREIGN KEY (id_dueno) REFERENCES duenos(id)
);

Ejercicio 4 Crear tabla veterinarios 
Crear la tabla veterinarios con las siguientes columnas:

CREATE TABLE veterinarios (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(50) NOT NULL,
  apellido VARCHAR(50) NOT NULL,
  matricula VARCHAR(20) NOT NULL UNIQUE,
  especialidad VARCHAR(50)
);

Ejercicio 5 crear tabla historial_clinico 
Crear la tabla historial_clinico con las siguientes columnas:

CREATE TABLE historial_clinico (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_mascota INT,
    id_veterinario INT,
    fecha_registro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    descripcion VARCHAR(250) NOT NULL,
    FOREIGN KEY (id_mascota) REFERENCES mascotas(id) ON DELETE CASCADE,
    FOREIGN KEY (id_veterinario) REFERENCES veterinarios(id) ON DELETE CASCADE
);

Ejercicio 6 insertar registros
Insertar: 
● 3 dueños con información completa 
● 3 mascotas, cada una asociada a un dueño 
● 2 veterinarios con especialidades distintas 
● 3 registros de historial clínico 

INSERT INTO duenos (nombre, apellido, telefono, direccion) VALUES
('Juan', 'Perez', '123456789', 'Calle Falsa 123'),
('Maria', 'Gomez', '987654321', 'Avenida Siempre Viva 456'),
('Carlos', 'Lopez', '555666777', 'Boulevard Central 789');

INSERT INTO mascotas (nombre, especie, fecha_nacimiento, id_dueno) VALUES
('Firulais', 'Perro', '2018-05-10', 1),
('Michi', 'Gato', '2020-08-15', 2),
('Nemo', 'Pez', '2021-03-22', 3);

INSERT INTO veterinarios (nombre, apellido, matricula, especialidad) VALUES
('Ana', 'Martinez', 'VET12345', 'Medicina General'),
('Luis', 'Rodriguez', 'VET67890', 'Cirugía');

INSERT INTO historial_clinico (id_mascota, id_veterinario, descripcion) VALUES
(1, 1, 'Chequeo general y vacunación.'),
(2, 2, 'Cirugía menor para extracción de cuerpo extraño.'),
(3, 1, 'Revisión anual y desparasitación.');

Ejercicio 7 Actualizar registros 
Realizar las siguientes actualizaciones: 
1. Cambiar la dirección de un dueño (por ID o nombre). 
2. Actualizar la especialidad de un veterinario (por ID o matrícula). 
3. Editar la descripción de un historial clínico (por ID).

UPDATE duenos SET direccion = 'Nueva Dirección 123' WHERE id = 1;
UPDATE veterinarios SET especialidad = 'Dermatología' WHERE matricula = 'VET12345';
UPDATE historial_clinico SET descripcion = 'Chequeo general, vacunación y desparasitación.' WHERE id = 1;

Ejercicio 8 Eliminar registros 
1. Eliminar una mascota (por ID o nombre). 
2. Verificar que se eliminen automáticamente los registros del historial clínico asociados (ON DELETE CASCADE). 

DELETE FROM mascotas WHERE id = 3;

-- verificar eliminación del historial clínico asociado:
SELECT * FROM historial_clinico WHERE id_mascota = 3; -- Esto debería devolver 0 filas si la eliminación en cascada funcionó correctamente.

Ejercicio 9 JOIN simple 
Consulta que muestre: 
● Nombre de la mascota 
● Especie 
● Nombre completo del dueño (nombre + apellido)

SELECT m.nombre AS nombre_mascota, m.especie, CONCAT(d.nombre, ' ', d.apellido) AS nombre_completo_dueno
FROM mascotas m
JOIN duenos d ON m.id_dueno = d.id;

Ejercicio 10 JOIN múltiple con historial
Consulta que muestre todas las entradas del historial clínico con: 
● Nombre y especie de la mascota 
● Nombre completo del dueño 
● Nombre completo del veterinario 
● Fecha de registro 
● Descripción 
Ordenados por fecha de registro descendente (DESC).

SELECT hc.fecha_registro, hc.descripcion,
       m.nombre AS nombre_mascota, m.especie,
       CONCAT(d.nombre, ' ', d.apellido) AS nombre_completo_dueno,
       CONCAT(v.nombre, ' ', v.apellido) AS nombre_completo_veterinario
FROM historial_clinico hc
JOIN mascotas m ON hc.id_mascota = m.id
JOIN duenos d ON m.id_dueno = d.id
JOIN veterinarios v ON hc.id_veterinario = v.id
ORDER BY hc.fecha_registro DESC;