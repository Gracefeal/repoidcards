
update Restaurante set ciudad_r='' where clave_r='1';
update Restaurante set ciudad_r='' where clave_r='2';
update Restaurante set ciudad_r='' where clave_r='3';
update Restaurante set ciudad_r='' where clave_r='4';
update Restaurante set ciudad_r='' where clave_r='5';

update Restaurante set ciudad_r='Veracruz' where clave_r='1';
update Restaurante set ciudad_r='Veracruz' where clave_r='2';
update Restaurante set ciudad_r='Veracruz' where clave_r='3';
update Restaurante set ciudad_r='Veracruz' where clave_r='4';
update Restaurante set ciudad_r='Veracruz' where clave_r='5';

alter table Restaurante alter column Ciudad_r drop  null;

ALTER TABLE Restaurante ALTER COLUMN Ciudad_r varchar(35) null;
ALTER TABLE Restaurante ALTER COLUMN Ciudad_r  varchar(35) DROP not null;

alter table Restaurante alter column  Ciudad_r numeric(5); 
alter table Restaurante add foreign key (Ciudad_r) references Ciudades(codpostal_c);