CREATE DATABASE FABRICA;

USE FABRICA;

CREATE TABLE `cliente` (
    `id_cliente` int NOT NULL AUTO_INCREMENT,
    `Nombre` varchar(20) DEFAULT NULL,
    `Producto` varchar(15) DEFAULT NULL,
    `Especificaciones` varchar(100) DEFAULT NULL,
    PRIMARY KEY (`id_cliente`),
    KEY `NombreCliente` (`Nombre`) USING BTREE
);

CREATE TABLE `pedido` (
    `id_Pedido` int NOT NULL AUTO_INCREMENT,
    `Producto` varchar(20) DEFAULT NULL,
    `presupuesto` decimal(7, 2) DEFAULT NULL,
    `fecha` varchar(10) DEFAULT NULL,
    `cantidad` int DEFAULT NULL,
    `id_cliente` int DEFAULT NULL,
    PRIMARY KEY (`id_Pedido`),
    KEY `id_cliente` (`id_cliente`),
    CONSTRAINT `pedido_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`) ON DELETE CASCADE
);

CREATE TABLE `fabrica` (
    `id_Fabrica` int NOT NULL AUTO_INCREMENT,
    `Personal` int DEFAULT NULL,
    `Maquinaria` int DEFAULT NULL,
    `d_Material` varchar(20) DEFAULT NULL,
    `Especificaciones` varchar(100) DEFAULT NULL,
    `Producto` varchar(15) DEFAULT NULL,
    `id_Pedido` int DEFAULT NULL,
    PRIMARY KEY (`id_Fabrica`),
    KEY `id_Pedido` (`id_Pedido`),
    CONSTRAINT `fabrica_ibfk_1` FOREIGN KEY (`id_Pedido`) REFERENCES `pedido` (`id_Pedido`)
);

CREATE TABLE `m:n_p_f` (
    `ID` int NOT NULL AUTO_INCREMENT,
    `id_Pedido` int NOT NULL,
    `id_Fabrica` int NOT NULL,
    PRIMARY KEY (`ID`),
    KEY `FK__pedido` (`id_Pedido`),
    KEY `FK__fabrica` (`id_Fabrica`),
    CONSTRAINT `FK__fabrica` FOREIGN KEY (`id_Fabrica`) REFERENCES `fabrica` (`id_Fabrica`),
    CONSTRAINT `FK__pedido` FOREIGN KEY (`id_Pedido`) REFERENCES `pedido` (`id_Pedido`)
);

CREATE TABLE `almacen` (
    `id_Almacen` int NOT NULL AUTO_INCREMENT,
    `Espacio` int DEFAULT NULL,
    `Stock` int DEFAULT NULL,
    `id_Fabrica` int DEFAULT NULL,
    PRIMARY KEY (`id_Almacen`),
    KEY `id_Fabrica` (`id_Fabrica`),
    CONSTRAINT `almacen_ibfk_1` FOREIGN KEY (`id_Fabrica`) REFERENCES `fabrica` (`id_Fabrica`)
);

CREATE TABLE `distribucion` (
    `id_Distribucion` int NOT NULL AUTO_INCREMENT,
    `nom_Distri` varchar(20) DEFAULT NULL,
    `Transporte_P` varchar(10) DEFAULT NULL,
    `id_Almacen` int DEFAULT NULL,
    PRIMARY KEY (`id_Distribucion`),
    KEY `id_Almacen` (`id_Almacen`),
    CONSTRAINT `distribucion_ibfk_1` FOREIGN KEY (`id_Almacen`) REFERENCES `almacen` (`id_Almacen`)
);

