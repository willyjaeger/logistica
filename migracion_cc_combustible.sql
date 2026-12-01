-- Valor del combustible (gasoil) mes a mes, por empresa.
-- Se muestra en la cuenta corriente de proveedores (informativo + variación mensual).
CREATE TABLE IF NOT EXISTS cc_combustible (
    id           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    empresa_id   INT UNSIGNED NOT NULL,
    anio         SMALLINT UNSIGNED NOT NULL,
    mes          TINYINT UNSIGNED NOT NULL,
    precio_litro DECIMAL(12,2) NOT NULL DEFAULT 0,
    UNIQUE KEY uq_cc_combustible (empresa_id, anio, mes),
    FOREIGN KEY (empresa_id) REFERENCES empresas(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
