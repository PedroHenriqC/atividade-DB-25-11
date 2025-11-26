create database DB2;
use DB2;
create table cliente (
codcli int not null auto_increment unique,
nome varchar(45) not null,
ende varchar(45) not null,
bairro varchar(45) not null,
cid varchar(45) not null,
uf char(2) not null,
tel varchar(45) not null,

constraint pkcodcli primary key (codcli)
);



create table titulo (
codtitulo int not null auto_increment unique,
nome varchar(45) not null,
tipo varchar(45) not null,
locado bit(1),

constraint pkcodtitulo primary key (codtitulo)
);

create table locacoes (
codlocacoes int not null auto_increment unique,
codcli int not null,
codtitulo int not null,
datasaida datetime not null,
dataretorno datetime not null,

constraint pkcodlocacoes primary key (codlocacoes),
constraint fkcodcli foreign key (codcli) references cliente(codcli),
constraint fkcodtitulo foreign key (codtitulo) references titulo(codtitulo)
);

