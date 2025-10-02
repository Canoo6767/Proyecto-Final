CREATE DATABASE citas_medicas; 
USE citas_medicas;

CREATE TABLE pacientes (
  id_paciente INT AUTO_INCREMENT PRIMARY KEY,								/* ID para identificar al paciente */
  nombre VARCHAR(100) NOT NULL,												/* Nombre del paciente */
  telefono VARCHAR(20),														/* Telefono del paciente */
  correo VARCHAR(100) UNIQUE												/* Correo electronico del paciente */
);

CREATE TABLE doctores (
  id_doctor INT AUTO_INCREMENT PRIMARY KEY,                  /* ID para identificar al doctor */
  nombre VARCHAR(100) NOT NULL,                              /* Nombre completo del doctor */
  especialidad VARCHAR(100) NOT NULL,                        /* Especialidad principal del doctor */
  segunda_especialidad VARCHAR(100) DEFAULT 'Sin Segunda Especialidad',  /* Segunda especialidad o texto por defecto */
  telefono VARCHAR(20),                                      /* Teléfono del doctor */
  correo VARCHAR(100) UNIQUE                                 /* Correo electrónico del doctor */
);

CREATE TABLE especialidades (
  id_especialidad INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL
);

CREATE TABLE citas (
  id_cita INT AUTO_INCREMENT PRIMARY KEY, 									/* ID para identificar la cita */
  fecha DATE NOT NULL,														/* Fecha en la que está registrada la cita */
  hora TIME NOT NULL,														/* Hora de la cita */
  estado ENUM('pendiente','confirmada','cancelada') DEFAULT 'pendiente',  	/* Estado de la cita */
  id_paciente INT NOT NULL,													/* ID del paciente */
  id_doctor INT NOT NULL,													/* ID del doctor */
  id_producto INT NULL,                                                     /* Producto asociado a la cita */
  costo DECIMAL(10,2) DEFAULT 0.00,                                         /* Costo de la cita */
  FOREIGN KEY (id_paciente) REFERENCES pacientes(id_paciente),
  FOREIGN KEY (id_doctor) REFERENCES doctores(id_doctor),
  FOREIGN KEY (id_producto) REFERENCES productos(id_producto)                /* Relación con productos */
);

CREATE TABLE productos (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,  /* ID del producto */
    nombre VARCHAR(100) NOT NULL,               /* Nombre del producto */
    descripcion VARCHAR(255),                   /* Descripción del producto */
    precio DECIMAL(10,2) NOT NULL               /* Costo del producto */
);


/* Datos de muestra de pacientes, doctores y citas */
INSERT INTO pacientes (nombre, telefono, correo) VALUES
('Ana García', '5512345678', 'ana.garcia@mail.com'),
('Carlos Pérez', '5523456789', 'carlos.perez@mail.com'),
('Lucía Hernández', '5534567890', 'lucia.hernandez@mail.com'),
('José Martínez', '5545678901', 'jose.martinez@mail.com'),
('María López', '5556789012', 'maria.lopez@mail.com'),
('Fernando Ramírez', '5567890123', 'fernando.ramirez@mail.com'),
('Gabriela Torres', '5578901234', 'gabriela.torres@mail.com'),
('Ricardo Morales', '5589012345', 'ricardo.morales@mail.com'),
('Sofía Castillo', '5590123456', 'sofia.castillo@mail.com'),
('Diego Hernández', '5601234567', 'diego.hernandez@mail.com'),
('Valeria Mendoza', '5612345678', 'valeria.mendoza@mail.com'),
('Andrés Paredes', '5623456789', 'andres.paredes@mail.com'),
('Camila Flores', '5634567890', 'camila.flores@mail.com'),
('Jorge Ramírez', '5645678901', 'jorge.ramirez@mail.com'),
('Daniela Ríos', '5656789012', 'daniela.rios@mail.com');

