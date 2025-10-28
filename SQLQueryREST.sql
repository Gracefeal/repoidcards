INSERT INTO mesa (id_mesa_m,ubicacion_m, capacidad_m, arae_m) VALUES 
('1', 'No fumador', '4', 'Pricipal');

INSERT INTO Mesa (id_mesa_m,ubicacion_m, capacidad_m, arae_m) VALUES 
('2', 'Fumador', '10', 'Terraza');

INSERT INTO Meseros (id_mesero, nombre_m, apaterno_m, amaterno_m, domicilio_m, telefono_m) VALUES 
('1', 'Jairo', 'Hernandez', 'Reyes', 'Amapolas', '2961025478');

INSERT INTO Meseros (id_mesero, nombre_m, apaterno_m, amaterno_m, domicilio_m, telefono_m) VALUES 
('2', 'Ricardo', 'Cortes', 'Rojas', 'Cardel', '2961041234');


INSERT INTO Platillos (id_platillo, nombre_p, descripcion,precio_p) VALUES 
('1', 'Pastas caseras', 'spaguetti con salsa a la bolognesa', '78');

INSERT INTO Platillos (id_platillo, nombre_p, descripcion,precio_p) VALUES 
('2', 'Pizza', 'pizza con peperoni', '120');

INSERT INTO Orden (No_orden,Fecha,Hora,id_mesero,total_pagar) VALUES 
('1', '2019-04-22', '03:03', '2', '78');

INSERT INTO Orden (No_orden,Fecha,Hora,id_mesero,total_pagar) VALUES 
('2', '2019-04-22', '04:15', '1', '120');

INSERT INTO Detalle_Orden (No_orden,veces,id_mesa,id_platillo,cantidad,importe) VALUES 
('1', '1', '2', '2', '1','30');

INSERT INTO Detalle_Orden (No_orden,veces,id_mesa,id_platillo,cantidad,importe) VALUES 
('2', '1', '1', '1', '1','40');


select * from V_ORDENES;


Create view V_ORDENES as 
select dt.no_orden,o.fecha,o.hora,dt.id_mesa,dt.id_platillo,
       p.nombre_p,p.precio_p,dt.cantidad,
       dt.importe,o.total_pagar,o.id_mesero,me.nombre_m,me.apaterno_m,me.amaterno_m

From Orden O ,Meseros Me , Mesa M ,Platillos P ,Detalle_Orden Dt

Where dt.no_orden=o.no_orden and  o.id_mesero=me.id_mesero and dt.id_mesa=m.id_mesa_m and dt.id_platillo=p.id_platillo;
