-- SQL para crear la tabla `registros` en la base de datos `bd_automoviles`
-- Ejecutar en phpMyAdmin o en la CLI de MySQL (USE bd_automoviles;)

CREATE TABLE IF NOT EXISTS registros (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre_cliente VARCHAR(255) NOT NULL,
  fecha_registro DATE NOT NULL,
  detalle TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
