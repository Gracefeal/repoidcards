Create table Autos(
Matricula_a varchar(8) primary key,
Marca_a varchar(35) not null,
Modelo varchar(20) not null,
Color varchar(20) not null);

INSERT INTO Autos (Matricula_a,Marca_a, Modelo,Color) VALUES 
('1', 'Toyota', '2018', 'Azul con naranja');

INSERT INTO Autos (Matricula_a,Marca_a, Modelo,Color) VALUES 
('2', 'Dodge', '2019', 'Negro');

Create table Registro(
Folio numeric (3),
Fecha_r date ,
Matricula_r varchar(8),
Hora_r char(12) not null,
Hora_s char(12) not null,
TotalPagar_r float not null,
Fecha_salida date not null,
primary key(Folio,Fecha_r),
foreign key (matricula_r) references Autos(matricula_a));

INSERT INTO Registro (Folio,Fecha_r,Matricula_r,Hora_r,Hora_s,TotalPagar_r,Fecha_salida) VALUES 
('1', '2019-05-28', '1', '11:57','12:30','1500','2019-06-16');

INSERT INTO Registro (Folio,Fecha_r,Matricula_r,Hora_r,Hora_s,TotalPagar_r,Fecha_salida) VALUES 
('2', '2019-05-28', '2', '11:57','12:30','3500','2019-06-16');


Create  view V_Registos as 
select R.Matricula_r,A.marca_a,A.Modelo,A.Color,R.folio,R.fecha_r,R.hora_r,R.hora_s,R.totalpagar_r,R.fecha_salida
From Autos A , Registro R
Where r.matricula_r=a.matricula_a;

