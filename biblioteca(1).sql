create database biblioteca;

use biblioteca;


create table categoriaObra(
	codigo int primary key auto_increment,
    nome varchar(100) 
);

create table obra(
codigo bigint primary key auto_increment,
isbn varchar(30),
titulo varchar(100),
autores varchar(100),
palavrasChave varchar(100),
dataPublicacao date,
numeroEdicao int,
editora varchar(100), 
numeroPagina int,
categoria int , 
foreign key (categoria) references
 categoriaObra(codigo)
);

create table categoriaLeitor(
	codigo int primary key auto_increment,
    nome varchar(100) ,
    dias int default(7)
);

create table leitor(
	codigo bigint primary key auto_increment,
    documento varchar(30) not null,
	nome varchar(100) not null, 
    endereco varchar(100), 
    cidade varchar(100), 
    estado char(2), 
    telefone varchar(30) not null, 
    email varchar(100) unique, 
    categoria int,
    dataNascimento date,
    foreign key (categoria) 
    references categoriaLeitor(codigo)
);

create table statusCopia(
	codigo int primary key auto_increment,
    nome varchar(100)    
);

create table copia(
	codigo bigint primary key auto_increment,
	obra bigint,
    foreign key(obra) references 
    obra(codigo),
    status int,    
     foreign key (status) references statusCopia(codigo)
    );
    
create table funcionario(
	codigo bigint primary key auto_increment,
	nome varchar(100) not null, 
    endereco varchar(100), 
    cidade varchar(100), 
    estado varchar(2), 
    telefone varchar(30) not null,
    dataNascimento date
);    

create table reserva(
codigo bigint primary key auto_increment,
dataReserva date, 
dataPrevistaRetirada date, 
dataPrevistaDevolucao date, 
leitor bigint, 
obra bigint, 
funcionario bigint,
foreign key (leitor) references 
leitor(codigo),
foreign key (obra) 
references obra(codigo),
foreign key (funcionario) 
references funcionario(codigo)
);    

create table emprestimo(
codigo bigint primary key auto_increment,
dataEmprestimo timestamp, 
dataPrevistaDevolucao timestamp, 
dataDevolucao timestamp, 
multa decimal(18,2) default 0,
obs varchar(400),
leitor bigint, 
copia bigint, 
funcionario bigint,
foreign key (leitor) references leitor(codigo),
foreign key (copia) references copia(codigo),
foreign key (funcionario) references funcionario(codigo)
);    

alter table obra add teste int;

alter table obra drop column teste;

drop table categoriaLeitor;
