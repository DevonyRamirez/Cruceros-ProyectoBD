-- 1. LUGAR_GEOGRAFICO (Países y Ciudades)
-- ============================================================
INSERT INTO lugar_geografico (id_lugar, nombre, tipo, nacionalidad, continente, id_padre_lugar) VALUES
(1, 'Estados Unidos', 'País', 'Estadounidense', 'América', NULL),
(2, 'Miami', 'Ciudad', NULL, NULL, 1),
(3, 'Fort Lauderdale', 'Ciudad', NULL, NULL, 1),
(4, 'Bahamas', 'País', 'Bahameña', 'América', NULL),
(5, 'Nassau', 'Ciudad', NULL, NULL, 4),
(6, 'Freeport', 'Ciudad', NULL, NULL, 4),
(7, 'Francia', 'País', 'Francesa', 'Europa', NULL),
(8, 'Paris', 'Ciudad', NULL, NULL, 7),
(9, 'Jamaica', 'País', 'Jamaicana', 'América', NULL),
(10, 'Montego Bay', 'Ciudad', NULL, NULL, 9);

-- 2. PUERTO
-- ============================================================
INSERT INTO puerto (id_puerto, nombre_puerto, fk_lugar_ciudad) VALUES
(1, 'Puerto de Miami', 2),
(2, 'Puerto Everglades', 3),
(3, 'Puerto de Nassau', 5),
(4, 'Puerto de Freeport', 6),
(5, 'Puerto de Cozumel', 8),
(6, 'Puerto de Montego Bay', 10),
(7, 'Puerto Internacional Miami', 2),
(8, 'Puerto Carnival', 3),
(9, 'Puerto Royal', 5),
(10, 'Puerto Caribeño', 8);

-- 3. CRUCERO (Cada crucero tiene puerto de salida y llegada - mismo puerto)
-- ============================================================
INSERT INTO crucero (id_crucero, nombre_crucero, duracion_dias_crucero, fk_crucero_puerto) VALUES
(1, 'Crucero por las Bahamas', 5, 1),
(2, 'Crucero por el Caribe Occidental', 7, 2),
(3, 'Crucero por el Caribe Oriental', 6, 1),
(4, 'Crucero México-Caribe', 8, 5),
(5, 'Crucero Islas del Caribe', 4, 3),
(6, 'Crucero Tropical', 5, 1),
(7, 'Crucero Aventura Caribeña', 7, 2),
(8, 'Crucero Explorador', 6, 5),
(9, 'Crucero Paraíso', 5, 3),
(10, 'Crucero Deluxe Caribe', 8, 1);


INSERT INTO parada_crucero (id_parada_crucero, pfk_puerto, pfk_crucero, orden_parada, total_horas_parada) VALUES
-- Crucero 1: Bahamas (5 días) - 3 paradas
(1, 3, 1, 1, 40),
(2, 4, 1, 2, 40),
(3, 3, 1, 3, 40),
-- Crucero 2: Caribe Occidental (7 días) - 4 paradas
(4, 5, 2, 1, 42),
(5, 6, 2, 2, 42),
(6, 3, 2, 3, 42),
(7, 5, 2, 4, 42),
-- Crucero 3: Caribe Oriental (6 días) - 3 paradas
(8, 3, 3, 1, 48),
(9, 6, 3, 2, 48),
(10, 3, 3, 3, 48);


INSERT INTO barco (id_barco, nombre_barco, capacidad_barco, tonelaje_barco, fecha_inaguracion, fk_lugar_barco, fk_crucero_barco) VALUES
(1, 'Imagination', 2500, 85000.50, TO_DATE('2015-03-15', 'YYYY-MM-DD'), 1, 1),
(2, 'Celebration', 2800, 92000.30, TO_DATE('2018-07-20', 'YYYY-MM-DD'), 1, 1),
(3, 'Inspiration', 3000, 105000.21, TO_DATE('2020-01-10', 'YYYY-MM-DD'), 1, 2),
(4, 'Elation', 2200, 78000.45, TO_DATE('2012-11-05', 'YYYY-MM-DD'), 1, 3),
(5, 'Fantasy', 2600, 88000.10, TO_DATE('2016-05-25', 'YYYY-MM-DD'), 1, 4),
(6, 'Paradise', 2900, 98000.30, TO_DATE('2019-09-12', 'YYYY-MM-DD'), 1, 5),
(7, 'Destiny', 3100, 110000.95, TO_DATE('2021-04-18', 'YYYY-MM-DD'), 1, 6),
(8, 'Odyssey', 4100, 120000.92, '2022-03-20',7, 2 ),
(9, 'Creation', 3000, 89500.30, '2023-05-30', 5, 3),
(10, 'Odisea', 1000, 67222.50, '2024-08-01',4,6);

INSERT INTO clase_tipo_camarote (id_clase, tipo_clase, precio_clase, capacidad_clase, cubierta_clase, ventana_clase) VALUES
(1, 'A', 500.00, 4, 'Lower', 'No'),
(2, 'B', 650.00, 4, 'Riviera', 'Si'),
(3, 'C', 400.00, 6, 'Riviera', 'Si');


