create database db3;
use db3;
create table motorista(
id int not null auto_increment,
nome varchar(45),
fone varchar(45),

constraint pkid primary key(id));

create table cliente(
id int not null auto_increment,
nome varchar(45),
fone varchar(45),
endereco varchar(45),

constraint pkid primary key(id));

create table veiculo(
id int not null auto_increment,
placa varchar(45),
modelo varchar(45),
cor varchar(45),
ano int,
idMotorista int,
constraint pkid primary key(id),
constraint fkidMotorista foreign key (idMotorista) references motorista(id));

create table viagem (
id int not null auto_increment,
dataviagem date,
horarioviagem time,
valor float,
origem varchar(45),
destino varchar(45),
idcliente int not null,
idmotorista int not null,

constraint pkid primary key (id) ,
constraint fkcliente foreign key (idmotorista) references motorista (id),
constraint fkmotorista foreign key (idcliente) references cliente (id));


insert into motorista (id,nome, fone) values (1, 'Pedro Henrique', '329323232-0102');
insert into motorista (id,nome, fone) values (2, 'Harry Potter', '323283732-0110');
insert into motorista (id,nome, fone) values (3, 'Neymar', '32545452-0150');
insert into motorista (id,nome, fone) values (4, 'Lady Gaga', '32983532-4040');
insert into motorista (id,nome, fone) values (5, 'Kraven', '3298532-4955');

select*from motorista;

insert into  cliente (id, nome, fone, endereco) values (1, 'Julha Campos', '32-2020202020', 'Rua de cima');
insert into  cliente (id, nome, fone, endereco) values (2, 'Bianca Silva', '32-9984432', 'Rua da direita');
insert into  cliente (id, nome, fone, endereco) values (3, 'Ana Garcia', '32-9984323', 'Rua da esquerda');
insert into  cliente (id, nome, fone, endereco) values (4, 'Ben Mattos', '32-9983430', 'Rua de Sonhos');
insert into  cliente (id, nome, fone, endereco) values (5, 'Vitor Ryan', '32-9986500', 'Rua das flores');

select*from cliente;

insert into veiculo (id, placa, modelo, cor, ano, idmotorista) values (1, 'PH-1878', 'MB2013', 'Prata', 2013, '4');
insert into veiculo (id, placa, modelo, cor, ano, idmotorista) values (2, 'PH-1295', 'MB2001', 'Vermelho', 2001, '2');
insert into veiculo (id, placa, modelo, cor, ano, idmotorista) values (3, 'PH-5708', 'MB2002', 'Azul', 2002, '3');
insert into veiculo (id, placa, modelo, cor, ano, idmotorista) values (4, 'PH-9329', 'MB1999', 'Preto', 1999, '5');
insert into veiculo (id, placa, modelo, cor, ano, idmotorista) values (5, 'PH-7304', 'MB1992', 'Prata', 1992, '1');


select*from veiculo;

insert into viagem (id, dataviagem, horarioviagem, valor, origem, destino, idcliente, idmotorista) values (1, '2025-06-01', '16:34:36', 540.00, 'Rio de Janeiro', 'Vitória', 1, 2);
insert into viagem (id, dataviagem, horarioviagem, valor, origem, destino, idcliente, idmotorista) values (2, '2025-05-10', '14:31:52', 700.00, 'Rio de Janeiro', 'Santos', 2, 3);
insert into viagem (id, dataviagem, horarioviagem, valor, origem, destino, idcliente, idmotorista) values (3, '2025-01-12', '23:50:45', 3000.00, 'Rio de Janeiro', 'Gramado', 3, 5);
insert into viagem (id, dataviagem, horarioviagem, valor, origem, destino, idcliente, idmotorista) values (4, '2025-07-21', '22:32:11', 1500.00, 'Rio de Janeiro', 'Curitiba', 5, 4);


select*from viagem;

show tables;
