use aula;
create table cidade (
	id int primary key,
    nome varchar(100),
    sigla char(03) unique);

insert into cidade (id, nome, sigla)
values (1, 'Curitiba', 'CWB');

select * from cidade;

insert into cidade (id, nome, sigla) values
(2, 'Natal', 'NTA');

select * from cidade;

insert into cidade (id, nome, sigla) values
(3, 'Belem', 'NTA');

create table cliente (
	id int primary key,
    nome varchar(100),
    idCidade int,
    constraint fkclienteCidade foreign key (idcidade)
    references cidade(id) );
    
insert into cliente values (1, 'joao', 1);
insert into cliente values (2, 'jose', 10);
