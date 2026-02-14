DROP DATABASE IF EXISTS centro_ecuestre;
CREATE DATABASE centro_ecuestre
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_0900_ai_ci;

SHOW DATABASES LIKE 'centro_ecuestre';

USE centro_ecuestre;


CREATE TABLE roles (
  id_rol INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE empleados (
  id_empleado INT AUTO_INCREMENT PRIMARY KEY,
  id_rol INT NOT NULL,
  nombre VARCHAR(80) NOT NULL,
  apellido VARCHAR(80) NOT NULL,
  email VARCHAR(120) UNIQUE,
  activo TINYINT NOT NULL DEFAULT 1,
  fecha_alta DATE NOT NULL,
  CONSTRAINT fk_empleado_rol
    FOREIGN KEY (id_rol) REFERENCES roles(id_rol)
) ENGINE=InnoDB;

CREATE TABLE especialidades (
  id_especialidad INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(60) NOT NULL UNIQUE   -- Instructor, Veterinario, Herrador, etc.
) ENGINE=InnoDB;

CREATE TABLE empleados_especialidades (
  id_empleado INT NOT NULL,
  id_especialidad INT NOT NULL,
  PRIMARY KEY (id_empleado, id_especialidad),
  CONSTRAINT fk_ee_empleado FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado),
  CONSTRAINT fk_ee_especialidad FOREIGN KEY (id_especialidad) REFERENCES especialidades(id_especialidad)
) ENGINE=InnoDB;

CREATE TABLE alumnos (
  id_alumno INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(80) NOT NULL,
  apellido VARCHAR(80) NOT NULL,
  telefono VARCHAR(30),
  email VARCHAR(120) UNIQUE,
  fecha_alta DATE NOT NULL,
  activo TINYINT NOT NULL DEFAULT 1
) ENGINE=InnoDB;

CREATE TABLE alumnos_direcciones (
  id_direccion INT AUTO_INCREMENT PRIMARY KEY,
  id_alumno INT NOT NULL,
  etiqueta VARCHAR(50) NOT NULL,
  direccion VARCHAR(150) NOT NULL,
  ciudad VARCHAR(80) NOT NULL,
  provincia VARCHAR(80) NOT NULL,
  codigo_postal VARCHAR(15),
  es_principal TINYINT NOT NULL DEFAULT 0,
  CONSTRAINT fk_dir_alumno
    FOREIGN KEY (id_alumno) REFERENCES alumnos(id_alumno),
  INDEX idx_dir_alumno (id_alumno)
) ENGINE=InnoDB;

CREATE TABLE disciplinas (
  id_disciplina INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(60) NOT NULL UNIQUE   -- Salto, Adiestramiento, Equitación básica, etc.
) ENGINE=InnoDB;

CREATE TABLE niveles (
  id_nivel INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(40) NOT NULL UNIQUE   -- Inicial, Intermedio, Avanzado
) ENGINE=InnoDB;