-- Insercion de datos
insert into
    cliente ( nombre, producto, especificaciones ) values 
    ( 'Carlos','macbook air','Pantalla:13"\nSO:macOS\nWifi:6\nBluetooth:5.0\nProcesador:M1\nRAM:8GB\nROM:256GB' ),
    ( 'Sofia','galaxy tab','Pantalla:10.4"\nSO:android\nWifi:6\nBluetooth:5.0\nProcesador:Exynos 9611\nRAM:4GB\nROM:64GB' ),
    ( 'Ana','lumia 950','Pantalla:5.2"\nSO:windows phone\nWifi:5\nBluetooth:4.1\nProcesador:Snapdragon 808\nRAM:3GB\nROM:32GB' ),
    ( 'Luis','macbook pro','Pantalla:16"\nSO:macOS\nWifi:6\nBluetooth:5.0\nProcesador:M1 Pro\nRAM:16GB\nROM:512GB' ),
    ( 'Maria','pixel 8','Pantalla:6.4"\nSO:android\nWifi:6\nBluetooth:5.2\nProcesador:Google Tensor\nRAM:8GB\nROM:128GB' ),
    ( 'Javier','surface pro','Pantalla:12.3"\nSO:windows\nWifi:6\nBluetooth:5.0\nProcesador:Intel i5\nRAM:8GB\nROM:256GB' ),
    ( 'Elena','iphone 16','Pantalla:6.55"\nSO:android\nWifi:6\nBluetooth:5.2\nProcesador:Snapdragon 888\nRAM:8GB\nROM:128GB' ),
    ( 'Miguel','xiaomi mi 11','Pantalla:6.81"\nSO:android\nWifi:6\nBluetooth:5.2\nProcesador:Snapdragon 888\nRAM:8GB\nROM:256GB' ),  
    ( 'Carlos','macbook air','Pantalla:13"\nSO:macOS\nWifi:6\nBluetooth:5.0\nProcesador:M1\nRAM:8GB\nROM:256GB' ),
    ( 'Sofia','galaxy tab','Pantalla:10.4"\nSO:android\nWifi:6\nBluetooth:5.0\nProcesador:Exynos 9611\nRAM:4GB\nROM:64GB' ),
    ( 'Ana','lumia 950','Pantalla:5.2"\nSO:windows phone\nWifi:5\nBluetooth:4.1\nProcesador:Snapdragon 808\nRAM:3GB\nROM:32GB' ),
    ( 'Luis','macbook pro','Pantalla:16"\nSO:macOS\nWifi:6\nBluetooth:5.0\nProcesador:M1 Pro\nRAM:16GB\nROM:512GB' ),
    ( 'Maria','pixel 8','Pantalla:6.4"\nSO:android\nWifi:6\nBluetooth:5.2\nProcesador:Google Tensor\nRAM:8GB\nROM:128GB' ),
    ( 'Javier','surface pro','Pantalla:12.3"\nSO:windows\nWifi:6\nBluetooth:5.0\nProcesador:Intel i5\nRAM:8GB\nROM:256GB' ),
    ( 'Elena','iphone 16','Pantalla:6.55"\nSO:android\nWifi:6\nBluetooth:5.2\nProcesador:Snapdragon 888\nRAM:8GB\nROM:128GB' ),
    ( 'Miguel','xiaomi mi 11','Pantalla:6.81"\nSO:android\nWifi:6\nBluetooth:5.2\nProcesador:Snapdragon 888\nRAM:8GB\nROM:256GB' ),  
    ( 'Carlos','macbook air','Pantalla:13"\nSO:macOS\nWifi:6\nBluetooth:5.0\nProcesador:M1\nRAM:8GB\nROM:256GB' ),
    ( 'Sofia','galaxy tab','Pantalla:10.4"\nSO:android\nWifi:6\nBluetooth:5.0\nProcesador:Exynos 9611\nRAM:4GB\nROM:64GB' ),
    ( 'Ana','lumia 950','Pantalla:5.2"\nSO:windows phone\nWifi:5\nBluetooth:4.1\nProcesador:Snapdragon 808\nRAM:3GB\nROM:32GB' ),
    ( 'Luis','macbook pro','Pantalla:16"\nSO:macOS\nWifi:6\nBluetooth:5.0\nProcesador:M1 Pro\nRAM:16GB\nROM:512GB' ),
    ( 'Maria','pixel 8','Pantalla:6.4"\nSO:android\nWifi:6\nBluetooth:5.2\nProcesador:Google Tensor\nRAM:8GB\nROM:128GB' ),
    ( 'Javier','surface pro','Pantalla:12.3"\nSO:windows\nWifi:6\nBluetooth:5.0\nProcesador:Intel i5\nRAM:8GB\nROM:256GB' ),
    ( 'Elena','iphone 16','Pantalla:6.55"\nSO:android\nWifi:6\nBluetooth:5.2\nProcesador:Snapdragon 888\nRAM:8GB\nROM:128GB' ),
    ( 'Miguel','xiaomi mi 11','Pantalla:6.81"\nSO:android\nWifi:6\nBluetooth:5.2\nProcesador:Snapdragon 888\nRAM:8GB\nROM:256GB' ),  
    ( 'Carlos','macbook air','Pantalla:13"\nSO:macOS\nWifi:6\nBluetooth:5.0\nProcesador:M1\nRAM:8GB\nROM:256GB' ),
    ( 'Sofia','galaxy tab','Pantalla:10.4"\nSO:android\nWifi:6\nBluetooth:5.0\nProcesador:Exynos 9611\nRAM:4GB\nROM:64GB' ),
    ( 'Ana','lumia 950','Pantalla:5.2"\nSO:windows phone\nWifi:5\nBluetooth:4.1\nProcesador:Snapdragon 808\nRAM:3GB\nROM:32GB' ),
    ( 'Luis','macbook pro','Pantalla:16"\nSO:macOS\nWifi:6\nBluetooth:5.0\nProcesador:M1 Pro\nRAM:16GB\nROM:512GB' ),
    ( 'Maria','pixel 8','Pantalla:6.4"\nSO:android\nWifi:6\nBluetooth:5.2\nProcesador:Google Tensor\nRAM:8GB\nROM:128GB' ),
    ( 'Javier','surface pro','Pantalla:12.3"\nSO:windows\nWifi:6\nBluetooth:5.0\nProcesador:Intel i5\nRAM:8GB\nROM:256GB' ),
    ( 'Elena','iphone 16','Pantalla:6.55"\nSO:android\nWifi:6\nBluetooth:5.2\nProcesador:Snapdragon 888\nRAM:8GB\nROM:128GB' ),
    ( 'Miguel','xiaomi mi 11','Pantalla:6.81"\nSO:android\nWifi:6\nBluetooth:5.2\nProcesador:Snapdragon 888\nRAM:8GB\nROM:256GB' );

