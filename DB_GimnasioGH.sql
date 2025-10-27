CREATE DATABASE DB_GimnasioGH;
USE DB_GimnasioGH;

CREATE TABLE CFG_usuarios (						 							-- Cuentas de usuario
    id BIGINT AUTO_INCREMENT,       										-- ID de la tabla, tipo numérico
    usuario VARCHAR(25) NOT NULL,                							-- Nombre de usuario, tipo texto con máximo 25 caracteres
    password VARCHAR(100) NOT NULL,              							-- Contraseña encriptada, tipo texto con máximo 100 caracteres
    fecha_creacion DATE NOT NULL,                 							-- Fecha de ingreso en formato dd/mm/yyyy
    PRIMARY KEY (id)                             							-- Definimos 'id' como la clave primaria
);

CREATE TABLE AMB_auditoria (												-- Registra la actividad de los usuarios
    id BIGINT AUTO_INCREMENT,												-- ID único para la acción del usuario
    usuario_id BIGINT,														-- Referencia al ID de usuario de la tabla CFG_usuarios
    tipo_accion VARCHAR(30) NOT NULL,										-- texto corto que refleja el tipo de acción realizada
    descripcion_accion TEXT,												-- texto mas largo opcional con una descripción mas detallada de la acción
    fechahora_accion DATETIME NOT NULL,										-- Fecha y hora completas (YYYY-MM-DD HH:MM:SS) de la accion
    PRIMARY KEY (id),														-- Clave primaria
    FOREIGN KEY (usuario_id) REFERENCES CFG_usuarios(id)					-- Relación con la tabla AMB_personas
);

CREATE TABLE CFG_roles (													-- Roles que se pueden asociar a una cuenta de usuario
    id BIGINT AUTO_INCREMENT,												-- ID de la tabla, tipo numérico
    nombre VARCHAR(25) NOT NULL,											-- Nombre del rol, tipo texto con máximo 25 caracteres
    descripcion TEXT NOT NULL,												-- Descripción del rol, tipo TEXT para un texto largo
    PRIMARY KEY (id)														-- Definimos 'id' como la clave primaria
);

CREATE TABLE CFG_relacion_usuario_rol (										-- Relación entre usuario y rol
	id BIGINT AUTO_INCREMENT,												-- ID de la tabla, tipo numérico
	usuario_id BIGINT NOT NULL,												-- ID del usuario como clave foránea
    rol_id BIGINT NOT NULL,                    								-- Referencia al ID del rol de la tabla CFG_Roles
    fecha_asignacion DATE NOT NULL,	                 						-- Fecha en que se ha asignado un rol a un usuario
    PRIMARY KEY (id),														-- Definimos 'id' como la clave primaria
    FOREIGN KEY (usuario_id) REFERENCES CFG_usuarios(id),					-- Relación con la tabla CFG_usuarios
    FOREIGN KEY (rol_id) REFERENCES CFG_roles(id)        					-- Relación con la tabla CFG_Roles
);

CREATE TABLE AMB_personas (													-- Una persona física, que puede tener o no usuario
    id BIGINT AUTO_INCREMENT,         										-- ID de la tabla, tipo numérico
    usuario_id BIGINT,                										-- Referencia al ID de usuario de la tabla CFG_usuarios
    dni BIGINT NOT NULL,                     								-- Documento de identidad, tipo numérico
    nombre_completo VARCHAR(100) NOT NULL,									-- Nombre completo de la persona física
    fecha_nacimiento DATE NOT NULL,											-- Fecha de nacimiento de la persona
    sexo_asignado_nacimiento VARCHAR(50) NOT NULL,							-- Genero asignado al nacimiento, puede diferir del género
    PRIMARY KEY (id),														-- Definimos 'id' como la clave primaria
	FOREIGN KEY (usuario_id) REFERENCES CFG_usuarios(id)					-- Relación con la tabla CFG_usuarios
);
    
CREATE TABLE AMB_datos_personales (											-- Datos personales que se pueden asociar a una cuenta de usuario
    id BIGINT AUTO_INCREMENT,         										-- ID de la tabla, tipo numérico
    id_persona BIGINT NOT NULL,												-- Referencia al ID de persona de la tabla AMB_personas
    tipo_dato VARCHAR(50) NOT NULL,                							-- Tipo de dato, como "e-mail contacto", "edad", etc.
    dato_string VARCHAR(255),                      							-- Campo para almacenar datos tipo string (e-mail, nombre, etc.)
    dato_numerico DOUBLE,                          							-- Campo para almacenar datos tipo numérico (edad, etc.)
    dato_fecha DATE,														-- Campo para almacenar datos tipo fecha (fecha ingreso, etc.)
	formato_string VARCHAR(100),                   							-- Formato del campo string (por ejemplo: "____-______", "___-___", o cualquier otro formato propio)
    formato_numerico VARCHAR(50),                  							-- Formato del campo numérico (por ejemplo: "currency", o cualquier otro formato propio)
    formato_fecha VARCHAR(10),												-- Formato del campo fecha (por ejemplo: "DD/MM/YYYY", o cualquier otro formato propio)
    observacion VARCHAR(255),												-- Una observacion que explique un poco la naturaleza del dato
    PRIMARY KEY (id),                              							-- Definimos 'id' como la clave primaria
    FOREIGN KEY (id_persona) REFERENCES AMB_personas(id)  					-- Relación con la tabla AMB_personas
);

CREATE TABLE AMB_salas (													-- Salas que existen en la actualidad ("Sala de Musculación" o "Sala de Clases y Eventos"), junto con su nombre, descipción y cupo máximo
    id BIGINT AUTO_INCREMENT, 												-- Identificador único para cada sala
    nombre_sala VARCHAR(50),												-- Nombre completo de la sala
    descripcion VARCHAR(255),               								-- Descripción de la sala
    cupo_maximo INT NOT NULL,                								-- Cupo máximo de personas en la sala
    direccion VARCHAR(150),													-- Ubicación Física de la sala
    PRIMARY KEY (id)														-- Definimos 'id' como la clave primaria
);

CREATE TABLE AMB_calendario_cuartodehora (									-- Todos los cuarcos de hora (15) minutos posibles que el gimnasio podría estar abierto
    id BIGINT AUTO_INCREMENT,         										-- ID único para cada registro
    fecha_hora DATETIME NOT NULL,                  							-- Fecha y hora completas (YYYY-MM-DD HH:MM:SS)
    valor_alquiler_unidad DOUBLE NOT NULL,									-- Valor de 15 minutos de alquiler de una sala de clases o eventos
    PRIMARY KEY (id)                               							-- Definimos 'id' como la clave primaria
);

