Create table Restaurante(
Clave_r numeric (5) primary key,
Nombre_r varchar (40) not null,
Sucursal_r varchar (75) not null,
direccion_r varchar (96) not null,
Ciudad_r varchar (35)  not null,
Telefono_r numeric (10)  not null);

select * from Restaurante;
desc Restaurante;

insert into Restaurante (clave_r,nombre_r,sucursal_r,direccion_r,ciudad_r,telefono_r) values
('1', 'Asadero la patrona', 'Boca del Rio', 'Av. Urano entre invernadero y Lázaro Cárdenas Jardines de, Virginia, 94294 Boca del Río, Ver.','Veracruz' ,'2291124532');

insert into Restaurante (clave_r,nombre_r,sucursal_r,direccion_r,ciudad_r,telefono_r) values
('2', 'Asadero la patrona', 'Costa Verde', 'No.7 y, Blvd. Manuel Ávila Camacho, Jesús Reyes Heroles &, Costa Verde, 94294 Ver.','Veracruz','2291124532');

insert into Restaurante (clave_r,nombre_r,sucursal_r,direccion_r,ciudad_r,telefono_r) values
('3', 'Asadero la patrona', 'Rafael Cuervo', 'el viejón, Dr. Rafael Cuervo 510 esquina playa, Playa Linda, 91810 Veracruz, Ver.','Veracruz', '2291124532');

insert into Restaurante (clave_r,nombre_r,sucursal_r,direccion_r,ciudad_r,telefono_r) values
('4', 'Mariscos Boca del Rio', 'Cardel', 'Poza Rica - Veracruz, Centro, 91680 José Cardel, Ver.','Veracruz','2291124532');

insert into Restaurante (clave_r,nombre_r,sucursal_r,direccion_r,ciudad_r,telefono_r) values
('5', 'Mariscos Boca del Rio', 'La antigua', 'De la estación 2, 91687 La Antigua Veracruz, Ver.','Veracruz','2291124532');

/*PASO 3*/
ALTER TABLE Meseros ADD clave_r numeric(5);
alter table Meseros add foreign key (clave_r) references Restaurante(Clave_r);

update Meseros set clave_r='2' where id_mesero='1';
update Meseros set clave_r='4' where id_mesero='2';

select * from Meseros;

Create table Ciudades(
CodPostal_c Numeric(5)  primary key,
Ciudad_c Varchar(40)  not null);

INSERT INTO Ciudades (codpostal_c,ciudad_c) VALUES 
('00810', 'Mexico');

INSERT INTO Ciudades (codpostal_c,ciudad_c) VALUES 
('91675', 'Veracruz');

INSERT INTO Ciudades (codpostal_c,ciudad_c) VALUES 
('91065', 'Xalapa');

INSERT INTO Ciudades (codpostal_c,ciudad_c) VALUES 
('21130', 'Baja California');

INSERT INTO Ciudades (codpostal_c,ciudad_c) VALUES 
('85890', 'Sonora');
/*PASO 7*/


update Restaurante set ciudad_r='' where clave_r='1';
update Restaurante set ciudad_r='' where clave_r='2';
update Restaurante set ciudad_r='' where clave_r='3';
update Restaurante set ciudad_r='' where clave_r='4';
update Restaurante set ciudad_r='' where clave_r='5';

alter table Restaurante alter column  Ciudad_r numeric(5); 
alter table Restaurante add foreign key (Ciudad_r) references Ciudades(codpostal_c);

update Restaurante set ciudad_r='00810' where clave_r='1';
update Restaurante set ciudad_r='91675' where clave_r='2';
update Restaurante set ciudad_r='91065' where clave_r='3';
update Restaurante set ciudad_r='21130' where clave_r='4';
update Restaurante set ciudad_r='85890' where clave_r='5';

select * from Restaurante;

/*9.Por ultimo actualizar la vista y agregar nombre_r,direccion_r,sucursal_r y ciudad.*/

Create or replace view V_ORDENES as 
select r.nombre_r,r.direccion_r,r.sucursal_r,r.ciudad_r,dt.no_orden,o.fecha,o.hora,dt.id_mesa,dt.id_platillo,
       p.nombre_p,p.precio_p,dt.cantidad,
       dt.importe,o.total_pagar,o.id_mesero,me.nombre_m,me.apaterno_m,me.amaterno_m

From Orden O ,Meseros Me , Mesa M ,Platillos P ,Detalle_Orden Dt, Restaurante R,Ciudades C

Where dt.no_orden=o.no_orden and  o.id_mesero=me.id_mesero 
      and dt.id_mesa=m.id_mesa_m and dt.id_platillo=p.id_platillo
      and r.ciudad_r=c.codpostal_c;
      
select * from V_ORDENES;