INSERT INTO doctores (nombre, especialidad, segunda_especialidad, telefono, correo) VALUES
('Dr. Luis Gómez', 'Cardiología', 'Medicina Interna', '5567890123', 'luis.gomez@mail.com'),
('Dra. Patricia Torres', 'Pediatría', 'Alergología', '5578901234', 'patricia.torres@mail.com'),
('Dr. Juan Rodríguez', 'Dermatología', 'Sin Segunda Especialidad', '5589012345', 'juan.rodriguez@mail.com'),
('Dra. Carmen Díaz', 'Ginecología', 'Endocrinología', '5590123456', 'carmen.diaz@mail.com'),
('Dr. Alberto Sánchez', 'Neurología', 'Psiquiatría', '5601234567', 'alberto.sanchez@mail.com');

INSERT INTO especialidades (nombre) VALUES
('Cardiología'),
('Pediatría'),
('Dermatología'),
('Ginecología'),
('Neurología'),
('Medicina General'),
('Oncología'),
('Endocrinología'),
('Oftalmología'),
('Ortopedia'),
('Medicina Interna'),
('Alergología'),
('Psiquiatría');

INSERT INTO citas (fecha, hora, estado, id_paciente, id_doctor, costo, id_producto) VALUES
('2025-09-04', '09:00:00', 'confirmada', 1, 1, 500.00, 1),   
('2025-09-04', '10:00:00', 'pendiente', 2, 2, 300.00, 4),     
('2025-09-04', '11:30:00', 'confirmada', 3, 3, 450.50, 5),    
('2025-10-20', '14:00:00', 'cancelada', 4, 4, 200.00, 4),     
('2025-10-21', '15:00:00', 'pendiente', 5, 5, 350.00, 3),     
('2025-09-06', '09:30:00', 'confirmada', 6, 1, 400.00, 2),    
('2025-09-07', '10:15:00', 'pendiente', 7, 2, 320.00, 6),     
('2025-09-08', '11:00:00', 'confirmada', 8, 3, 280.50, 8),    
('2025-09-09', '12:30:00', 'cancelada', 9, 4, 360.00, 9),     
('2025-09-10', '13:00:00', 'pendiente', 10, 5, 410.00, 10),   
('2025-09-11', '14:30:00', 'confirmada', 11, 1, 290.00, 1),   
('2025-09-12', '15:00:00', 'pendiente', 12, 2, 330.50, 2),    
('2025-09-13', '09:45:00', 'confirmada', 13, 3, 375.00, 5),   
('2025-09-14', '10:30:00', 'cancelada', 14, 4, 260.00, 3),    
('2025-09-15', '11:15:00', 'pendiente', 15, 5, 390.00, 6),    
('2025-01-10', '09:00:00', 'confirmada', 1, 1, 500.00, 1),    
('2025-02-15', '10:30:00', 'confirmada', 2, 2, 300.00, 2),    
('2025-03-05', '11:00:00', 'pendiente', 3, 3, 450.00, 5);     




INSERT INTO productos (nombre, descripcion, precio) VALUES
('Consulta General', 'Consulta médica básica de 30 minutos', 500.00),
('Consulta Especializada', 'Consulta con especialista de 45 minutos', 750.00),
('Examen de Laboratorio', 'Análisis de sangre y orina', 350.00),
('Vacuna', 'Vacuna contra influenza', 200.00),
('Radiografía', 'Estudio de rayos X', 450.00),
('Paquete Pediátrico', 'Incluye consulta y vacunas infantiles', 900.00),
('Paquete Cardiología', 'Consulta y electrocardiograma', 1200.00),
('Medicamento Analgésico', 'Caja de 20 tabletas', 150.00),
('Consulta Nutrición', 'Asesoría nutricional personalizada', 400.00),
('Chequeo Anual', 'Examen general completo', 1500.00);

-- ----------------------------------
-- Modificaciones de Proyecto Final 
-- ----------------------------------