CREATE TABLE AMB_calendario_mensual (										-- Todos los meses posibles sobre los cuales se puede realizar una acción
    id BIGINT AUTO_INCREMENT,           									-- Identificador único para cada mes
    mes DATE NOT NULL,                       								-- Mes (Enero, Febrero, etc.)
    anual INT NOT NULL,                            							-- Año del mes (2023, 2024, etc.)
    dias_mes INT NOT NULL,                  	 							-- Cantidad de días que tiene el mes
	fecha_vencimiento DATE NOT NULL,             							-- Fecha límite de pago para este mes
    valor_1xsemana DOUBLE NOT NULL,											-- Valor en pesos de ir una vez a una salsa de musculación
    valor_2xsemana DOUBLE NOT NULL,											-- Valor en pesos de ir dos veces a una salsa de musculación
    valor_3xsemana DOUBLE NOT NULL,											-- Valor en pesos de ir tres veces a una salsa de musculación
	PRIMARY KEY (id)														-- Definimos 'id' como la clave primaria
);

CREATE TABLE AMB_relacion_calendario_salas (    							-- Sirve para asociar un minuto calendario posible con una sala, para poder establecer si en ese momento esta funcionando o no
    id BIGINT AUTO_INCREMENT,  												-- Identificador único para cada entrada
    sala_id BIGINT NOT NULL, 												-- id de la sala, conexión con la tabla AMB_salas
	cuartohora_id BIGINT NOT NULL,         									-- Referencia a la tabla AMB_calendario_cuartodehora
    funcionando BOOLEAN NOT NULL,       									-- Indica si la sala está en funcionamiento en ese horario
    encargado_id BIGINT,													-- Asocia a un usuario con el rol de "encargado" al turno. 										-- Valor en pesos de ir tres vezces a una salsa de musculación
    PRIMARY KEY (id),                              							-- Definimos 'id' como la clave primaria
	FOREIGN KEY (encargado_id) 
    REFERENCES CFG_relacion_usuario_rol(id),  								-- Clave foránea a la tabla CFG_relacion_usuario_rol
    FOREIGN KEY (cuartohora_id) 
    REFERENCES AMB_calendario_cuartodehora(id), 							-- Clave foránea a la tabla AMB_calendario_cuartodehora
	FOREIGN KEY (sala_id) REFERENCES AMB_salas(id)  						-- Clave foránea a la tabla AMB_salas
);

CREATE TABLE AMB_uso_salon (												-- Se asocia un usuario, a un cuerto de hora en que 
																			-- la sala está disponible
    id BIGINT AUTO_INCREMENT,												-- ID único para cada alquiler
    cuartohora_disponible BIGINT NOT NULL,									-- Referencia a la tabla AMB_calendario_cuartodehora
    cliente_o_profesor_id BIGINT NOT NULL,									-- Referencia al ID de usuario de la tabla CFG_usuarios
	tipo_uso ENUM('alquiler','uso_directo')
    NOT NULL DEFAULT 'uso_directo',											-- nos deja saber el tipo de uso que se le da al salon.
    PRIMARY KEY (id),														-- Clave primaria
    FOREIGN KEY (cliente_o_profesor_id) 
    REFERENCES CFG_relacion_usuario_rol(id), 								-- Relación con la tabla CFG_relacion_usuario_rol
    FOREIGN KEY (cuartohora_disponible)  
    REFERENCES AMB_relacion_calendario_salas(id)							-- Relación con la tabla AMB_relacion_calendario_salas
);

CREATE TABLE AMB_pagos (							-- Asocia o bien una cuota mensual o un cuarto de hora de alquiler a un pago
	id BIGINT AUTO_INCREMENT,						-- ID único para del pago
    fecha_pago DATE NOT NULL,						-- Fecha en la que se realiza el pago
	total DOUBLE NOT NULL,							-- total de conceptos a pagar (pueden ser 1 o varias cuotas mensuales y/o alquiler del salon)											
	otros_valores DOUBLE NOT NULL,					-- Otros conceptos a pagar no concebidos todavía pero que son necesarios distinguir
    PRIMARY KEY (id)								-- Clave primaria
);

CREATE TABLE AMB_pagos_detalle (					-- Asocia un pago compuesto por lo que pueden ser muchas formas de pago por un monto parcial
	id BIGINT AUTO_INCREMENT,						-- ID único para este medio de pago
	pago_id BIGINT NOT NULL,						-- El id del pago al que asociamos este medio de pago
	subtotal DOUBLE NOT NULL,						-- Subtotal que pagaremos con este medio de pago
	recargo DOUBLE NOT NULL,						-- Recargo en caso que el medio de pago lo genere
	forma_pago VARCHAR(50) NOT NULL,				-- Descripción de la forma de pago "Tarjeta Crédito", "Efectivo", etc.
	FOREIGN KEY (pago_id) REFERENCES AMB_pagos(id),	-- Relación con la tabla AMB_pagos
	PRIMARY KEY (id)								-- Clave primaria
);

CREATE TABLE AMB_cuotas_mensuales (															-- Las cuotas mensuales asocian un id de mes, a un usuario (que es el que puede o no pagar)
    id BIGINT AUTO_INCREMENT,            													-- ID único para cada cuota
    cliente_id BIGINT NOT NULL,																-- Referencia al ID de cliente de la tabla CFG_relacion_usuario_rol
    calendario_mensual_id BIGINT NOT NULL,               									-- Referencia a la tabla AMB_calendario_mensual
    tipo_de_uso VARCHAR(50),
    cuota_a_pagar DOUBLE NOT NULL,															-- monto dependiendo del tipo uso
    fecha_vencimiento DATETIME NOT NULL,													-- Fecha de vencimiento de la cuota
    pago_id BIGINT,																			-- En caso de pagarse, estaran asociados a un id de pago
    PRIMARY KEY (id),																		-- Clave primaria
    FOREIGN KEY (calendario_mensual_id) REFERENCES AMB_calendario_mensual(id),				-- Relación con la tabla AMB_calendario_mensual
	FOREIGN KEY (cliente_id) REFERENCES CFG_relacion_usuario_rol(id),						-- Relación con la tabla CFG_relacion_usuario_rol, con todos las personas con estado 'cliente'
    FOREIGN KEY (pago_id) REFERENCES AMB_pagos(id)											-- Relación con la tabla CFG_relacion_usuario_rol, con todos las personas con estado 'cliente'
);

CREATE TABLE AMB_ordenes_alquiler (															-- Los alquileres de salon asocian un id de mes, usuario (con el rol profesor), y un Pago en particular
    id BIGINT AUTO_INCREMENT,            													-- ID único para cada cuota
    profesor_id BIGINT NOT NULL,															-- Referencia al ID de cliente de la tabla CFG_usuarios
	cuartohora_disponible_id BIGINT NOT NULL,         										-- Referencia a la tabla AMB_calendario_cuartodehora
    valor_unidad_a_pagar DOUBLE NOT NULL,													-- Monto o valor original de la orden de alquiler
	pago_id BIGINT,																			-- Referencia a la tabla AMB_pagos
    PRIMARY KEY (id),																		-- Clave primaria
	FOREIGN KEY (cuartohora_disponible_id)  REFERENCES AMB_relacion_calendario_salas(id),	-- Relación con la tabla AMB_relacion_calendario_salas
    FOREIGN KEY (pago_id) REFERENCES AMB_pagos(id),											-- Relación con la tabla AMB_pagos
    FOREIGN KEY (profesor_id) REFERENCES CFG_relacion_usuario_rol(id) 						-- Relación con la tabla CFG_relacion_usuario_rol
);

