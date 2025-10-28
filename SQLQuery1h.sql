Create table Empleado(
idempleado numeric (5) primary key,
nombre varchar(35)  not null,
apaterno varchar(35),
amaterno varchar(35)  not null,
direccn varchar(95)  not null,
telefono varchar(10)  not null,
codpostal numeric(5)  not null,
rfc varchar(13) not null);

INSERT INTO empleado (idempleado, nombre, apaterno, amaterno, direccn, telefono, codpostal, rfc) VALUES 
('1', 'Ricardo', 'Cortes', 'ROjas', 'cardel', '2961025478', '91675', 'ywqefdhe');

INSERT INTO empleado (idempleado, nombre, apaterno, amaterno, direccn, telefono, codpostal, rfc) VALUES 
('2', 'Javier', 'Dominguez', 'Landa', 'Villa Rica', '2963055478', '91676', 'ywaadde');

Create table Laboratorio(
idlaboratorios numeric(5)  primary key,
nombre varchar(35)  not null,
direccion varchar(95) not null,
ciudad varchar(45)  not null,
codpostal numeric(5)  not null);

INSERT INTO laboratorio (idlaboratorios, nombre, direccion, ciudad, codpostal) VALUES 
('1', 'SaludT', 'emiliano zapata', 'veracruz', '92678');

INSERT INTO laboratorio (idlaboratorios, nombre, direccion, ciudad, codpostal) VALUES 
('2', 'CuidaT', 'Diaz Miron', 'veracruz', '92658');

Create table Medicamentos(
idmedicamento numeric(5)  primary key,
nombre varchar(35)  not null,
tipomedicamento varchar(45)  not null,
costo numeric(7)  not null,
idlaboratorio numeric(5),
tipo_presentacion varchar(20) not null,
foreign key (idlaboratorio) references Laboratorio(idlaboratorios));

INSERT INTO medicamentos (idmedicamento, nombre, tipomedicamento, costo, idlaboratorio, tipo_presentacion) VALUES 
('1', 'Paracetamol', 'tabletas', '250', '1', 'Tabletas');

INSERT INTO medicamentos (idmedicamento, nombre, tipomedicamento, costo, idlaboratorio, tipo_presentacion) VALUES 
('2', 'Paracetamol', 'Crema', '250', '2', 'bote');

Create table Vende2(
folio numeric(5) primary key,
fecha date  not null,
idempleado numeric(5),
total_pagar numeric(6)  not null,
foreign key (idempleado) references Empleado(idempleado));

INSERT INTO vende2 (folio, fecha, idempleado, total_pagar) VALUES
('1', '2019-04-02', '1', '300');

INSERT INTO vende2 (folio, fecha, idempleado, total_pagar) VALUES
('2', '2019-04-02', '2', '300');


Create table Det_venta(
folio numeric(5),
idmedicamento numeric(5),
cantidad numeric(10)  not null,
importe numeric (4)  not null,
 primary key(folio,idmedicamento),
 foreign key (folio) references Vende2(folio),
 foreign key (idmedicamento) references Medicamentos(idmedicamento));
 
INSERT INTO det_venta (folio,idmedicamento,cantidad,importe) VALUES
('1', '1', '4', '50');

INSERT INTO det_venta (folio,idmedicamento,cantidad,importe) VALUES
('2', '2', '8', '50');
 
 Create  view V_Medicamentos as
select l.idlaboratorios,v.folio,d.importe,
     v.idempleado,E.nombre,E.apaterno,E.amaterno,v.fecha,v.total_pagar,
     d.idmedicamento,d.cantidad
       
From Empleado E,Vende2 V,Det_venta D,Medicamentos M,Laboratorio L

Where d.idmedicamento=m.idmedicamento and v.idempleado = e.idempleado;
