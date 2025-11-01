-- Crear base de datos
CREATE DATABASE IF NOT EXISTS hotel_management;
USE hotel_management;

-- Tabla de usuarios (administradores)
CREATE TABLE usuarios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    rol ENUM('admin', 'recepcionista') DEFAULT 'recepcionista',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabla de habitaciones
CREATE TABLE habitaciones (
    id INT PRIMARY KEY AUTO_INCREMENT,
    numero VARCHAR(10) UNIQUE NOT NULL,
    tipo ENUM('simple', 'doble', 'suite', 'presidencial') NOT NULL,
    precio_noche DECIMAL(10, 2) NOT NULL,
    capacidad INT NOT NULL,
    estado ENUM('disponible', 'ocupada', 'mantenimiento') DEFAULT 'disponible',
    descripcion TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabla de huéspedes
CREATE TABLE huespedes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    dni VARCHAR(20) UNIQUE NOT NULL,
    telefono VARCHAR(20),
    email VARCHAR(100),
    direccion TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE reservas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    huesped_id INT NOT NULL,
    habitacion_id INT NOT NULL,
    fecha_entrada DATE NOT NULL,
    fecha_salida DATE NOT NULL,
    num_personas INT NOT NULL,
    precio_total DECIMAL(10, 2) NOT NULL,
    estado ENUM('pendiente', 'confirmada', 'cancelada', 'completada') DEFAULT 'pendiente',
    observaciones TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (huesped_id) REFERENCES huespedes(id),
    FOREIGN KEY (habitacion_id) REFERENCES habitaciones(id)
);

-- Insertar usuario admin por defecto
INSERT INTO usuarios (nombre, email, password, rol) 
VALUES ('Administrador', 'admin@hotel.com', '$2b$10$8qvZ9rLZKZJ5qYqYqYqYqOqZ9qYqYqYqYqYqYqYqYqYqYqYqYq', 'admin');
-- Password: admin123 (debes hashear con bcrypt en producción)

-- Insertar habitaciones de ejemplo
INSERT INTO habitaciones (numero, tipo, precio_noche, capacidad, estado, descripcion) VALUES
('101', 'simple', 80.00, 1, 'disponible', 'Habitación simple con cama individual y baño privado'),
('102', 'doble', 120.00, 2, 'disponible', 'Habitación doble con dos camas y vista a la ciudad'),
('201', 'suite', 200.00, 3, 'disponible', 'Suite con sala de estar, dormitorio y jacuzzi'),
('301', 'presidencial', 350.00, 4, 'disponible', 'Suite presidencial con todas las comodidades');