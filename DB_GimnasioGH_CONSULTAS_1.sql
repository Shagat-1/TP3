USE db_gimnasiogh;
SELECT DATABASE();
SHOW TABLES;
SELECT * FROM CFG_usuarios ORDER BY fecha_creacion DESC;

SELECT * FROM AMB_personas ORDER BY nombre_completo ASC;

SELECT * FROM AMB_datos_personales WHERE id_persona = 25;

SELECT * FROM AMB_relacion_calendario_salas WHERE funcionando = TRUE AND sala_id = 1;

SELECT * FROM AMB_uso_salon WHERE tipo_uso = 'alquiler';

-- SELECT * FROM AMB_pagos WHERE id = 2;
-- SELECT * FROM AMB_pagos_detalle WHERE pago_id = 2;
SELECT * FROM AMB_pagos p JOIN AMB_pagos_detalle d ON p.id = d.pago_id
WHERE p.id = 2;

-- SELECT (cliente_id, tipo_de_uso, cuota_a_pagar) from AMB_cuotas_mensuales WHERE pago_id = 1;
-- SELECT (profesor_id, cuartohora_disponible_id, valor_unidad_a_pagar) from AMB_ordenes_alquiler WHERE pago_id = 1;
-- SELECT (fecha_pago, total, otros_valores) from AMB_pagos WHERE id = 1;
-- SELECT (subtotal, recargo, forma_pago) from AMB_pagos_detalle WHERE pago_id = 1;
-- SELECT (numero_factura, tipo_factura, cliente_profesor_id) from AMB_comprobanes_fiscales WHERE pago_id = 1;

SELECT 
  pagos.fecha_pago,
  pagos.total,
  pagos.otros_valores,
  cuotas.cliente_id,
  cuotas.tipo_de_uso,
  cuotas.cuota_a_pagar,
  ordenes.profesor_id,
  ordenes.cuartohora_disponible_id,
  ordenes.valor_unidad_a_pagar,
  detalles.subtotal,
  detalles.recargo,
  detalles.forma_pago,
  comprobantes.numero_factura,
  comprobantes.tipo_factura,
  comprobantes.cliente_profesor_id
FROM AMB_pagos pagos
LEFT JOIN AMB_cuotas_mensuales cuotas ON cuotas.pago_id = pagos.id
LEFT JOIN AMB_ordenes_alquiler ordenes ON ordenes.pago_id = pagos.id
LEFT JOIN AMB_pagos_detalle detalles ON detalles.pago_id = pagos.id
LEFT JOIN AMB_comprobanes_fiscales comprobantes ON comprobantes.pago_id = pagos.id
WHERE pagos.id = 1;