CREATE TABLE caballos (
  id_caballo INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(80) NOT NULL,
  pelaje VARCHAR(40),
  fecha_nacimiento DATE NULL,
  activo TINYINT NOT NULL DEFAULT 1,
  observaciones VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE caballos_disciplina (
  id_caballo INT NOT NULL,
  id_disciplina INT NOT NULL,
  PRIMARY KEY (id_caballo, id_disciplina),
  CONSTRAINT fk_cd_caballo FOREIGN KEY (id_caballo) REFERENCES caballos(id_caballo),
  CONSTRAINT fk_cd_disciplina FOREIGN KEY (id_disciplina) REFERENCES disciplinas(id_disciplina)
) ENGINE=InnoDB;

CREATE TABLE pistas (
  id_pista INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(80) NOT NULL,
  tipo VARCHAR(40) NOT NULL,           -- indoor/outdoor, arena/pasto
  activa TINYINT NOT NULL DEFAULT 1
) ENGINE=InnoDB;

CREATE TABLE planes (
  id_plan INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(80) NOT NULL UNIQUE,  -- Mensual 4 clases, Mensual 8 clases, etc.
  clases_incluidas INT NOT NULL,
  precio DECIMAL(10,2) NOT NULL,
  vigencia_dias INT NOT NULL           -- ej 30
) ENGINE=InnoDB;

CREATE TABLE metodos_pago (
  id_metodo_pago INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(60) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE estados_reserva (
  id_estado INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(40) NOT NULL UNIQUE   -- CREADA, CONFIRMADA, ASISTIDA, CANCELADA
) ENGINE=InnoDB;

CREATE TABLE dim_fecha (
  id_fecha INT PRIMARY KEY,            -- YYYYMMDD
  fecha DATE NOT NULL UNIQUE,
  anio INT NOT NULL,
  mes INT NOT NULL,
  dia INT NOT NULL,
  nombre_mes VARCHAR(15) NOT NULL,
  trimestre INT NOT NULL,
  dia_semana INT NOT NULL,
  nombre_dia VARCHAR(15) NOT NULL
) ENGINE=InnoDB;


CREATE TABLE membresias (
  id_membresia INT AUTO_INCREMENT PRIMARY KEY,
  id_alumno INT NOT NULL,
  id_plan INT NOT NULL,
  fecha_inicio DATE NOT NULL,
  fecha_fin DATE NOT NULL,
  clases_disponibles INT NOT NULL,
  activo TINYINT NOT NULL DEFAULT 1,
  CONSTRAINT fk_memb_alumno FOREIGN KEY (id_alumno) REFERENCES alumnos(id_alumno),
  CONSTRAINT fk_memb_plan FOREIGN KEY (id_plan) REFERENCES planes(id_plan),
  INDEX idx_memb_alumno (id_alumno)
) ENGINE=InnoDB;


CREATE TABLE reservas (
  id_reserva INT AUTO_INCREMENT PRIMARY KEY,
  id_alumno INT NOT NULL,
  id_membresia INT NULL,               -- puede ser clase suelta (null)
  id_disciplina INT NOT NULL,
  id_nivel INT NOT NULL,
  id_pista INT NOT NULL,
  id_instructor INT NOT NULL,
  id_estado INT NOT NULL,
  fecha_hora_inicio DATETIME NOT NULL,
  duracion_min INT NOT NULL DEFAULT 60,
  observaciones VARCHAR(255),
  CONSTRAINT fk_res_alumno FOREIGN KEY (id_alumno) REFERENCES alumnos(id_alumno),
  CONSTRAINT fk_res_memb FOREIGN KEY (id_membresia) REFERENCES membresias(id_membresia),
  CONSTRAINT fk_res_disc FOREIGN KEY (id_disciplina) REFERENCES disciplinas(id_disciplina),
  CONSTRAINT fk_res_nivel FOREIGN KEY (id_nivel) REFERENCES niveles(id_nivel),
  CONSTRAINT fk_res_pista FOREIGN KEY (id_pista) REFERENCES pistas(id_pista),
  CONSTRAINT fk_res_inst FOREIGN KEY (id_instructor) REFERENCES empleados(id_empleado),
  CONSTRAINT fk_res_estado FOREIGN KEY (id_estado) REFERENCES estados_reserva(id_estado),
  INDEX idx_res_fecha (fecha_hora_inicio),
  INDEX idx_res_alumno (id_alumno)
) ENGINE=InnoDB;


CREATE TABLE reserva_caballos (
  id_reserva INT NOT NULL,
  id_caballo INT NOT NULL,
  PRIMARY KEY (id_reserva, id_caballo),
  CONSTRAINT fk_rc_reserva FOREIGN KEY (id_reserva) REFERENCES reservas(id_reserva) ON DELETE CASCADE,
  CONSTRAINT fk_rc_caballo FOREIGN KEY (id_caballo) REFERENCES caballos(id_caballo)
) ENGINE=InnoDB;


CREATE TABLE pagos (
  id_pago INT AUTO_INCREMENT PRIMARY KEY,
  id_alumno INT NOT NULL,
  id_membresia INT NULL,
  id_reserva INT NULL,
  id_metodo_pago INT NOT NULL,
  fecha_hora DATETIME NOT NULL,
  monto DECIMAL(12,2) NOT NULL,
  referencia VARCHAR(100),
  CONSTRAINT fk_pago_alumno FOREIGN KEY (id_alumno) REFERENCES alumnos(id_alumno),
  CONSTRAINT fk_pago_memb FOREIGN KEY (id_membresia) REFERENCES membresias(id_membresia),
  CONSTRAINT fk_pago_reserva FOREIGN KEY (id_reserva) REFERENCES reservas(id_reserva),
  CONSTRAINT fk_pago_metodo FOREIGN KEY (id_metodo_pago) REFERENCES metodos_pago(id_metodo_pago),
  INDEX idx_pago_fecha (fecha_hora),
  INDEX idx_pago_alumno (id_alumno)
) ENGINE=InnoDB;


CREATE TABLE auditoria_reserva_estado (
  id_auditoria INT AUTO_INCREMENT PRIMARY KEY,
  id_reserva INT NOT NULL,
  estado_anterior INT NOT NULL,
  estado_nuevo INT NOT NULL,
  fecha_hora DATETIME NOT NULL,
  comentario VARCHAR(150),
  CONSTRAINT fk_are_reserva FOREIGN KEY (id_reserva) REFERENCES reservas(id_reserva) ON DELETE CASCADE,
  CONSTRAINT fk_are_ant FOREIGN KEY (estado_anterior) REFERENCES estados_reserva(id_estado),
  CONSTRAINT fk_are_nuevo FOREIGN KEY (estado_nuevo) REFERENCES estados_reserva(id_estado),
  INDEX idx_are_reserva (id_reserva)
) ENGINE=InnoDB;


CREATE TABLE tipos_atencion (
  id_tipo_atencion INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(60) NOT NULL UNIQUE   
) ENGINE=InnoDB;

CREATE TABLE atenciones_caballos (
  id_atencion INT AUTO_INCREMENT PRIMARY KEY,
  id_caballo INT NOT NULL,
  id_tipo_atencion INT NOT NULL,
  id_profesional INT NOT NULL,        
  fecha_hora DATETIME NOT NULL,
  costo DECIMAL(12,2) NOT NULL DEFAULT 0,
  notas VARCHAR(255),
  CONSTRAINT fk_ac_caballo FOREIGN KEY (id_caballo) REFERENCES caballos(id_caballo),
  CONSTRAINT fk_ac_tipo FOREIGN KEY (id_tipo_atencion) REFERENCES tipos_atencion(id_tipo_atencion),
  CONSTRAINT fk_ac_prof FOREIGN KEY (id_profesional) REFERENCES empleados(id_empleado),
  INDEX idx_ac_caballo (id_caballo),
  INDEX idx_ac_fecha (fecha_hora)
) ENGINE=InnoDB;


CREATE TABLE fact_ingresos (
  id_fact INT AUTO_INCREMENT PRIMARY KEY,
  id_fecha INT NOT NULL,
  id_alumno INT NOT NULL,
  id_plan INT NULL,
  id_reserva INT NULL,
  monto DECIMAL(12,2) NOT NULL,
  tipo_ingreso VARCHAR(30) NOT NULL,   -- MEMBRESIA / CLASE_SUELTA
  CONSTRAINT fk_fi_fecha FOREIGN KEY (id_fecha) REFERENCES dim_fecha(id_fecha),
  CONSTRAINT fk_fi_alumno FOREIGN KEY (id_alumno) REFERENCES alumnos(id_alumno),
  CONSTRAINT fk_fi_plan FOREIGN KEY (id_plan) REFERENCES planes(id_plan),
  CONSTRAINT fk_fi_reserva FOREIGN KEY (id_reserva) REFERENCES reservas(id_reserva),
  INDEX idx_fi_fecha (id_fecha),
  INDEX idx_fi_alumno (id_alumno)
) ENGINE=InnoDB;


DELIMITER $$

-- Clases disponibles en una membresía
CREATE FUNCTION fn_clases_disponibles(p_membresia_id INT)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
  DECLARE v_disp INT;
  SELECT IFNULL(clases_disponibles,0) INTO v_disp
  FROM membresias
  WHERE id_membresia = p_membresia_id;

  RETURN v_disp;
END$$


CREATE FUNCTION fn_ingreso_total_alumno(p_alumno_id INT)
RETURNS DECIMAL(12,2)
DETERMINISTIC
READS SQL DATA
BEGIN
  DECLARE v_total DECIMAL(12,2);
  SELECT IFNULL(SUM(monto),0) INTO v_total
  FROM fact_ingresos
  WHERE id_alumno = p_alumno_id;

  RETURN v_total;
END$$

DELIMITER ;


DELIMITER $$


CREATE PROCEDURE sp_descontar_clase_membresia(IN p_reserva_id INT)
BEGIN
  DECLARE v_memb INT;

  SELECT id_membresia INTO v_memb
  FROM reservas
  WHERE id_reserva = p_reserva_id;

  IF v_memb IS NOT NULL THEN
    UPDATE membresias
    SET clases_disponibles = GREATEST(clases_disponibles - 1, 0)
    WHERE id_membresia = v_memb;
  END IF;
END$$


CREATE PROCEDURE sp_reporte_ingresos_rango(IN p_desde DATE, IN p_hasta DATE)
BEGIN
  SELECT
    df.fecha,
    COUNT(*) AS cantidad_movimientos,
    SUM(fi.monto) AS ingresos
  FROM fact_ingresos fi
  JOIN dim_fecha df ON df.id_fecha = fi.id_fecha
  WHERE df.fecha BETWEEN p_desde AND p_hasta
  GROUP BY df.fecha
  ORDER BY df.fecha;
END$$

DELIMITER ;



DELIMITER $$


CREATE TRIGGER trg_reserva_audita_estado
AFTER UPDATE ON reservas
FOR EACH ROW
BEGIN
  IF OLD.id_estado <> NEW.id_estado THEN
    INSERT INTO auditoria_reserva_estado (id_reserva, estado_anterior, estado_nuevo, fecha_hora, comentario)
    VALUES (NEW.id_reserva, OLD.id_estado, NEW.id_estado, NOW(), 'Cambio de estado');

    IF (SELECT nombre FROM estados_reserva WHERE id_estado = NEW.id_estado) = 'ASISTIDA' THEN
      CALL sp_descontar_clase_membresia(NEW.id_reserva);
    END IF;
  END IF;
END$$


CREATE TRIGGER trg_pago_a_fact_ingresos
AFTER INSERT ON pagos
FOR EACH ROW
BEGIN
  DECLARE v_plan INT;

  IF NEW.id_membresia IS NOT NULL THEN
    SELECT id_plan INTO v_plan
    FROM membresias
    WHERE id_membresia = NEW.id_membresia;

    INSERT INTO fact_ingresos (id_fecha, id_alumno, id_plan, id_reserva, monto, tipo_ingreso)
    VALUES (
      CAST(DATE_FORMAT(NEW.fecha_hora,'%Y%m%d') AS UNSIGNED),
      NEW.id_alumno,
      v_plan,
      NEW.id_reserva,
      NEW.monto,
      'MEMBRESIA'
    );
  ELSE
    INSERT INTO fact_ingresos (id_fecha, id_alumno, id_plan, id_reserva, monto, tipo_ingreso)
    VALUES (
      CAST(DATE_FORMAT(NEW.fecha_hora,'%Y%m%d') AS UNSIGNED),
      NEW.id_alumno,
      NULL,
      NEW.id_reserva,
      NEW.monto,
      'CLASE_SUELTA'
    );
  END IF;
END$$

DELIMITER ;


CREATE VIEW vw_reservas_detalle AS
SELECT
  r.id_reserva,
  r.fecha_hora_inicio,
  r.duracion_min,
  CONCAT(a.nombre,' ',a.apellido) AS alumno,
  d.nombre AS disciplina,
  n.nombre AS nivel,
  p.nombre AS pista,
  CONCAT(e.nombre,' ',e.apellido) AS instructor,
  er.nombre AS estado,
  r.id_membresia
FROM reservas r
JOIN alumnos a ON a.id_alumno = r.id_alumno
JOIN disciplinas d ON d.id_disciplina = r.id_disciplina
JOIN niveles n ON n.id_nivel = r.id_nivel
JOIN pistas p ON p.id_pista = r.id_pista
JOIN empleados e ON e.id_empleado = r.id_instructor
JOIN estados_reserva er ON er.id_estado = r.id_estado;


CREATE VIEW vw_caballos_por_disciplina AS
SELECT
  di.nombre AS disciplina,
  c.id_caballo,
  c.nombre AS caballo,
  c.pelaje,
  c.activo
FROM caballos c
JOIN caballos_disciplina cd ON cd.id_caballo = c.id_caballo
JOIN disciplinas di ON di.id_disciplina = cd.id_disciplina
ORDER BY disciplina, caballo;


CREATE VIEW vw_membresias_activas AS
SELECT
  m.id_membresia,
  CONCAT(a.nombre,' ',a.apellido) AS alumno,
  pl.nombre AS plan,
  m.fecha_inicio,
  m.fecha_fin,
  m.clases_disponibles,
  m.activo
FROM membresias m
JOIN alumnos a ON a.id_alumno = m.id_alumno
JOIN planes pl ON pl.id_plan = m.id_plan
WHERE m.activo = 1 AND m.fecha_fin >= CURDATE();


CREATE VIEW vw_ingresos_diarios AS
SELECT
  df.fecha,
  SUM(fi.monto) AS ingresos,
  COUNT(*) AS movimientos
FROM fact_ingresos fi
JOIN dim_fecha df ON df.id_fecha = fi.id_fecha
GROUP BY df.fecha
ORDER BY df.fecha;


CREATE VIEW vw_top_alumnos AS
SELECT
  fi.id_alumno,
  CONCAT(a.nombre,' ',a.apellido) AS alumno,
  SUM(fi.monto) AS total_pagado
FROM fact_ingresos fi
JOIN alumnos a ON a.id_alumno = fi.id_alumno
GROUP BY fi.id_alumno, alumno
ORDER BY total_pagado DESC;