CREATE TABLE AMB_comprobanes_fiscales (										-- Almacena los comprobantes generados y sus datos.
    id BIGINT AUTO_INCREMENT,												-- ID único para cada comprobante
    numero_factura BIGINT NOT NULL,											-- Número de Factura con la nomeclatura de AFIP
    tipo_factura VARCHAR(2) NOT NULL,										-- Factura A (FA), FACTURA B (FB), FACTURA C(FC), NOTA DE CREDITO A(CA), etc.
    cliente_profesor_id BIGINT NOT NULL,									-- Referencia al ID de usuario de la AMB_personas
	pago_id BIGINT NOT NULL,												-- Referencia al id de Pago de la tabla AMB_pagos_detalle
    PRIMARY KEY (id),														-- Clave primaria
    FOREIGN KEY (pago_id) REFERENCES AMB_pagos_detalle(id),					-- Relación con la tabla AMB_pagos_detalle
    FOREIGN KEY (cliente_profesor_id) REFERENCES AMB_personas(id)			-- Relación con la tabla AMB_personas
);

CREATE TABLE AMB_comunicaciones (											-- Almacena las comunicaciones generadas y sus datos.
    id BIGINT AUTO_INCREMENT,												-- ID único para cada comunicación
    numero_comunicacion BIGINT NOT NULL,									-- Número o referencia externa
    persona_id BIGINT, 														-- Referencia al ID de usuario de la tabla AMB_personas
    fecha_publicacion DATETIME NOT NULL,									-- Fecha y hora completas (YYYY-MM-DD HH:MM:SS) en la que se va a publicar la comunicación
    contenido TEXT NOT NULL,												-- Contenido amplio del mensaje
    PRIMARY KEY (id),														-- Clave primaria
    FOREIGN KEY (persona_id) REFERENCES AMB_personas(id)					-- Relación con la tabla AMB_personas
);

INSERT INTO CFG_usuarios 
(usuario, password, fecha_creacion) VALUES
('LGarcia', 'pass1234', '2023-01-15'),
('CFernandez', 'pass1234', '2022-12-10'),
('MRamirez', 'pass1234', '2024-04-05'),
('JLopez', 'pass1234', '2023-09-22'),
('DAguilar', 'pass1234', '2024-01-01'),
('SPerez', 'pass1234', '2023-03-30'),
('AVega', 'pass1234', '2023-06-19'),
('BTorres', 'pass1234', '2022-11-12'),
('RCastro', 'pass1234', '2023-07-08'),
('HMendez', 'pass1234', '2023-02-14'),
('ESilva', 'pass1234', '2023-10-03'),
('JGomez', 'pass1234', '2022-09-25'),
('YParedes', 'pass1234', '2024-03-17'),
('IMolina', 'pass1234', '2023-05-11'),
('FQuintero', 'pass1234', '2022-10-20'),
('ALuna', 'pass1234', '2023-08-29'),
('NRojas', 'pass1234', '2024-05-02'),
('VOcampo', 'pass1234', '2023-12-06'),
('EPalacios', 'pass1234', '2023-04-18'),
('TCortez', 'pass1234', '2022-08-09'),
('UMartinez', 'pass1234', '2023-11-15'),
('GCabrera', 'pass1234', '2023-06-02'),
('KNavarro', 'pass1234', '2022-07-13'),
('WSalas', 'pass1234', '2023-01-23'),
('ZMorales', 'pass1234', '2024-02-28');

INSERT INTO CFG_roles (nombre, descripcion) VALUES
-- ROL 1: ADMINISTRADOR
('Administrador', 'Organiza la infraestructura y empleados, controla pagos de clientes y profesores, emite comprobantes y comunicaciones, y turnos de uso de instalaciones.'),
-- ROL 2: ENCARGADO
('Encargado', 'Controla el acceso y asistencia en la Sala de Musculación, mantiene el orden y limpieza, supervisa turnos y el estado de instalaciones.'),
-- ROL 3: PROFESOR TERCERIZADO
('Profesor Tercerizado', 'Persona externa que alquila el Salón de Clases y Eventos para dictar clases. Es responsable del mantenimiento y limpieza posterior.'),
-- ROL 4: CLIENTE
('Cliente', 'Persona que utiliza los servicios del gimnasio. Puede asistir a turnos o clases/eventos, paga cuotas o a profesores.');

-- 1 Administrador
INSERT INTO CFG_relacion_usuario_rol (usuario_id, rol_id, fecha_asignacion) VALUES (1, 1, '2025-05-17');

-- 2 Encargados
INSERT INTO CFG_relacion_usuario_rol (usuario_id, rol_id, fecha_asignacion) VALUES (2, 2, '2025-05-17'), (3, 2, '2025-05-17');

-- 4 Profesores
INSERT INTO CFG_relacion_usuario_rol (usuario_id, rol_id, fecha_asignacion) VALUES 
(4, 3, '2025-05-17'),
(5, 3, '2025-05-17'),
(6, 3, '2025-05-17'),
(7, 3, '2025-05-17');

-- 18 Clientes (del 8 al 25)
INSERT INTO CFG_relacion_usuario_rol (usuario_id, rol_id, fecha_asignacion) VALUES
(8, 4, '2025-05-17'),
(9, 4, '2025-05-17'),
(10, 4, '2025-05-17'),
(11, 4, '2025-05-17'),
(12, 4, '2025-05-17'),
(13, 4, '2025-05-17'),
(14, 4, '2025-05-17'),
(15, 4, '2025-05-17'),
(16, 4, '2025-05-17'),
(17, 4, '2025-05-17'),
(18, 4, '2025-05-17'),
(19, 4, '2025-05-17'),
(20, 4, '2025-05-17'),
(21, 4, '2025-05-17'),
(22, 4, '2025-05-17'),
(23, 4, '2025-05-17'),
(24, 4, '2025-05-17'),
(25, 4, '2025-05-17');

INSERT INTO AMB_personas (usuario_id, dni, nombre_completo, fecha_nacimiento, sexo_asignado_nacimiento) VALUES
(1, 27123456, 'Laura Garcia', '1990-05-12', 'F'),
(2, 30111222, 'Carlos Fernandez', '1985-08-23', 'M'),
(3, 30987654, 'Mariana Ramirez', '1992-03-17', 'F'),
(4, 32222333, 'Jorge Lopez', '1988-10-01', 'M'),
(5, 33111222, 'Diego Aguilar', '1991-12-05', 'M'),
(6, 28888888, 'Sofia Perez', '1993-07-09', 'F'),
(7, 29876543, 'Ariel Vega', '1987-11-19', 'M'),
(8, 27881234, 'Bruno Torres', '1994-04-30', 'M'),
(9, 30245678, 'Rocío Castro', '1990-06-11', 'F'),
(10, 31119876, 'Hernán Mendez', '1986-09-02', 'M'),
(11, 28765432, 'Elena Silva', '1992-01-20', 'F'),
(12, 30991222, 'Julian Gomez', '1995-05-15', 'M'),
(13, 32567890, 'Yesica Paredes', '1991-03-28', 'F'),
(14, 30123456, 'Ignacio Molina', '1989-07-13', 'M'),
(15, 31678901, 'Florencia Quintero', '1990-02-06', 'F'),
(16, 29456789, 'Alan Luna', '1988-12-21', 'M'),
(17, 32222311, 'Nicolas Rojas', '1994-09-14', 'M'),
(18, 28901123, 'Valentina Ocampo', '1993-08-08', 'F'),
(19, 31234567, 'Esteban Palacios', '1987-11-30', 'M'),
(20, 27778999, 'Tamara Cortez', '1995-01-25', 'F'),
(21, 28882233, 'Ulises Martinez', '1990-10-19', 'M'),
(22, 29993344, 'Gabriela Cabrera', '1992-06-03', 'F'),
(23, 31110001, 'Karina Navarro', '1991-04-16', 'F'),
(24, 30199887, 'Walter Salas', '1986-07-27', 'M'),
(25, 33001122, 'Zoilo Morales', '2010-02-12', 'M');