INSERT INTO
    pedido (presupuesto, Producto, fecha, cantidad, id_cliente) VALUES 
    (50000.50, 'ipad pro',      '8/7/30',   5000,   1),
    (12005.19, 'galaxy s23',    '4/5/25',   12005,  2),
    (80000.47, 'nokia 2',       '1/6/27',   8000,   3),
    (70485.17, 'iphone 14',     '25/4/24',  7048,   4),
    (41900.12, 'pixel 7',       '18/7/29',  4190,   5),
    (48913.49, 'ipad mini',     '14/9/25',  4891,   6),
    (95135.18, 'moto g100',     '28/5/26',  9513,   7),
    (48785.00, 'zte',           '5/1/29',   4878,   8),

    (50000.50, 'ipad pro',      '8/7/30',   5000,    9),
    (12005.19, 'galaxy s23',    '4/5/25',   12005,  10),
    (80000.47, 'nokia 2',       '1/6/27',   8000,   11),
    (70485.17, 'iphone 14',     '25/4/24',  7048,   12),
    (41900.12, 'pixel 7',       '18/7/29',  4190,   13),
    (48913.49, 'ipad mini',     '14/9/25',  4891,   14),
    (95135.18, 'moto g100',     '28/5/26',  9513,   15),
    (48785.00, 'zte',           '5/1/29',   4878,   16),
    (50000.50, 'ipad pro',      '8/7/30',   5000,   17),
    (12005.19, 'galaxy s23',    '4/5/25',   12005,  18),
    (80000.47, 'nokia 2',       '1/6/27',   8000,   19),
    (70485.17, 'iphone 14',     '25/4/24',  7048,   20),
    (41900.12, 'pixel 7',       '18/7/29',  4190,   21),
    (48913.49, 'ipad mini',     '14/9/25',  4891,   22),
    (95135.18, 'moto g100',     '28/5/26',  9513,   23),
    (48785.00, 'zte',           '5/1/29',   4878,   24),
    (50000.50, 'ipad pro',      '8/7/30',   5000,   25),
    (12005.19, 'galaxy s23',    '4/5/25',   12005,  26),
    (80000.47, 'nokia 2',       '1/6/27',   8000,   27),
    (70485.17, 'iphone 14',     '25/4/24',  7048,   28),
    (41900.12, 'pixel 7',       '18/7/29',  4190,   29),
    (48913.49, 'ipad mini',     '14/9/25',  4891,   30),
    (95135.18, 'moto g100',     '28/5/26',  9513,   31),
    (48785.00, 'zte',           '5/1/29',   4878,   32);