-- ----------
-- Parte 1 
-- ----------
-- JOIN - Ver citas con nombre del paciente y doctor
SELECT c.id_cita, c.fecha, c.hora, c.estado,
       p.nombre AS paciente,
       d.nombre AS doctor,
       d.especialidad AS especialidad_principal,
       d.segunda_especialidad
FROM citas c
JOIN pacientes p ON c.id_paciente = p.id_paciente
JOIN doctores d ON c.id_doctor = d.id_doctor
ORDER BY c.fecha ASC, c.hora ASC;

-- UNION Listado de todos los nombres y correos de pacientes y doctores
SELECT nombre, correo, 'Paciente' AS tipo FROM pacientes
UNION
SELECT nombre, correo, 'Doctor' AS tipo FROM doctores
ORDER BY nombre ASC;

-- ORDER BY - Citas de mayor a menor fecha
SELECT id_cita, fecha, hora, estado FROM citas
ORDER BY fecha DESC, hora DESC;

-- GROUP BY -- Contar citas por doctor
SELECT d.nombre AS doctor, COUNT(c.id_cita) AS total_citas
FROM doctores d
LEFT JOIN citas c ON d.id_doctor = c.id_doctor
GROUP BY d.nombre
ORDER BY total_citas DESC;

-- Manejo de fechas - Citas en septiembre de 2025
SELECT * FROM citas
WHERE fecha BETWEEN '2025-09-01' AND '2025-09-30'
ORDER BY fecha ASC;

-- ----------
-- Parte 2
-- ----------
-- Procedimiento Almacenado para ver las ventas diarias de las citas

DELIMITER //

CREATE PROCEDURE reporte_ventas_diarias(IN fecha_consulta DATE)
BEGIN
    -- 1️ Mostrar detalle de todas las citas del dia con su costo
    SELECT c.id_cita,
           c.fecha,
           c.hora,
           c.estado,
           p.nombre AS paciente,
           d.nombre AS doctor,
           d.especialidad AS especialidad_principal,
           d.segunda_especialidad,
           c.costo
    FROM citas c
    JOIN pacientes p ON c.id_paciente = p.id_paciente
    JOIN doctores d ON c.id_doctor = d.id_doctor
    WHERE c.fecha = fecha_consulta
    ORDER BY c.hora ASC;

    -- 2️ Sumar los costos del dia para obtener el total de ventas
    SELECT SUM(costo) AS total_ventas
    FROM citas
    WHERE fecha = fecha_consulta;
END //
DELIMITER 

-- Con esto podras ver el total de las ventas del 2025-09-04
CALL reporte_ventas_diarias('2025-09-04');

-- Venta total de productos por fecha
SELECT 
    fecha,
    SUM(COALESCE(pr.precio, 0)) AS total_productos
FROM citas c
LEFT JOIN productos pr ON c.id_producto = pr.id_producto
WHERE fecha = '2025-09-06'  -- Aquí puedes cambiar la fecha
GROUP BY fecha;

-- ----------
-- Parte 3
-- ----------
-- Procedimiento almacenado para ver los clientes del primer trimestre
DELIMITER //

CREATE PROCEDURE reporte_clientes_vigentes_primer_trimestre()
BEGIN
    SELECT 
        p.id_paciente,
        p.nombre,
        p.telefono,
        p.correo,
        COUNT(c.id_cita) AS total_citas,
        SUM(COALESCE(pr.precio, 0)) AS total_gastado
    FROM pacientes p
    JOIN citas c ON p.id_paciente = c.id_paciente
    LEFT JOIN productos pr ON c.id_producto = pr.id_producto
    WHERE c.fecha BETWEEN '2025-01-01' AND '2025-03-31'
    GROUP BY p.id_paciente, p.nombre, p.telefono, p.correo
    ORDER BY p.nombre ASC;
END //

DELIMITER ;

-- Usando el call apareceran los clientes del primer trimestre
CALL reporte_clientes_vigentes_primer_trimestre();

-- ----------
-- Parte 4
-- ----------