INSERT INTO AMB_personas ( dni, nombre_completo, fecha_nacimiento, sexo_asignado_nacimiento) VALUES
(33001122, 'Alejandro Morales', '1983-02-12', 'M'),
(33001122, 'María Morales', '1985-02-12', 'F');

-- insertamos los emails de las personas
INSERT INTO AMB_datos_personales (id_persona, tipo_dato, dato_string, observacion) VALUES
(1, 'email', 'laura.garcia@example.com', 'correo electrónico'), -- Laura Garcia
(2, 'email', 'carlos.fernandez@example.com', 'correo electrónico'), -- Carlos Fernandez
(3, 'email', 'mariana.ramirez@example.com', 'correo electrónico'), -- Mariana Ramirez
(4, 'email', 'jorge.lopez@example.com', 'correo electrónico'), -- Jorge Lopez
(5, 'email', 'diego.aguilar@example.com', 'correo electrónico'), -- Diego Aguilar
(6, 'email', 'sofia.perez@example.com', 'correo electrónico'), -- Sofia Perez
(7, 'email', 'ariel.vega@example.com', 'correo electrónico'), -- Ariel Vega
(8, 'email', 'bruno.torres@example.com', 'correo electrónico'), -- Bruno Torres
(9, 'email', 'rocio.castro@example.com', 'correo electrónico'), -- Rocío Castro
(10, 'email', 'hernan.mendez@example.com', 'correo electrónico'), -- Hernán Mendez
(11, 'email', 'elena.silva@example.com', 'correo electrónico'), -- Elena Silva
(12, 'email', 'julian.gomez@example.com', 'correo electrónico'), -- Julian Gomez
(13, 'email', 'yesica.paredes@example.com', 'correo electrónico'), -- Yesica Paredes
(14, 'email', 'ignacio.molina@example.com', 'correo electrónico'), -- Ignacio Molina
(15, 'email', 'flor.quintero@example.com', 'correo electrónico'), -- Florencia Quintero
(16, 'email', 'alan.luna@example.com', 'correo electrónico'), -- Alan Luna
(17, 'email', 'nicolas.rojas@example.com', 'correo electrónico'), -- Nicolas Rojas
(18, 'email', 'valentina.ocampo@example.com', 'correo electrónico'), -- Valentina Ocampo
(19, 'email', 'esteban.palacios@example.com', 'correo electrónico'), -- Esteban Palacios
(20, 'email', 'tamara.cortez@example.com', 'correo electrónico'), -- Tamara Cortez
(21, 'email', 'ulises.martinez@example.com', 'correo electrónico'), -- Ulises Martinez
(22, 'email', 'gabriela.cabrera@example.com', 'correo electrónico'), -- Gabriela Cabrera
(23, 'email', 'karina.navarro@example.com', 'correo electrónico'), -- Karina Navarro
(24, 'email', 'walter.salas@example.com', 'correo electrónico'), -- Walter Salas
(25, 'email', 'zoilo.morales@example.com', 'correo electrónico'); -- Zoilo Morales

-- insertamos los teléfonos de las personas
INSERT INTO AMB_datos_personales (id_persona, tipo_dato, dato_string, observacion) VALUES
(1, 'telefono', '+54 11 4567-8901', 'celular personal'), -- Laura Garcia
(2, 'telefono', '+54 11 2345-6789', 'celular personal'), -- Carlos Fernandez
(3, 'telefono', '+54 11 3456-7890', 'celular personal'), -- Mariana Ramirez
(3, 'telefono', '+54 9 11 9999-8888', 'celular marido'), -- 2do teléfono Mariana Ramirez
(4, 'telefono', '+54 11 9876-5432', 'celular personal'), -- Jorge Lopez
(5, 'telefono', '+54 11 4321-6789', 'celular personal'), -- Diego Aguilar
(6, 'telefono', '+54 11 6789-0123', 'celular personal'), -- Sofia Perez
(6, 'telefono', '+54 9 11 2222-3333', 'celular alternativo'), -- 2do teléfono Sofia Perez
(7, 'telefono', '+54 11 1234-5678', 'celular personal'), -- Ariel Vega
(8, 'telefono', '+54 11 8765-4321', 'celular personal'), -- Bruno Torres
(9, 'telefono', '+54 11 5678-9012', 'celular personal'), -- Rocío Castro
(10, 'telefono', '+54 11 7890-1234', 'celular personal'), -- Hernán Mendez
(11, 'telefono', '+54 11 4567-1234', 'celular personal'), -- Elena Silva
(12, 'telefono', '+54 11 2345-9876', 'celular personal'), -- Julian Gomez
(13, 'telefono', '+54 11 6543-2109', 'celular personal'), -- Yesica Paredes
(14, 'telefono', '+54 11 3210-5432', 'celular personal'), -- Ignacio Molina
(15, 'telefono', '+54 11 7654-3210', 'celular personal'), -- Florencia Quintero
(15, 'telefono', '+54 9 11 4444-5555', 'celular laboral'), -- 2do teléfono Florencia Quintero
(16, 'telefono', '+54 11 8901-2345', 'celular personal'), -- Alan Luna
(17, 'telefono', '+54 11 4321-0987', 'celular personal'), -- Nicolas Rojas
(18, 'telefono', '+54 11 5432-1098', 'celular personal'), -- Valentina Ocampo
(19, 'telefono', '+54 11 6789-3456', 'celular personal'), -- Esteban Palacios
(20, 'telefono', '+54 11 2109-8765', 'celular personal'), -- Tamara Cortez
(21, 'telefono', '+54 11 1357-2468', 'celular personal'), -- Ulises Martinez
(22, 'telefono', '+54 11 2468-1357', 'celular personal'), -- Gabriela Cabrera
(23, 'telefono', '+54 11 3698-7412', 'celular personal'), -- Karina Navarro
(24, 'telefono', '+54 11 7894-5621', 'celular personal'), -- Walter Salas
(24, 'telefono', '+54 11 7894-5621', 'celular laboral'), -- 2do teléfono Walter Salas
(25, 'telefono', '+54 11 8520-9631', 'celular personal'), -- Zoilo Morales
(25, 'telefono', '+54 11 8520-9111', 'celular padre'), -- Celular del padre de Zoilo
(25, 'telefono', '+54 11 8520-6831', 'celular madre'); -- Celular de la madre de Zoilo