INSERT INTO
    fabrica (personal, maquinaria, especificaciones, D_Material, Producto, id_Pedido) VALUES 
        (50000,    50000,  'Pantalla:6"\nSO:ios\nWifi:6\nBluetooth:4.2\nProcesador:A13 Bionic\nRAM:4GB\nROM:256GB"', 'acero', 'ipad pro', 1),
        (75000,    100000, 'Pantalla:12"\nSO:android\nWifi:6\nBluetooth:5.0\nProcesador:Snapdragon 845\nRAM:8GB\nROM:128GB', 'vidrio', 'galaxy s23', 2),
        (12000,    547,    'Pantalla:5,2"\nSO:windows phone\nWifi:6\nBluetooth:4.0\nProcesador:qualcoom 483\nRAM:6GB\nROM:128 GB', 'madera', 'nokia 2', 3),
        (4500,     508,    'Pantalla:6"\nSO:ios\nWifi:6\nBluetooth:5.0\nProcesador:A14 Bionic\nRAM:6GB\nROM:512 GB', 'fibra', 'iphone 14', 4),
        (2000,     200,    'Pantalla:5,2"\nSO:android\nWifi:6\nBluetooth:4.0\nProcesador:snapdragon 801\nRAM:12GB\nROM:256 GB', 'carbono', 'pixel 7', 5),
        (6000,     1574,   'Pantalla:7"\nSO:ios\nWifi:6\nBluetooth:5.0\nProcesador:qualcoom 588\nRAM:6GB\nROM:128 GB', 'plástico', 'ipad mini', 6),
        (8000,     1204,   'Pantalla:5,4"\nSO:android\nWifi:6\nBluetooth:4.0\nProcesador:snapdragon 733g\nRAM:8GB\nROM:256 GB', 'aluminio', 'moto g100', 7),
        (3000,     800,    'Pantalla:5,2"\nSO:android\nWifi:6\nBluetooth:5.0\nProcesador:mediatek g14\nRAM:4GB\nROM:64 GB', 'silicio', 'zte', 8),
        (50000,    50000,  'Pantalla:6"\nSO:ios\nWifi:6\nBluetooth:4.2\nProcesador:A13 Bionic\nRAM:4GB\nROM:256GB"', 'acero', 'ipad pro', 9),
        (75000,    100000, 'Pantalla:12"\nSO:android\nWifi:6\nBluetooth:5.0\nProcesador:Snapdragon 845\nRAM:8GB\nROM:128GB', 'vidrio', 'galaxy s23', 10),
        (12000,    547,    'Pantalla:5,2"\nSO:windows phone\nWifi:6\nBluetooth:4.0\nProcesador:qualcoom 483\nRAM:6GB\nROM:128 GB', 'madera', 'nokia 2', 11),
        (4500,     508,    'Pantalla:6"\nSO:ios\nWifi:6\nBluetooth:5.0\nProcesador:A14 Bionic\nRAM:6GB\nROM:512 GB', 'fibra', 'iphone 14', 12),
        (2000,     200,    'Pantalla:5,2"\nSO:android\nWifi:6\nBluetooth:4.0\nProcesador:snapdragon 801\nRAM:12GB\nROM:256 GB', 'carbono', 'pixel 7', 13),
        (6000,     1574,   'Pantalla:7"\nSO:ios\nWifi:6\nBluetooth:5.0\nProcesador:qualcoom 588\nRAM:6GB\nROM:128 GB', 'plástico', 'ipad mini', 14),
        (8000,     1204,   'Pantalla:5,4"\nSO:android\nWifi:6\nBluetooth:4.0\nProcesador:snapdragon 733g\nRAM:8GB\nROM:256 GB', 'aluminio', 'moto g100', 15),
        (3000,     800,    'Pantalla:5,2"\nSO:android\nWifi:6\nBluetooth:5.0\nProcesador:mediatek g14\nRAM:4GB\nROM:64 GB', 'silicio', 'zte', 16),
        (50000,    50000,  'Pantalla:6"\nSO:ios\nWifi:6\nBluetooth:4.2\nProcesador:A13 Bionic\nRAM:4GB\nROM:256GB"', 'acero', 'ipad pro', 17),
        (75000,    100000, 'Pantalla:12"\nSO:android\nWifi:6\nBluetooth:5.0\nProcesador:Snapdragon 845\nRAM:8GB\nROM:128GB', 'vidrio', 'galaxy s23', 18),
        (12000,    547,    'Pantalla:5,2"\nSO:windows phone\nWifi:6\nBluetooth:4.0\nProcesador:qualcoom 483\nRAM:6GB\nROM:128 GB', 'madera', 'nokia 2', 19),
        (4500,     508,    'Pantalla:6"\nSO:ios\nWifi:6\nBluetooth:5.0\nProcesador:A14 Bionic\nRAM:6GB\nROM:512 GB', 'fibra', 'iphone 14', 20),
        (2000,     200,    'Pantalla:5,2"\nSO:android\nWifi:6\nBluetooth:4.0\nProcesador:snapdragon 801\nRAM:12GB\nROM:256 GB', 'carbono', 'pixel 7', 21),
        (6000,     1574,   'Pantalla:7"\nSO:ios\nWifi:6\nBluetooth:5.0\nProcesador:qualcoom 588\nRAM:6GB\nROM:128 GB', 'plástico', 'ipad mini', 22),
        (8000,     1204,   'Pantalla:5,4"\nSO:android\nWifi:6\nBluetooth:4.0\nProcesador:snapdragon 733g\nRAM:8GB\nROM:256 GB', 'aluminio', 'moto g100', 23),
        (3000,     800,    'Pantalla:5,2"\nSO:android\nWifi:6\nBluetooth:5.0\nProcesador:mediatek g14\nRAM:4GB\nROM:64 GB', 'silicio', 'zte', 24),
        (50000,    50000,  'Pantalla:6"\nSO:ios\nWifi:6\nBluetooth:4.2\nProcesador:A13 Bionic\nRAM:4GB\nROM:256GB"', 'acero', 'ipad pro', 25),
        (75000,    100000, 'Pantalla:12"\nSO:android\nWifi:6\nBluetooth:5.0\nProcesador:Snapdragon 845\nRAM:8GB\nROM:128GB', 'vidrio', 'galaxy s23', 26),
        (12000,    547,    'Pantalla:5,2"\nSO:windows phone\nWifi:6\nBluetooth:4.0\nProcesador:qualcoom 483\nRAM:6GB\nROM:128 GB', 'madera', 'nokia 2', 27),
        (4500,     508,    'Pantalla:6"\nSO:ios\nWifi:6\nBluetooth:5.0\nProcesador:A14 Bionic\nRAM:6GB\nROM:512 GB', 'fibra', 'iphone 14', 28),
        (2000,     200,    'Pantalla:5,2"\nSO:android\nWifi:6\nBluetooth:4.0\nProcesador:snapdragon 801\nRAM:12GB\nROM:256 GB', 'carbono', 'pixel 7', 29),
        (6000,     1574,   'Pantalla:7"\nSO:ios\nWifi:6\nBluetooth:5.0\nProcesador:qualcoom 588\nRAM:6GB\nROM:128 GB', 'plástico', 'ipad mini', 30),
        (8000,     1204,   'Pantalla:5,4"\nSO:android\nWifi:6\nBluetooth:4.0\nProcesador:snapdragon 733g\nRAM:8GB\nROM:256 GB', 'aluminio', 'moto g100', 31),
        (3000,     800,    'Pantalla:5,2"\nSO:android\nWifi:6\nBluetooth:5.0\nProcesador:mediatek g14\nRAM:4GB\nROM:64 GB', 'silicio', 'zte', 32);

