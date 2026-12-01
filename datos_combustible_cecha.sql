-- Precio del gasoil YPF/OPESSA Capital Federal, según CECHA
-- (https://cecha.org.ar/site/index.php/esncuastas-y-consultas/, captura del 16/11/2026).
-- Se carga para todas las empresas. Se puede volver a ejecutar: actualiza los valores.
-- Requiere migracion_cc_combustible.sql.
INSERT INTO cc_combustible (empresa_id, anio, mes, precio_litro)
SELECT e.id, v.anio, v.mes, v.precio
FROM empresas e
CROSS JOIN (
              SELECT 2025 AS anio,  1 AS mes, 1143.00 AS precio
    UNION ALL SELECT 2025,  2, 1166.00
    UNION ALL SELECT 2025,  3, 1188.00
    UNION ALL SELECT 2025,  4, 1209.00
    UNION ALL SELECT 2025,  5, 1178.00
    UNION ALL SELECT 2025,  6, 1191.00
    UNION ALL SELECT 2025,  7, 1251.00
    UNION ALL SELECT 2025,  8, 1302.00
    UNION ALL SELECT 2025,  9, 1385.00
    UNION ALL SELECT 2025, 10, 1412.00
    UNION ALL SELECT 2025, 11, 1558.00
    UNION ALL SELECT 2025, 12, 1607.00
    UNION ALL SELECT 2026,  1, 1597.00
    UNION ALL SELECT 2026,  2, 1674.00
    UNION ALL SELECT 2026,  3, 2075.00
    UNION ALL SELECT 2026,  4, 2075.00
    UNION ALL SELECT 2026,  5, 2106.00
    UNION ALL SELECT 2026,  6, 2115.00
    UNION ALL SELECT 2026,  7, 2115.00
    UNION ALL SELECT 2026,  8, 2113.00
    UNION ALL SELECT 2026,  9, 2160.00
    UNION ALL SELECT 2026, 10, 2230.00
    UNION ALL SELECT 2026, 11, 2299.00
) v
ON DUPLICATE KEY UPDATE precio_litro = VALUES(precio_litro);
