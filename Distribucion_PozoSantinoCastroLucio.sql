CREATE DATABASE Distribucion;
USE Distribucion;

CREATE TABLE PuestoAvanzada(
    nombre varchar(50) PRIMARY KEY, 
    coord_latitud int NOT NULL, 
    coord_longitud int NOT NULL, 
    poblacion int NOT NULL);
CREATE TABLE PuestoAvanzada_especialidades(
    nombre varchar(50), 
    especialidad varchar(50), 
    PRIMARY KEY (nombre, especialidad),
    CONSTRAINT fkNombre FOREIGN KEY (nombre) REFERENCES PuestoAvanzada(nombre));
CREATE TABLE Intercambio(id int PRIMARY KEY, 
    fechaHora DATETIME NOT NULL, 
    saleDe varchar(50) NOT NULL, 
    llegaA varchar(50) NOT NULL, 
    CONSTRAINT fkSaleDe FOREIGN KEY (saleDe) REFERENCES PuestoAvanzada(nombre), 
    CONSTRAINT fkLlegaA FOREIGN KEY (llegaA) REFERENCES PuestoAvanzada(nombre));
CREATE TABLE Recurso(
    nombre varchar(50) PRIMARY KEY, 
    peso int NOT NULL, 
    stock int NOT NULL, 
    categoria varchar(50) NOT NULL);
CREATE TABLE Envio(nroEnvio int PRIMARY KEY, 
    fecha date NOT NULL, 
    peso int NOT NULL, 
    recibe varchar(50), 
    CONSTRAINT fkRecibe FOREIGN KEY (recibe) REFERENCES PuestoAvanzada(nombre));
CREATE TABLE Envio_etiquetas(
    nroEnvio int, 
    etiquetas varchar(50), 
    PRIMARY KEY (nroEnvio, etiquetas),
    CONSTRAINT fkEnvio FOREIGN KEY (nroEnvio) REFERENCES Envio(nroEnvio));

CREATE TABLE almacena(
    nom_PuestoAvanzada varchar(50), 
    nom_Recurso varchar(50), 
    cantidad int NOT NULL, 
    PRIMARY KEY (nom_PuestoAvanzada, nom_Recurso),
    CONSTRAINT fkNom_PA FOREIGN KEY (nom_PuestoAvanzada) REFERENCES PuestoAvanzada(nombre), 
    CONSTRAINT fkNom_R FOREIGN KEY (nom_Recurso) REFERENCES Recurso(nombre));
CREATE TABLE contiene_I(id_Intercambio int, 
    nom_Recurso varchar(50), 
    PRIMARY KEY (id_Intercambio, nom_Recurso),
    cantinad int NOT NULL, 
    CONSTRAINT fkIdIntercambio FOREIGN KEY (id_Intercambio) REFERENCES Intercambio(id));
CREATE TABLE contiene_E(nro_Envio int, 
    nom_Recurso varchar(50), 
    cantinad int NOT NULL, 
    PRIMARY KEY (nro_Envio, nom_Recurso),
    CONSTRAINT fkNroEnvio FOREIGN KEY (nro_Envio) REFERENCES Envio(nroEnvio));

select nombre,stock from Recurso where categoria="medicamentos" and stock < 100;
select Envio.nroEnvio, Envio.estado, Envio.peso, PuestoAvanzada.coord_latitud, PuestoAvanzada.coord_longitud from Envio join PuestoAvanzada on Envio.recibe = PuestoAvanzada.nombre where Envio.estado = "pendiente";
select Intercambio.fechaHora, contiene_I.cantidad, Recurso.nombre, Intercambio.saleDe, Intercambio.llegaA from Intercambio join contiene_I on intercambio.id = contiene_I.id_Intercambio join Recurso on contiene_I.nom_Recurso = Recurso.nombre;
select PuestoAvanzada.nombre from PuestoAvanzada join almacena on PuestoAvanzada.nombre = almacena.nom_PuestoAvanzada where almacena.cantidad > avg(almacena.cantidad);
select PuestoAvanzada.nombre, PuestoAvanzada.coord_latitud, PuestoAvanzada.coord_longitud from PuestoAvanzada join Envio on PuestoAvanzada.nombre = Envio.recibe where NOT exists (select * from Envio where fecha >= dateadd(day, -7, getdate()))and (Recurso.categoria = "medicamentos" or Recurso.categoria = "alimentos") order by PuestoAvanzada.poblacion desc;
