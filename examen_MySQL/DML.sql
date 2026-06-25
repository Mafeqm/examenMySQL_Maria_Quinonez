USE campus_pizza;

-- Categorías
INSERT INTO categorias (nombre) VALUES ('Pizzas'), ('Panzarottis'), ('Bebidas'), ('Postres');

-- Productos
INSERT INTO productos (nombre, precio, categoria_id) VALUES 
('Pizza Pepperoni', 25000.00, 1),
('Pizza Hawaiana', 24000.00, 1),
('Pizza 4 Quesos', 28000.00, 1),
('Panzarotti Tradicional', 12000.00, 2),
('Panzarotti Especial', 15000.00, 2),
('Coca-Cola 1.5L', 6000.00, 3),
('Jugo Natural', 4500.00, 3),
('Volcán de Chocolate', 8000.00, 4);

-- Ingredientes
INSERT INTO ingredientes (nombre) VALUES ('Queso Mozzarella', 'Pepperoni', 'Piña', 'Jamón', 'Masa');
INSERT INTO producto_ingredientes VALUES (1,1), (1,2), (1,5), (2,1), (2,3), (2,4), (4,1), (4,4);

-- Adiciones
INSERT INTO adiciones (nombre, precio) VALUES ('Extra Queso', 3500.00), ('Salsa de Ajo', 1500.00), ('Tocineta', 4000.00);

-- Combos
INSERT INTO combos (nombre, precio_especial) VALUES ('Combo Pareja (1 Pizza + 1 Bebida)', 29000.00), ('Combo Panzarotti', 16000.00);
INSERT INTO combo_productos VALUES (1, 1, 1), (1, 6, 1), (2, 4, 1), (2, 7, 1);

-- Clientes
INSERT INTO clientes (nombre, email, telefono, fecha_registro) VALUES 
('Juan Pérez', 'juan@mail.com', '3151234567', '2026-01-10'),
('Maria Gomez', 'maria@mail.com', '3167654321', '2026-02-15'),
('Andrés Mendoza', 'andres@mail.com', '3119876543', '2026-05-01'),
('Carlos Vega', 'carlos@mail.com', '3201112223', '2026-05-20');

-- Pedidos y Detalles
INSERT INTO pedidos (cliente_id, fecha_hora, tipo_entrega, total) VALUES 
(1, '2026-06-10 19:30:00', 'Local', 32500.00),
(2, '2026-06-11 20:15:00', 'Recoger', 29000.00),
(3, '2026-06-11 13:00:00', 'Recoger', 15500.00),
(1, '2026-06-15 18:00:00', 'Recoger', 24000.00),
(1, '2026-06-16 12:00:00', 'Local', 12000.00),
(1, '2026-06-18 19:00:00', 'Local', 25000.00),
(1, '2026-06-20 21:00:00', 'Recoger', 6000.00),
(1, '2026-06-22 20:00:00', 'Local', 28000.00);

INSERT INTO pedido_detalles (pedido_id, producto_id, combo_id, cantidad, precio_unitario) VALUES 
(1, 1, NULL, 1, 25000.00),
(1, 6, NULL, 1, 6000.00),
(2, NULL, 1, 1, 29000.00),
(3, 4, NULL, 1, 12000.00),  
(4, 2, NULL, 1, 24000.00),  
(5, 4, NULL, 1, 12000.00),
(6, 1, NULL, 1, 25000.00),
(7, 6, NULL, 1, 6000.00),
(8, 3, NULL, 1, 28000.00);

-- Agregar Adiciones a los detalles
INSERT INTO detalle_adiciones (pedido_detalle_id, adicion_id, cantidad) VALUES 
(1, 1, 1), 
(4, 2, 1), 
(5, 1, 1); 