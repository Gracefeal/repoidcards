Create table Mesa(
id_mesa_m numeric (4) primary key,
ubicacion_m varchar (35) not null,
capacidad_m char(10) not null,
arae_m Char(10) null);
alter table Mesa add area_pq char(10)
check(area_pq in ('Fumador','No fumador'));

INSERT INTO mesa (id_mesa_m,ubicacion_m, capacidad_m, arae_m) VALUES 
('1', 'No fumador', '4', 'Pricipal');

INSERT INTO Mesa (id_mesa_m,ubicacion_m, capacidad_m, arae_m) VALUES 
('2', 'Fumador', '10', 'Terraza');

Create table Meseros (
id_mesero numeric (3) primary key,
nombre_m varchar (35)  not null,
apaterno_m varchar(35)  not null,
amaterno_m varchar (35),
domicilio_m varchar (95) not null,
telefono_m numeric (10) not null);

INSERT INTO Meseros (id_mesero, nombre_m, apaterno_m, amaterno_m, domicilio_m, telefono_m) VALUES 
('1', 'Jairo', 'Hernandez', 'Reyes', 'Amapolas', '2961025478');

INSERT INTO Meseros (id_mesero, nombre_m, apaterno_m, amaterno_m, domicilio_m, telefono_m) VALUES 
('2', 'Ricardo', 'Cortes', 'Rojas', 'Cardel', '2961041234');

Create table Platillos(
id_platillo numeric (3)  primary key,
nombre_p varchar (35)  not null,
descripcion varchar (95) not null,
precio_p decimal  not null);

INSERT INTO Platillos (id_platillo, nombre_p, descripcion,precio_p) VALUES 
('1', 'Pastas caseras', 'spaguetti con salsa a la bolognesa', '78');

INSERT INTO Platillos (id_platillo, nombre_p, descripcion,precio_p) VALUES 
('2', 'Pizza', 'pizza con peperoni', '120');

Create table Orden(
No_orden numeric (3) primary key,
Fecha date  not null,
Hora char(10) not null,
id_mesero numeric (3),
total_pagar decimal  not null,
foreign key (id_mesero) references Meseros(id_mesero));

INSERT INTO Orden (No_orden,Fecha,Hora,id_mesero,total_pagar) VALUES 
('1', '2019-04-22', '03:03', '2', '78');

INSERT INTO Orden (No_orden,Fecha,Hora,id_mesero,total_pagar) VALUES 
('2', '2019-04-22', '04:15', '1', '120');


Create table Detalle_Orden(
No_orden numeric (3),
veces numeric (3),
id_mesa numeric(4),
id_platillo numeric(3),
cantidad numeric(3)  not null,
importe decimal  not null,
primary key (No_orden,veces,id_mesa,id_platillo),
foreign key (No_orden) references Orden(No_orden),
foreign key (id_mesa) references Mesa(id_mesa_m),
foreign key (id_platillo) references Platillos(id_platillo));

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