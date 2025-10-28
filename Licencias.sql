Create table Estados(
No_estados numeric(2) primary key,
Tipo_lic char(3) null);

Alter table Licencias add constraint Tip_ck check(Tipo_lic='A' or Tipo_lic='B' or Tipo_lic='C' or Tipo_lic='D');

alter table Licencias add tipo_ck char(3)
check (tipo_ck in('A','B','C','D'));

Create table Personas(
Rfc_p varchar(13)  primary key,
nombre_p varchar(35)  not null,
apaterno_p varchar(35)  not null,
amaterno_p varchar(35),
nacionalidad_p varchar(35)  not null,
Fnacimiento_p Date  not null,
Sexo_p char(1) null,
tiposangre_p char(5) not null);

alter table Personas add Sexo_ck char(1)
check (Sexo_ck in('F','M'));

Alter table Personas add constraint sexo_ck check(Sexo_p='F' or Sexo_p='M');

Create table D_personas(
Rfc_p varchar(13),
no_licencia numeric(13),
no_veces numeric(4),
costolic_dp numeric(38)  not null,
Tipo_exp char(10) null,
Emision_dp date  not null,
Expira_dp date   not null,
Antiguedad_dp date  not null,
Restricciones_dp varchar(45)  not null,
Alergias_dp varchar(45)  not null,
TelAccid_dp numeric(10)  not null,
DonadorOrg_dp char(2) null,
primary key (Rfc_p,no_veces,no_licencia),
foreign key (Rfc_p) references Personas(Rfc_p),
foreign key (no_licencia) references Licencias(No_licencia));

alter table D_personas add Tip_ck char(10)
check (Tip_ck in('Alta','Canje','Duplicado','Perdida'));

alter table D_personas add don_ck char(2)
check (don_ck in('Si','No'));

Alter table D_personas add constraint Tipo_ck check(Tipo_exp='Alta' or Tipo_exp='Canje' or Tipo_exp='Duplicado' or Tipo_exp='Perdida');

Alter table D_personas add constraint don_ck check(DonadorOrg_dp='Si' or DonadorOrg_dp='No');

