SELECT DATABASE();
USE centro_ecuestre;
SELECT DATABASE();


INSERT INTO roles(nombre) VALUES ('Admin'),('Instructor'),('Administracion'),('Profesional');


INSERT INTO empleados(id_rol,nombre,apellido,email,fecha_alta) VALUES
(1,'Agustina','Oliva','agus@demo.com','2025-01-10'),
(2,'Lucia','Gomez','lg@demo.com','2025-02-01'),
(2,'Martin','Diaz','md@demo.com','2025-02-10'),
(4,'Nicolas','Herrera','nh@demo.com','2025-03-01');

INSERT INTO especialidades(nombre) VALUES ('Instructor'),('Veterinario'),('Herrador');

INSERT INTO empleados_especialidades(id_empleado,id_especialidad) VALUES
(2,1),(3,1),(4,3); 


INSERT INTO alumnos(nombre,apellido,telefono,email,fecha_alta) VALUES
('Ana','Lopez','3511111111','ana@demo.com','2025-05-01'),
('Juan','Sosa','3512222222','juan@demo.com','2025-05-10'),
('Mica','Ramos','3513333333','mica@demo.com','2025-05-20');

INSERT INTO alumnos_direcciones(id_alumno,etiqueta,direccion,ciudad,provincia,codigo_postal,es_principal) VALUES
(1,'Casa','Calle 1 100','Córdoba','Córdoba','5000',1),
(2,'Trabajo','Calle 2 200','Córdoba','Córdoba','5000',1),
(3,'Casa','Calle 3 300','Córdoba','Córdoba','5000',1);


INSERT INTO disciplinas(nombre) VALUES ('Equitación básica'),('Salto'),('Adiestramiento');
INSERT INTO niveles(nombre) VALUES ('Inicial'),('Intermedio'),('Avanzado');

INSERT INTO caballos(nombre,pelaje,fecha_nacimiento,observaciones) VALUES
('Tornado','Zaino','2014-09-10','Manso, ideal escuela'),
('Luna','Tordillo','2016-03-22','Buen salto'),
('Fuego','Alazán','2012-07-15','Avanzados');

INSERT INTO caballos_disciplina(id_caballo,id_disciplina) VALUES
(1,1),(1,3),
(2,1),(2,2),
(3,2),(3,3);

INSERT INTO pistas(nombre,tipo) VALUES ('Pista Principal','Outdoor - Arena'),('Picadero','Indoor - Arena');

INSERT INTO planes(nombre,clases_incluidas,precio,vigencia_dias) VALUES
('Mensual 4 clases',4,30000.00,30),
('Mensual 8 clases',8,52000.00,30),
('Clase suelta',1,9000.00,7);

INSERT INTO metodos_pago(nombre) VALUES ('Efectivo'),('Transferencia'),('Tarjeta');

INSERT INTO estados_reserva(nombre) VALUES ('CREADA'),('CONFIRMADA'),('ASISTIDA'),('CANCELADA');

INSERT INTO tipos_atencion(nombre) VALUES ('Herrado'),('Veterinaria');


INSERT INTO dim_fecha(id_fecha,fecha,anio,mes,dia,nombre_mes,trimestre,dia_semana,nombre_dia) VALUES
(20260210,'2026-02-10',2026,2,10,'Febrero',1,2,'Martes'),
(20260211,'2026-02-11',2026,2,11,'Febrero',1,3,'Miércoles'),
(20260212,'2026-02-12',2026,2,12,'Febrero',1,4,'Jueves'),
(20260213,'2026-02-13',2026,2,13,'Febrero',1,5,'Viernes'),
(20260214,'2026-02-14',2026,2,14,'Febrero',1,6,'Sábado');


INSERT INTO membresias(id_alumno,id_plan,fecha_inicio,fecha_fin,clases_disponibles,activo) VALUES
(1,1,'2026-02-10','2026-03-11',4,1),
(2,2,'2026-02-10','2026-03-11',8,1);


INSERT INTO pagos(id_alumno,id_membresia,id_reserva,id_metodo_pago,fecha_hora,monto,referencia) VALUES
(1,1,NULL,2,'2026-02-10 09:00:00',30000.00,'TRX-1001'),
(2,2,NULL,1,'2026-02-10 09:05:00',52000.00,'EFEC-1002');


INSERT INTO reservas(id_alumno,id_membresia,id_disciplina,id_nivel,id_pista,id_instructor,id_estado,fecha_hora_inicio,duracion_min,observaciones) VALUES
(1,1,1,1,1,2,1,'2026-02-14 10:00:00',60,'Clase escuela'),
(2,2,2,2,1,3,1,'2026-02-14 11:00:00',60,'Trabajo de salto'),
(3,NULL,1,1,2,2,1,'2026-02-13 18:00:00',60,'Clase suelta');


INSERT INTO reserva_caballos(id_reserva,id_caballo) VALUES
(1,1),
(2,2),
(3,1);


INSERT INTO pagos(id_alumno,id_membresia,id_reserva,id_metodo_pago,fecha_hora,monto,referencia) VALUES
(3,NULL,3,2,'2026-02-13 17:50:00',9000.00,'TRX-2001');


UPDATE reservas SET id_estado = (SELECT id_estado FROM estados_reserva WHERE nombre='CONFIRMADA')
WHERE id_reserva IN (1,2,3);

UPDATE reservas SET id_estado = (SELECT id_estado FROM estados_reserva WHERE nombre='ASISTIDA')
WHERE id_reserva IN (1,2,3);


INSERT INTO atenciones_caballos(id_caballo,id_tipo_atencion,id_profesional,fecha_hora,costo,notas) VALUES
(1,1,4,'2026-02-12 08:30:00',12000.00,'Herrado completo'),
(2,1,4,'2026-02-12 09:30:00',12000.00,'Herrado completo');


SELECT * FROM vw_reservas_detalle;
SELECT * FROM vw_membresias_activas;
SELECT * FROM vw_ingresos_diarios;
SELECT * FROM vw_top_alumnos;
CALL sp_reporte_ingresos_rango('2026-02-10','2026-02-14');


