Create table Clinica(
id_clinica numeric (5) constraint idclinic_pk primary key,
nombre_c varchar(35) constraint nomb_nn not null,
direccion_c varchar(98) constraint direc_nn not null,
telefono_c numeric(10) constraint telef_nn not null,
codpostal_c numeric(8) constraint codpostal_c not null);

Create table Pacientes (
id_pacientes numeric(8) constraint idpaciente_pk primary key,
nombre_ varchar(35) constraint nombp_nn not null,
apaterno_p varchar(35) constraint apap_nn not null,
amaterno_p varchar(35),
telefono_p numeric(10) constraint telefp_nn not null,
codpostal_p numeric(5) constraint codp_nn not null,
domicilio_p varchar(98) constraint domic_nn not null,
Fnacimiento_p date constraint fnacimient_nn not null);

Create table Odontologos (
id_odontologos numeric(4) constraint idodontolog_pk primary key,
nombre_o varchar(35) constraint nombo_nn not null,
apaterno_o varchar(35) constraint apao_nn not null,
amaterno_o varchar(35),
telefono_o numeric(10) constraint telefo_nn not null,
direccion_o varchar(95) constraint direcco_nn not null,
id_clinica numeric(5),
constraint idclini foreign key (id_clinica) references Clinica(id_clinica));

Create table Servicios(
no_servicios numeric(8) constraint noserv_pk primary key,
nombre_s varchar(35) constraint nombs_nn not null,
descripcion_s varchar(35)constraint desc_nn not null,
costos_s decimal constraint cost_nn not null);

Create table Serv_prestados(
no_consulta numeric(4) constraint noconsult_pk primary key,
fecha date constraint fecha_nn not null,
hora varchar(10) constraint hora_nn not null,
total_pagar decimal constraint totpag_nn not null,
id_pacientes numeric(8),
id_odontologos numeric(4),
constraint idpaciente foreign key (id_pacientes) references Pacientes(id_pacientes),
constraint idodontologo foreign key (id_odontologos) references Odontologos(id_odontologos));

create table Detalle_ServPrest(
no_consultas numeric(4),
no_servicios numeric(8),
cantidad numeric(3) constraint cant_nn not null,
importe decimal constraint imp_nn not null,
constraint DetalleServPrest_pk primary key (no_consultas,no_servicios),
constraint Noconsulta_fk foreign key (no_consultas) references Serv_prestados(no_consulta),
constraint Noservicio_fk foreign key (no_servicios) references Servicios(no_servicios));