insert into
    Almacen (espacio, stock, id_Fabrica) values 
    (8.33,  5000,   1),
    (12.34, 12005,  2),
    (9.45,  7000,   3),
    (9.48,  7048,   4),
    (5.52,  4190,   5),                
    (5.74,  4891,   6),
    (7.25,  9513,   7),
    (5.70,  4878,   8),

    (8.33,  5000,   9),
    (12.34, 12005,  10),
    (9.45,  7000,   11),
    (9.48,  7048,   12),
    (5.52,  4190,   13),                
    (5.74,  4891,   14),
    (7.25,  9513,   15),
    (5.70,  4878,   16),
    (8.33,  5000,   17),
    (12.34, 12005,  18),
    (9.45,  7000,   19),
    (9.48,  7048,   20),
    (5.52,  4190,   21),                
    (5.74,  4891,   22),
    (7.25,  9513,   23),
    (5.70,  4878,   24),
    (8.33,  5000,   25),
    (12.34, 12005,  26),
    (9.45,  7000,   27),
    (9.48,  7048,   28),
    (5.52,  4190,   29),                
    (5.74,  4891,   30),
    (7.25,  9513,   31),
    (5.70,  4878,   32);

insert into
    distribucion (nom_Distri, Transporte_P, id_Almacen) values 
        ('liverpool',   'KCFZ-75-18', 1),
        ('sears',       'HJDE-25-52', 2),
        ('coppel',      'LMQG-94-06', 3),
        ('samborns',    'NTPX-19-37', 4),  
        ('radioshack',  'RSVK-36-29', 5),
        ('apple',       'UYHB-87-94', 6),
        ('oxxo',        'WPLD-37-15', 7),
        ('telcel',      'ZNFX-92-66', 8),
        ('bestbuy',     'QWER-12-34', 9),
        ('walmart',     'TYUI-56-78', 10),
        ('costco',      'ASDF-90-12', 11),
        ('soriana',     'GHJK-34-56', 12),  
        ('bodega',      'ZXCV-78-90', 13),
        ('amazon',      'PLMN-12-34', 14),
        ('ebay',        'OKIJ-56-78', 15),
        ('mercadolibre','UJHY-90-12', 16),
        ('suburbia',    'BNMK-34-56', 17),
        ('chedraui',    'VFRD-78-90', 18),
        ('sanborns',    'EDCX-12-34', 19),
        ('elektra',     'WSAQ-56-78', 20),  
        ('gameplanet',  'QAZX-90-12', 21),
        ('lumen',       'SWED-34-56', 22),
        ('officeDepot', 'RFVT-78-90', 23),
        ('officeMax',   'TGBY-12-34', 24),
        ('sephora',     'YHNU-56-78', 25),
        ('zara',        'UJMI-90-12', 26),
        ('hm',          'IKLO-34-56', 27),
        ('pull&bear',   'OLPK-78-90', 28),  
        ('bershka',     'MNJH-12-34', 29),
        ('stradivarius','BVCD-56-78', 30),
        ('forever21',   'XSWQ-90-12', 31),
        ('gap',         'ZAQW-34-56', 32);

