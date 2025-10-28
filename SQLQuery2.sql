
Create table recetas (
No_consulta numeric (4),
folio_r numeric (5),
horaexpr_r char(10) constraint horarexpr_nn not null,
sintomas varchar (150) constraint sintomasr_nn not null,
diagnostico_r varchar (250) constraint diagnosticor_nn not null,
indicaciones_r varchar (250) constraint indicacionesr_nn not null,
constraint NoconsultaFolio_pk primary key (No_consulta,folio_R),
constraint Noconsult_fk foreign key (No_consulta) references consulta (No_consultas));