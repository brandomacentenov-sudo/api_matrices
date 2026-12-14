CREATE DATABASE IF NOT EXISTS matrices_api_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE matrices_api_db;

CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario VARCHAR(50) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Las contraseñas se guardan como hash bcrypt.
-- Usuarios de prueba: ver requests.http

INSERT IGNORE INTO usuarios (usuario, password_hash) VALUES
('usuario1', '$2b$12$6CTSUjwBSnshfU36vgFNm.pMMvwoTtKaeSadKlqOHZrBkNyKoNGya'),
('usuario2', '$2b$12$HmQsYSW2E7HoytjOPR2.P.YBD0RMce/w7mkxLQIzgDyogQChkUBj2');