-- insertamos los domicilios de las personas
INSERT INTO AMB_datos_personales (id_persona, tipo_dato, dato_string, observacion) VALUES
(1, 'domicilio', 'Calle Falsa 123, CABA', 'Domicilio Particular'), -- Laura Garcia
(2, 'domicilio', 'Av. Siempre Viva 742, Rosario', 'Domicilio Particular'), -- Carlos Fernandez
(3, 'domicilio', 'Belgrano 456, Córdoba', 'Domicilio Particular'), -- Mariana Ramirez
(4, 'domicilio', 'San Martín 789, Mendoza', 'Domicilio Particular'), -- Jorge Lopez
(5, 'domicilio', 'Mitre 321, La Plata', 'Domicilio Particular'), -- Diego Aguilar
(6, 'domicilio', 'Alsina 654, Mar del Plata', 'Domicilio Particular'), -- Sofia Perez
(7, 'domicilio', 'Rivadavia 987, Salta', 'Domicilio Particular'), -- Ariel Vega
(8, 'domicilio', 'Urquiza 159, Tucumán', 'Domicilio Particular'), -- Bruno Torres
(9, 'domicilio', 'Laprida 753, Santa Fé', 'Domicilio Particular'), -- Rocío Castro
(10, 'domicilio', 'Lavalle 456, San Juan', 'Domicilio Particular'), -- Hernán Mendez
(11, 'domicilio', 'Independencia 1023, Neuquén', 'Domicilio Particular'), -- Elena Silva
(12, 'domicilio', 'Italia 369, Resistencia', 'Domicilio Particular'), -- Julian Gomez
(13, 'domicilio', 'España 852, Posadas', 'Domicilio Particular'), -- Yesica Paredes
(14, 'domicilio', 'Brasil 951, Bariloche', 'Domicilio Particular'), -- Ignacio Molina
(15, 'domicilio', 'Francia 753, Ushuaia', 'Domicilio Particular'), -- Florencia Quintero
(16, 'domicilio', 'Juan B. Justo 2020, Bahía Blanca', 'Domicilio Particular'), -- Alan Luna
(17, 'domicilio', 'Perón 998, Paraná', 'Domicilio Particular'), -- Nicolas Rojas
(18, 'domicilio', 'Maipú 1122, Río Gallegos', 'Domicilio Particular'), -- Valentina Ocampo
(19, 'domicilio', 'Castelli 455, Catamarca', 'Domicilio Particular'), -- Esteban Palacios
(20, 'domicilio', 'Sarmiento 303, San Luis', 'Domicilio Particular'), -- Tamara Cortez
(21, 'domicilio', 'Obligado 812, Formosa', 'Domicilio Particular'), -- Ulises Martinez
(22, 'domicilio', 'Dorrego 1440, Santiago del Estero', 'Domicilio Particular'), -- Gabriela Cabrera
(23, 'domicilio', 'Chacabuco 360, Corrientes', 'Domicilio Particular'), -- Karina Navarro
(24, 'domicilio', 'Moreno 1850, San Rafael', 'Domicilio Particular'), -- Walter Salas
(25, 'domicilio', 'Francia 1888, Comodoro Rivadavia', 'Domicilio Particular'); -- Zoilo Morales

-- insertamos las salas existentes
INSERT INTO AMB_salas (nombre_sala, descripcion, cupo_maximo, direccion) VALUES
('Sala Musculación 1', 'Sala equipada con máquinas de musculación y pesas libres.', 25, 'Armada Argentina N°10 - Rio Mayo'),
('Sala Clases y Eventos 1', 'Sala multiuso para clases grupales, talleres y eventos.', 40, 'Armada Argentina N°10 - Rio Mayo');

-- Cubrimos 1 solo día, solo para pruebas
INSERT INTO AMB_calendario_cuartodehora (fecha_hora, valor_alquiler_unidad) VALUES
('2025-08-01 00:00:00', 4000), ('2025-08-01 00:15:00', 4000), ('2025-08-01 00:30:00', 4000), ('2025-08-01 00:45:00', 4000), 
('2025-08-01 01:00:00', 4000), ('2025-08-01 01:15:00', 4000), ('2025-08-01 01:30:00', 4000), ('2025-08-01 01:45:00', 4000), 
('2025-08-01 02:00:00', 4000), ('2025-08-01 02:15:00', 4000), ('2025-08-01 02:30:00', 4000), ('2025-08-01 02:45:00', 4000),
('2025-08-01 03:00:00', 4000), ('2025-08-01 03:15:00', 4000), ('2025-08-01 03:30:00', 4000), ('2025-08-01 03:45:00', 4000),
('2025-08-01 04:00:00', 4000), ('2025-08-01 04:15:00', 4000), ('2025-08-01 04:30:00', 4000), ('2025-08-01 04:45:00', 4000),
('2025-08-01 05:00:00', 4000), ('2025-08-01 05:15:00', 4000), ('2025-08-01 05:30:00', 4000), ('2025-08-01 05:45:00', 4000),
('2025-08-01 06:00:00', 4000), ('2025-08-01 06:15:00', 4000), ('2025-08-01 06:30:00', 4000), ('2025-08-01 06:45:00', 4000),
('2025-08-01 07:00:00', 4000), ('2025-08-01 07:15:00', 4000), ('2025-08-01 07:30:00', 4000), ('2025-08-01 07:45:00', 4000),
('2025-08-01 08:00:00', 4000), ('2025-08-01 08:15:00', 4000), ('2025-08-01 08:30:00', 4000), ('2025-08-01 08:45:00', 4000),
('2025-08-01 09:00:00', 4000), ('2025-08-01 09:15:00', 4000), ('2025-08-01 09:30:00', 4000), ('2025-08-01 09:45:00', 4000),
('2025-08-01 10:00:00', 4000), ('2025-08-01 10:15:00', 4000), ('2025-08-01 10:30:00', 4000), ('2025-08-01 10:45:00', 4000),
('2025-08-01 11:00:00', 4000), ('2025-08-01 11:15:00', 4000), ('2025-08-01 11:30:00', 4000), ('2025-08-01 11:45:00', 4000),
('2025-08-01 12:00:00', 4000), ('2025-08-01 12:15:00', 4000), ('2025-08-01 12:30:00', 4000), ('2025-08-01 12:45:00', 4000),
('2025-08-01 13:00:00', 4000), ('2025-08-01 13:15:00', 4000), ('2025-08-01 13:30:00', 4000), ('2025-08-01 13:45:00', 4000),
('2025-08-01 14:00:00', 4000), ('2025-08-01 14:15:00', 4000), ('2025-08-01 14:30:00', 4000), ('2025-08-01 14:45:00', 4000),
('2025-08-01 15:00:00', 4000), ('2025-08-01 15:15:00', 4000), ('2025-08-01 15:30:00', 4000), ('2025-08-01 15:45:00', 4000),
('2025-08-01 16:00:00', 4000), ('2025-08-01 16:15:00', 4000), ('2025-08-01 16:30:00', 4000), ('2025-08-01 16:45:00', 4000),
('2025-08-01 17:00:00', 4000), ('2025-08-01 17:15:00', 4000), ('2025-08-01 17:30:00', 4000), ('2025-08-01 17:45:00', 4000),
('2025-08-01 18:00:00', 4000), ('2025-08-01 18:15:00', 4000), ('2025-08-01 18:30:00', 4000), ('2025-08-01 18:45:00', 4000),
('2025-08-01 19:00:00', 4000), ('2025-08-01 19:15:00', 4000), ('2025-08-01 19:30:00', 4000), ('2025-08-01 19:45:00', 4000),
('2025-08-01 20:00:00', 4000), ('2025-08-01 20:15:00', 4000), ('2025-08-01 20:30:00', 4000), ('2025-08-01 20:45:00', 4000),
('2025-08-01 21:00:00', 4000), ('2025-08-01 21:15:00', 4000), ('2025-08-01 21:30:00', 4000), ('2025-08-01 21:45:00', 4000),
('2025-08-01 22:00:00', 4000), ('2025-08-01 22:15:00', 4000), ('2025-08-01 22:30:00', 4000), ('2025-08-01 22:45:00', 4000),
('2025-08-01 23:00:00', 4000), ('2025-08-01 23:15:00', 4000), ('2025-08-01 23:30:00', 4000), ('2025-08-01 23:45:00', 4000);

