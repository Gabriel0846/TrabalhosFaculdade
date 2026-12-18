use aulapratica;

select database();

drop table estado;

show tables;

create table produto (
	id int not null,
    descricao varchar(100),
    preco decimal(8,2)
);

insert into produto (id, descricao, preco)
values (1, 'Smartphone xpto', 1500.99);

select * from produto;

insert into produto values (2, 'notebook i7 4gb ram', 2500);

select * from produto order by preco desc;

drop table produto;

drop database aula;

create table aluno (
	id int,
    nome varchar(100) not null,
    genero char(01),
    nascimento date,
    estadoCivil char(01) check (estadoCivil in ('C', 'S', 'V', 'O')),
    salario decimal(10,2) unsigned default 0,
    email varchar(120) unique
);

insert into aluno values
(1, 'Helena Magalhaes', 'F', '2000-01-01', 'C', 12500.99, 'helena.megalhaes@email.com'),
(2, 'Nicolas Oliveira', 'M', '2002-12-10', 'S', 8500, 'nicolas.oliveira@email.com'),
(3, 'Ana Rosa Silva', 'F', '1996-12-31', 'S', 8500, 'ana.rosa@email.com'),
(4, 'Tales Heitor Souza', 'M', '2000-10-01', 'O', 7689, 'tales.heitor@email.com'),
(5, 'Bia Meireles', 'F', '2002-03-14', 'O', 9450, 'bia.meireles@email.com'),
(6, 'Pedro Filho', 'M', null, 'V', 6800, 'pedro.filho@email.com'),
(7, 'Helena Soares', 'F', '1994-08-10', 'S', 8600, 'helena.soares@email.com');

select * from aluno;

create table estado (
	id int not null primary key auto_increment,
    nome varchar(100) not null
);

insert into estado (id, nome) values (1,'Parana');

insert into estado (nome) values ('Bahia');

select * from estado;

create table cidade (
	id int not null primary key auto_increment,
    nome varchar(100) not null,
    idEstado int,
    constraint fkCidadeEstado foreign key (idEstado) references estado(id)
);

insert into cidade (nome, idEstado) values ('Salvador', 2);
insert into cidade (nome, idEstado) values ('Curitiba', 1);
select * from cidade;

alter table aluno 
add telefone varchar(10);
select * from aluno;

alter table aluno
add ddd int zerofill after email;
select * from aluno;

alter table aluno
change telefone celular varchar(12);

describe alunos;

alter table aluno
modify celular varchar(14);

alter table aluno
rename to alunos;

select * from alunos;

alter table alunos
add constraint pkAluno primary key(id);

alter table alunos
drop primary key;