-- Script para crear la vista "vista_informacion" que une varias tablas de una base de datos
CREATE VIEW vista_informacion AS
SELECT 
    c.id_cliente AS Cliente_ID,
    c.Nombre AS Cliente_Nombre,
    c.Producto AS Cliente_Producto,
    c.Especificaciones AS Cliente_Especificaciones,
    p.id_Pedido AS Pedido_ID,
    p.presupuesto AS Pedido_Presupuesto,
    p.fecha AS Pedido_Fecha,
    p.cantidad AS Pedido_Cantidad,
    f.id_Fabrica AS Fabrica_ID,
    f.Personal AS Fabrica_Personal,
    f.Maquinaria AS Fabrica_Maquinaria,
    f.d_Material AS Fabrica_Material,
    a.id_Almacen AS Almacen_ID,
    a.Espacio AS Almacen_Espacio,
    a.Stock AS Almacen_Stock,
    d.id_Distribucion AS Distribucion_ID,
    d.nom_Distri AS Distribucion_Nombre,
    d.Transporte_P AS Distribucion_Transporte
FROM 
    cliente c
LEFT JOIN 
    pedido p ON c.id_cliente = p.id_cliente
LEFT JOIN 
    fabrica f ON p.id_Pedido = f.id_Pedido
LEFT JOIN 
    almacen a ON f.id_Fabrica = a.id_Fabrica
LEFT JOIN 
    distribucion d ON a.id_Almacen = d.id_Almacen;