-- Cubrimos solo 2 años de meses, para realizar pruebas
INSERT INTO AMB_calendario_mensual 
(mes, anual, dias_mes, fecha_vencimiento, valor_1xsemana, valor_2xsemana, valor_3xsemana) VALUES
('2025-01-01', 2025, 31, '2025-02-10', 14000, 20000, 24000),
('2025-02-01', 2025, 28, '2025-03-10', 14000, 20000, 24000),
('2025-03-01', 2025, 31, '2025-04-10', 14000, 20000, 24000),
('2025-04-01', 2025, 30, '2025-05-10', 14000, 20000, 24000),
('2025-05-01', 2025, 31, '2025-06-10', 14000, 20000, 24000),
('2025-06-01', 2025, 30, '2025-07-10', 14000, 20000, 24000),
('2025-07-01', 2025, 31, '2025-08-10', 14000, 20000, 24000),
('2025-08-01', 2025, 31, '2025-09-10', 14000, 20000, 24000),
('2025-09-01', 2025, 30, '2025-10-10', 14000, 20000, 24000),
('2025-10-01', 2025, 31, '2025-11-10', 14000, 20000, 24000),
('2025-11-01', 2025, 30, '2025-12-10', 14000, 20000, 24000),
('2025-12-01', 2025, 31, '2026-01-10', 14000, 20000, 24000),
('2026-01-01', 2026, 31, '2026-02-10', 14000, 20000, 24000),
('2026-02-01', 2026, 28, '2026-03-10', 14000, 20000, 24000),
('2026-03-01', 2026, 31, '2026-04-10', 14000, 20000, 24000),
('2026-04-01', 2026, 30, '2026-05-10', 14000, 20000, 24000),
('2026-05-01', 2026, 31, '2026-06-10', 14000, 20000, 24000),
('2026-06-01', 2026, 30, '2026-07-10', 14000, 20000, 24000),
('2026-07-01', 2026, 31, '2026-08-10', 14000, 20000, 24000),
('2026-08-01', 2026, 31, '2026-09-10', 14000, 20000, 24000),
('2026-09-01', 2026, 30, '2026-10-10', 14000, 20000, 24000),
('2026-10-01', 2026, 31, '2026-11-10', 14000, 20000, 24000),
('2026-11-01', 2026, 30, '2026-12-10', 14000, 20000, 24000),
('2026-12-01', 2026, 31, '2027-01-10', 14000, 20000, 24000);

INSERT INTO AMB_relacion_calendario_salas (sala_id, cuartohora_id, funcionando) VALUES
-- Antes de las 09:00 y -- Después de las 21:45 estado FALSO(CERRADO/NO DISPONIBLE)
-- Sala 1 (Sala de Musculación)
(1, 1, FALSE), (1, 2, FALSE), (1, 3, FALSE), (1, 4, FALSE),
(1, 5, FALSE), (1, 6, FALSE), (1, 7, FALSE), (1, 8, FALSE),
(1, 9, FALSE), (1, 10, FALSE), (1, 11, FALSE), (1, 12, FALSE),
(1, 13, FALSE), (1, 14, FALSE), (1, 15, FALSE), (1, 16, FALSE),
(1, 17, FALSE), (1, 18, FALSE), (1, 19, FALSE), (1, 20, FALSE),
(1, 21, FALSE), (1, 22, FALSE), (1, 23, FALSE), (1, 24, FALSE),
(1, 25, FALSE), (1, 26, FALSE), (1, 27, FALSE), (1, 28, FALSE),
(1, 29, FALSE), (1, 30, FALSE), (1, 31, FALSE), (1, 32, FALSE),
(1, 33, FALSE), (1, 34, FALSE), (1, 35, FALSE), (1, 36, FALSE),
(1, 89, FALSE), (1, 90, FALSE), (1, 91, FALSE), (1, 92, FALSE),
(1, 93, FALSE), (1, 94, FALSE), (1, 95, FALSE), (1, 96, FALSE),
-- Sala 2 (Sala de Clases y Eventos)
(2, 1, FALSE), (2, 2, FALSE), (2, 3, FALSE), (2, 4, FALSE),
(2, 5, FALSE), (2, 6, FALSE), (2, 7, FALSE), (2, 8, FALSE),
(2, 9, FALSE), (2, 10, FALSE), (2, 11, FALSE), (2, 12, FALSE),
(2, 13, FALSE), (2, 14, FALSE), (2, 15, FALSE), (2, 16, FALSE),
(2, 17, FALSE), (2, 18, FALSE), (2, 19, FALSE), (2, 20, FALSE),
(2, 21, FALSE), (2, 22, FALSE), (2, 23, FALSE), (2, 24, FALSE),
(2, 25, FALSE), (2, 26, FALSE), (2, 27, FALSE), (2, 28, FALSE),
(2, 29, FALSE), (2, 30, FALSE), (2, 31, FALSE), (2, 32, FALSE),
(2, 33, FALSE), (2, 34, FALSE), (2, 35, FALSE), (2, 36, FALSE),
(2, 89, FALSE), (2, 90, FALSE), (2, 91, FALSE), (2, 92, FALSE);

