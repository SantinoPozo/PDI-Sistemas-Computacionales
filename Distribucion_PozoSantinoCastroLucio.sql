CREATE DATABASE Distribucion;
USE Distribucion;

CREATE TABLE PuestoAvanzada(nombre varchar(50) PRIMARY KEY, coord_latitud int NOT NULL, coord_longitud int NOT NULL, poblacion int NOT NULL);
CREATE TABLE PuestoAvanzada_especialidades(nombre varchar(50) PRIMARY KEY, especialidad varchar(50) PRIMARY KEY, CONSTRAINT fkNombre FOREIGN KEY (nombre) REFERENCES PuestoAvanzada(nombre));
CREATE TABLE Intercambio(id int PRIMARY KEY, fechaHora DATETIME NOT NULL, saleDe varchar(50) NOT NULL, llegaA varchar(50) NOT NULL, CONSTRAINT fkSaleDe FOREIGN KEY (saleDe) REFERENCES PuestoAvanzada(nombre), CONSTRAINT fkLlegaA FOREIGN KEY (llegaA) REFERENCES PuestoAvanzada(nombre));
CREATE TABLE Recurso(nombre varchar(50) PRIMARY KEY, peso int NOT NULL, stock int NOT NULL, categoria varchar(50) NOT NULL);
CREATE TABLE Envio(nroEnvio int PRIMARY KEY, fecha date NOT NULL, peso int NOT NULL, recibe varchar(50), CONSTRAINT fkRecibe FOREIGN KEY (recibe) REFERENCES PuestoAvanzada(nombre));
CREATE TABLE Envio_etiquetas(nroEnvio int PRIMARY KEY, etiquetas varchar(50) PRIMARY KEY, CONSTRAINT fkEnvio FOREIGN KEY (nroEnvio) REFERENCES Envio(nroEnvio));

CREATE TABLE almacena(nom_PuestoAvanzada varchar(50) PRIMARY KEY, nom_Recurso varchar(50) PRIMARY KEY, cantidad int NOT NULL, CONSTRAINT fkNom_PA FOREIGN KEY (nom_PuestoAvanzada) REFERENCES PuestoAvanzada(nombre), CONSTRAINT fkNom_R FOREIGN KEY (nom_Recurso) REFERENCES Recurso(nombre));
CREATE TABLE contiene_I(id_Intercambio int PRIMARY KEY, nom_Recurso varchar(50) PRIMARY KEY, cantinad int NOT NULL, CONSTRAINT fkIdIntercambio FOREIGN KEY (id_Intercambio) REFERENCES Intercambio(id));