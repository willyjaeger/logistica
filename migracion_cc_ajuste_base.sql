-- Base para ajustar flete y posición según el precio del gasoil (CECHA).
-- Precio sugerido = base × (1 + incidencia% × (gasoil_mes / gasoil_base − 1))
CREATE TABLE IF NOT EXISTS cc_ajuste_base (
    id            INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    empresa_id    INT UNSIGNED NOT NULL,
    proveedor_id  INT UNSIGNED NOT NULL,
    gasoil_base   DECIMAL(12,2) NOT NULL,
    flete_base    DECIMAL(12,2) NOT NULL DEFAULT 0,
    pos_base      DECIMAL(12,2) NOT NULL DEFAULT 0,
    incidencia    DECIMAL(5,2)  NOT NULL DEFAULT 100,
    desde_anio    SMALLINT UNSIGNED NOT NULL,
    desde_mes     TINYINT UNSIGNED NOT NULL,
    UNIQUE KEY uq_cc_ajuste_base (empresa_id, proveedor_id),
    FOREIGN KEY (empresa_id)   REFERENCES empresas(id),
    FOREIGN KEY (proveedor_id) REFERENCES proveedores(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