INSERT INTO AMB_relacion_calendario_salas (sala_id, cuartohora_id, funcionando, encargado_id) VALUES
-- Después de las 09:00 y antes de las 21:45 estado TRUE(ABIERTO/DISPONIBLE)
-- Sala 1
(1, 37, TRUE, 2), (1, 38, TRUE, 2), (1, 39, TRUE, 2), (1, 40, TRUE, 2),
(1, 41, TRUE, 2), (1, 42, TRUE, 2), (1, 43, TRUE, 2), (1, 44, TRUE, 2),
(1, 45, TRUE, 2), (1, 46, TRUE, 2), (1, 47, TRUE, 2), (1, 48, TRUE, 2),
(1, 49, TRUE, 2), (1, 50, TRUE, 2), (1, 51, TRUE, 2), (1, 52, TRUE, 2),
(1, 53, TRUE, 2), (1, 54, TRUE, 2), (1, 55, TRUE, 2), (1, 56, TRUE, 2),
(1, 57, TRUE, 2), (1, 58, TRUE, 2), (1, 59, TRUE, 2), (1, 60, TRUE, 2),
(1, 61, TRUE, 2), (1, 62, TRUE, 2), (1, 63, TRUE, 3), (1, 64, TRUE, 3),
(1, 65, TRUE, 3), (1, 66, TRUE, 3), (1, 67, TRUE, 3), (1, 68, TRUE, 3),
(1, 69, TRUE, 3), (1, 70, TRUE, 3), (1, 71, TRUE, 3), (1, 72, TRUE, 3),
(1, 73, TRUE, 3), (1, 74, TRUE, 3), (1, 75, TRUE, 3), (1, 76, TRUE, 3),
(1, 77, TRUE, 3), (1, 78, TRUE, 3), (1, 79, TRUE, 3), (1, 80, TRUE, 3),
(1, 81, TRUE, 3), (1, 82, TRUE, 3), (1, 83, TRUE, 3), (1, 84, TRUE, 3),
(1, 85, TRUE, 3), (1, 86, TRUE, 3), (1, 87, TRUE, 3), (1, 88, TRUE, 3),
-- Sala 2
(2, 37, TRUE, 2), (2, 38, TRUE, 2), (2, 39, TRUE, 2), (2, 40, TRUE, 2),
(2, 41, TRUE, 2), (2, 42, TRUE, 2), (2, 43, TRUE, 2), (2, 44, TRUE, 2),
(2, 45, TRUE, 2), (2, 46, TRUE, 2), (2, 47, TRUE, 2), (2, 48, TRUE, 2),
(2, 49, TRUE, 2), (2, 50, TRUE, 2), (2, 51, TRUE, 2), (2, 52, TRUE, 2),
(2, 53, TRUE, 2), (2, 54, TRUE, 2), (2, 55, TRUE, 2), (2, 56, TRUE, 2),
(2, 57, TRUE, 2), (2, 58, TRUE, 2), (2, 59, TRUE, 2), (2, 60, TRUE, 2),
(2, 61, TRUE, 2), (2, 62, TRUE, 2), (2, 63, TRUE, 3), (2, 64, TRUE, 3),
(2, 65, TRUE, 3), (2, 66, TRUE, 3), (2, 67, TRUE, 3), (2, 68, TRUE, 3),
(2, 69, TRUE, 3), (2, 70, TRUE, 3), (2, 71, TRUE, 3), (2, 72, TRUE, 3),
(2, 73, TRUE, 3), (2, 74, TRUE, 3), (2, 75, TRUE, 3), (2, 76, TRUE, 3),
(2, 77, TRUE, 3), (2, 78, TRUE, 3), (2, 79, TRUE, 3), (2, 80, TRUE, 3),
(2, 81, TRUE, 3), (2, 82, TRUE, 3), (2, 83, TRUE, 3), (2, 84, TRUE, 3),
(2, 85, TRUE, 3), (2, 86, TRUE, 3), (2, 87, TRUE, 3), (2, 88, TRUE, 3);

-- Cliente 1 usa el salón de musculación de 09:00 a 10:30 (6 intervalos de 15 minutos)
INSERT INTO AMB_uso_salon (cuartohora_disponible, cliente_o_profesor_id, tipo_uso) VALUES
(1, 8, 'uso_directo'),
(2, 8, 'uso_directo'),
(3, 8, 'uso_directo'),
(4, 8, 'uso_directo'),
(5, 8, 'uso_directo'),
(6, 8, 'uso_directo');
-- Cliente 2 usa el salón de musculación de 17:15 a 19:30 (9 intervalos de 15 minutos)
INSERT INTO AMB_uso_salon (cuartohora_disponible, cliente_o_profesor_id, tipo_uso) VALUES
(36, 12, 'uso_directo'),
(37, 12, 'uso_directo'),
(38, 12, 'uso_directo'),
(39, 12, 'uso_directo'),
(40, 12, 'uso_directo'),
(41, 12, 'uso_directo'),
(42, 12, 'uso_directo'),
(43, 12, 'uso_directo'),
(44, 12, 'uso_directo');

-- Profesor alquila el salón de clases/eventos de 18:00 a 19:00 (4 intervalos)
INSERT INTO AMB_uso_salon (cuartohora_disponible, cliente_o_profesor_id, tipo_uso) VALUES
(79, 4, 'alquiler'),
(80, 4, 'alquiler'),
(81, 4, 'alquiler'),
(82, 4, 'alquiler');

INSERT INTO AMB_pagos (id, fecha_pago, total, otros_valores) VALUES
(1, '2026-07-15', 28000, 0),
(2, '2025-04-19', 20500, 500),
(3, '2025-04-15', 14000, 0);

INSERT INTO AMB_pagos_detalle (id, pago_id, subtotal, recargo, forma_pago) VALUES
(1, 1, 21000, 0.0, 'Efectivo'),
(2, 1, 7000.0, 200.21, 'Tarjeta de Crédito'),
(3, 2, 20500.00, 441.61, 'Tarjeta de Crédito'),
(4, 3, 5039.75, 0.00, 'Efectivo'),
(5, 3, 8960.25, 192.25, 'Tarjeta de Débito');

INSERT INTO AMB_cuotas_mensuales (id, cliente_id, calendario_mensual_id, tipo_de_uso, cuota_a_pagar, 
fecha_vencimiento, pago_id) VALUES
(1, 8, 1, '1xsemana', 14000, '2024-01-10', NULL), -- Cliente 1, mes enero 2025, pagado
(2, 9, 1, '2xsemana', 20000, '2024-02-10', 2), -- Cliente 2, mes enero 2025, pagado parcialmente
(3, 4, 1,'3xsemana', 24000, '2024-03-10', 1); -- Cliente 3, mes enero 2025, aún no pagó

INSERT INTO AMB_ordenes_alquiler (id, profesor_id, 
cuartohora_disponible_id, valor_unidad_a_pagar, pago_id) VALUES
(1, 4, 16, 7000, 1),  -- Profesor 2 alquiló y pagó
(2, 4, 17, 7000, 1),  -- Profesor 2 alquiló y pagó
(3, 4, 18, 7000, 1),  -- Profesor 2 alquiló y pagó
(4, 4, 19, 7000, 1);  -- Profesor 2 alquiló y pagó

INSERT INTO AMB_comprobanes_fiscales (id, numero_factura, tipo_factura, cliente_profesor_id, pago_id) VALUES
(1, 000001, 'FC', 1, 1),
(2, 000002, 'FC', 4, 2);

INSERT INTO AMB_comunicaciones (id, numero_comunicacion, persona_id, fecha_publicacion, contenido) VALUES
(1, 250001, 1, '2025-05-17 09:00:00', 'Su cuota del mes de enero ha sido acreditada.'),
(2, 250002, 2, '2025-05-18 10:30:00', 'Tiene una deuda parcial correspondiente al mes de abril.'),
(3, 250003, 3, '2025-05-18 12:00:00', 'Recuerde abonar su cuota mensual antes del vencimiento.');