INSERT INTO camarote (id_camarote, pfk_barco_camarote, fk_clase_camarote, descripcion) VALUES
-- Barco 1: Imagination
(1, 1, 1, 'Camarote interior económico, cerca de ascensores'),
(2, 1, 2, 'Camarote con vista al mar, cubierta Riviera'),
(3, 1, 3, 'Camarote familiar amplio, 6 personas'),
-- Barco 2: Celebration
(4, 2, 1, 'Camarote interior estándar'),
(5, 2, 2, 'Camarote con balcón pequeño'),
(6, 2, 3, 'Suite familiar con ventana panorámica'),
-- Barco 3: Inspiration
(7, 3, 1, 'Camarote interior básico'),
(8, 3, 2, 'Camarote con vista parcial al mar'),
(9, 3, 3, 'Camarote familiar 6 personas, cerca del comedor'),
(10, 3, 1, 'Camarote interior trasero');

INSERT INTO salidas_fecha (fecha_salida, pfk_barco_salida) VALUES
('2026-02-10', 1),
('2026-03-15', 3),
('2026-04-05', 1),
('2026-05-10', 2),
('2026-06-08', 2),
('2026-07-12', 1),
('2026-08-05', 3),
('2026-09-01', 1),
('2026-10-10', 2),
('2026-11-20', 3);

INSERT INTO reserva (numero_reserva, fecha_reserva, monto_total, fk_camarote_reserva, fk_camarote_barco_reserva, fk_salidas_reserva, fk_salida_barco) VALUES
(1, '2026-01-25', 2000.00, 1, 1, '2026-02-10', 1),
(2, '2026-02-01', 2600.00, 7, 3, '2026-03-15', 3),
(3, '2025-12-01', 2400.00, 2, 1, '2026-04-05', 1),
(4, '2025-11-01', 2000.00, 4, 2, '2026-05-10', 2),
(5, '2026-04-20', 2600.00, 5, 2, '2026-06-08', 2),
(6, '2026-06-01', 2400.00, 1, 1, '2026-07-12', 1),
(7, '2026-06-01', 2000.00, 8, 3, '2026-08-05', 3),
(8, '2026-07-01', 2600.00, 2, 1, '2026-09-01', 1),
(9, '2026-08-01', 2400.00, 4, 2, '2026-10-10', 2),
(10, '2026-05-01', 2000.00, 9, 3, '2026-11-20', 3);



INSERT INTO pasajero (n_registro_pasajero, documento_identidad, nombre_pasajero, apellido_pasajero, fecha_nacimiento, estado_civil, direccion, fk_lg_pasajero) VALUES
(1, '123456789', 'Juan', 'Pérez', TO_DATE('1985-03-15', 'YYYY-MM-DD'), 'Casado', 'Calle 123, Miami, FL', 2),
(2, '987654321', 'María', 'García', TO_DATE('1990-07-22', 'YYYY-MM-DD'), 'Soltera', 'Avenida 456, Miami, FL', 2),
(3, '456789123', 'Carlos', 'Rodríguez', TO_DATE('1978-11-10', 'YYYY-MM-DD'), 'Casado', 'Boulevard 789, Fort Lauderdale, FL', 3),
(4, '789123456', 'Ana', 'Martínez', TO_DATE('1995-01-05', 'YYYY-MM-DD'), 'Soltera', 'Calle Principal 101, Nassau', 5),
(5, '321654987', 'Luis', 'Fernández', TO_DATE('1982-09-18', 'YYYY-MM-DD'), 'Divorciado', 'Avenida del Mar 202, Cozumel', 8),
(6, '654987321', 'Sofía', 'López', TO_DATE('1988-05-30', 'YYYY-MM-DD'), 'Casada', 'Calle del Puerto 303, Montego Bay', 10),
(7, '147258369', 'Pedro', 'Sánchez', TO_DATE('1992-12-12', 'YYYY-MM-DD'), 'Soltero', 'Boulevard Central 404, Miami', 2),
(8, '369258147', 'Laura', 'Torres', TO_DATE('1980-04-25', 'YYYY-MM-DD'), 'Casada', 'Avenida Norte 505, Freeport', 6),
(9, '258369741', 'Diego', 'Ramírez', TO_DATE('1998-08-08', 'YYYY-MM-DD'), 'Soltero', 'Calle Sur 606, Cozumel', 8),
(10, '741852963', 'Carmen', 'Díaz', TO_DATE('1975-06-20', 'YYYY-MM-DD'), 'Viuda', 'Boulevard Este 707, Nassau', 5);

INSERT INTO det_pasajero (id_det_pasajero, pfk_reserva_det, pfk_pasajero) VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3),
(4, 4, 4),
(5, 5, 5),
(6, 6, 6),
(7, 7, 7),
(8, 8, 8),
(9, 9, 9),
(10, 10, 10);

INSERT INTO lg_pasajero (numero_pasaporte, pfk_pasajero, pfk_lugar_geografico) VALUES
(1001, 1, 1),
(1002, 2, 4),
(1003, 3, 1),
(1004, 4, 4),
(1005, 5, 7),
(1006, 6, 9),
(1007, 7, 1),
(1008, 8, 4),
(1009, 9, 7),
(1010, 10, 4);

COMMIT;