DELIMITER //

CREATE PROCEDURE agregar_paciente(
    IN p_nombre VARCHAR(100),
    IN p_telefono VARCHAR(20),
    IN p_correo VARCHAR(100)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        -- Mensaje cuando hay error, por ejemplo restricción única
        SELECT CONCAT('Error: No se puede insertar el paciente. El correo "', p_correo, '" ya existe.') AS mensaje_error;
    END;

    -- Intento de inserción
    INSERT INTO pacientes(nombre, telefono, correo)
    VALUES (p_nombre, p_telefono, p_correo);
    
    -- Mensaje de éxito
    SELECT CONCAT('Paciente "', p_nombre, '" agregado correctamente.') AS mensaje_exito;

END //

DELIMITER ;

-- Ejemplo 1: correo nuevo
CALL agregar_paciente('Roberto Sánchez', '5560000023', 'robero.sanchez@mail.com');

-- Ejemplo 2: correo repetido 
CALL agregar_paciente('Juan López', '5570000000', 'ana.garcia@mail.com');

-- ----------
-- Parte 5
-- ----------

-- Evitar cita duplicada
DELIMITER //

CREATE TRIGGER evitar_cita_duplicada
BEFORE INSERT ON citas
FOR EACH ROW
BEGIN
    DECLARE existe INT;

    SELECT COUNT(*) INTO existe
    FROM citas
    WHERE fecha = NEW.fecha
      AND hora = NEW.hora
      AND id_paciente = NEW.id_paciente;

    IF existe > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Ya existe una cita para este paciente en esa fecha y hora.';
    END IF;
END;
//
DELIMITER ;

-- Probar que de error --
INSERT INTO citas (fecha, hora, estado, id_paciente, id_doctor, costo)
VALUES ('2025-10-02', '10:00:00', 'confirmada', 1, 3, 600);

-- ----------
-- Parte 6
-- ----------

-- Tabla de seguimiento
CREATE TABLE seguimiento_clientes (
    id_seguimiento INT AUTO_INCREMENT PRIMARY KEY,
    id_paciente INT,
    nombre_paciente VARCHAR(100),
    fecha_compra DATE,
    hora_compra TIME,
    medio VARCHAR(50)  -- 'en línea' o 'app móvil'
);

-- Trigger para registrar seguimiento
DELIMITER //

CREATE TRIGGER registrar_seguimiento_cliente
AFTER INSERT ON citas
FOR EACH ROW
BEGIN
    -- Simulación: si el producto es comprado por medios digitales (id_producto entre 1 y 5)
    IF NEW.id_producto IS NOT NULL AND NEW.id_producto <= 5 THEN
        INSERT INTO seguimiento_clientes(id_paciente, nombre_paciente, fecha_compra, hora_compra, medio)
        SELECT NEW.id_paciente, p.nombre, NEW.fecha, NEW.hora, 'en línea'
        FROM pacientes p
        WHERE p.id_paciente = NEW.id_paciente;
    END IF;
END;
//
DELIMITER ;

/* Registro de las tablas */
SELECT * FROM pacientes;
SELECT * FROM doctores;
SELECT * FROM productos;
SELECT * FROM citas;
SELECT * FROM seguimiento_clientes;

-- Procedimientos Realizados --

-- Ventas diarias --
CALL reporte_ventas_diarias('2025-09-01');

--  Clientes vigentes primer trimestre --
CALL reporte_clientes_vigentes_primer_trimestre();

-- Consultas utilizadas --

SELECT c.id_cita, c.fecha, c.hora, p.nombre AS paciente, d.nombre AS doctor
FROM citas c
JOIN pacientes p ON c.id_paciente = p.id_paciente
JOIN doctores d ON c.id_doctor = d.id_doctor;

SELECT * FROM citas WHERE MONTH(fecha) = 9;

SELECT id_doctor, COUNT(*) AS total_citas
FROM citas
GROUP BY id_doctor;