INSERT INTO AMB_auditoria (usuario_id, tipo_accion, descripcion_accion, fechahora_accion) VALUES
(1, 'Alta de usuario', 'Se dio de alta el usuario LGarcia', '2023-01-15 00:00:00'),
(2, 'Alta de usuario', 'Se dio de alta el usuario CFernandez', '2022-12-10 00:00:00'),
(3, 'Alta de usuario', 'Se dio de alta el usuario MRamirez', '2024-04-05 00:00:00'),
(4, 'Alta de usuario', 'Se dio de alta el usuario JLopez', '2023-09-22 00:00:00'),
(5, 'Alta de usuario', 'Se dio de alta el usuario DAguilar', '2024-01-01 00:00:00'),
(6, 'Alta de usuario', 'Se dio de alta el usuario SPerez', '2023-03-30 00:00:00'),
(7, 'Alta de usuario', 'Se dio de alta el usuario AVega', '2023-06-19 00:00:00'),
(8, 'Alta de usuario', 'Se dio de alta el usuario BTorres', '2022-11-12 00:00:00'),
(9, 'Alta de usuario', 'Se dio de alta el usuario RCastro', '2023-07-08 00:00:00'),
(10, 'Alta de usuario', 'Se dio de alta el usuario HMendez', '2023-02-14 00:00:00'),
(11, 'Alta de usuario', 'Se dio de alta el usuario ESilva', '2023-10-03 00:00:00'),
(12, 'Alta de usuario', 'Se dio de alta el usuario JGomez', '2022-09-25 00:00:00'),
(13, 'Alta de usuario', 'Se dio de alta el usuario YParedes', '2024-03-17 00:00:00'),
(14, 'Alta de usuario', 'Se dio de alta el usuario IMolina', '2023-05-11 00:00:00'),
(15, 'Alta de usuario', 'Se dio de alta el usuario FQuintero', '2022-10-20 00:00:00'),
(16, 'Alta de usuario', 'Se dio de alta el usuario ALuna', '2023-08-29 00:00:00'),
(17, 'Alta de usuario', 'Se dio de alta el usuario NRojas', '2024-05-02 00:00:00'),
(18, 'Alta de usuario', 'Se dio de alta el usuario VOcampo', '2023-12-06 00:00:00'),
(19, 'Alta de usuario', 'Se dio de alta el usuario EPalacios', '2023-04-18 00:00:00'),
(20, 'Alta de usuario', 'Se dio de alta el usuario TCortez', '2022-08-09 00:00:00'),
(21, 'Alta de usuario', 'Se dio de alta el usuario UMartinez', '2023-11-15 00:00:00'),
(22, 'Alta de usuario', 'Se dio de alta el usuario GCabrera', '2023-06-02 00:00:00'),
(23, 'Alta de usuario', 'Se dio de alta el usuario KNavarro', '2022-07-13 00:00:00'),
(24, 'Alta de usuario', 'Se dio de alta el usuario WSalas', '2023-01-23 00:00:00'),
(25, 'Alta de usuario', 'Se dio de alta el usuario ZMorales', '2024-02-28 00:00:00');

-- 1 Administrador
INSERT INTO AMB_auditoria (usuario_id, tipo_accion, descripcion_accion, fechahora_accion) VALUES
(1, 'Asignación de rol', 'Se asignó el rol Administrador al usuario LGarcia', '2025-05-17 00:00:00');

-- 2 Encargados
INSERT INTO AMB_auditoria (usuario_id, tipo_accion, descripcion_accion, fechahora_accion) VALUES
(2, 'Asignación de rol', 'Se asignó el rol Encargado al usuario CFernandez', '2025-05-17 00:00:00'),
(3, 'Asignación de rol', 'Se asignó el rol Encargado al usuario MRamirez', '2025-05-17 00:00:00');

-- 4 Profesores
INSERT INTO AMB_auditoria (usuario_id, tipo_accion, descripcion_accion, fechahora_accion) VALUES
(4, 'Asignación de rol', 'Se asignó el rol Profesor al usuario JLopez', '2025-05-17 00:00:00'),
(5, 'Asignación de rol', 'Se asignó el rol Profesor al usuario DAguilar', '2025-05-17 00:00:00'),
(6, 'Asignación de rol', 'Se asignó el rol Profesor al usuario SPerez', '2025-05-17 00:00:00'),
(7, 'Asignación de rol', 'Se asignó el rol Profesor al usuario AVega', '2025-05-17 00:00:00');

-- 18 Clientes
INSERT INTO AMB_auditoria (usuario_id, tipo_accion, descripcion_accion, fechahora_accion) VALUES
(8, 'Asignación de rol', 'Se asignó el rol Cliente al usuario BTorres', '2025-05-17 00:00:00'),
(9, 'Asignación de rol', 'Se asignó el rol Cliente al usuario RCastro', '2025-05-17 00:00:00'),
(10, 'Asignación de rol', 'Se asignó el rol Cliente al usuario HMendez', '2025-05-17 00:00:00'),
(11, 'Asignación de rol', 'Se asignó el rol Cliente al usuario ESilva', '2025-05-17 00:00:00'),
(12, 'Asignación de rol', 'Se asignó el rol Cliente al usuario JGomez', '2025-05-17 00:00:00'),
(13, 'Asignación de rol', 'Se asignó el rol Cliente al usuario YParedes', '2025-05-17 00:00:00'),
(14, 'Asignación de rol', 'Se asignó el rol Cliente al usuario IMolina', '2025-05-17 00:00:00'),
(15, 'Asignación de rol', 'Se asignó el rol Cliente al usuario FQuintero', '2025-05-17 00:00:00'),
(16, 'Asignación de rol', 'Se asignó el rol Cliente al usuario ALuna', '2025-05-17 00:00:00'),
(17, 'Asignación de rol', 'Se asignó el rol Cliente al usuario NRojas', '2025-05-17 00:00:00'),
(18, 'Asignación de rol', 'Se asignó el rol Cliente al usuario VOcampo', '2025-05-17 00:00:00'),
(19, 'Asignación de rol', 'Se asignó el rol Cliente al usuario EPalacios', '2025-05-17 00:00:00'),
(20, 'Asignación de rol', 'Se asignó el rol Cliente al usuario TCortez', '2025-05-17 00:00:00'),
(21, 'Asignación de rol', 'Se asignó el rol Cliente al usuario UMartinez', '2025-05-17 00:00:00'),
(22, 'Asignación de rol', 'Se asignó el rol Cliente al usuario GCabrera', '2025-05-17 00:00:00'),
(23, 'Asignación de rol', 'Se asignó el rol Cliente al usuario KNavarro', '2025-05-17 00:00:00'),
(24, 'Asignación de rol', 'Se asignó el rol Cliente al usuario WSalas', '2025-05-17 00:00:00'),
(25, 'Asignación de rol', 'Se asignó el rol Cliente al usuario ZMorales', '2025-05-17 00:00:00');