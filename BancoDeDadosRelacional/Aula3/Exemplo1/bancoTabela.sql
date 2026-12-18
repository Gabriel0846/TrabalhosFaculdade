-- comando para mostrar os bds
show databases;
/*
comentario de varias linhas
*/

-- create database aula;
-- use aula;
-- select database();

create table exemplo (
	id int,
    nome varchar(100)
);
insert into exemplo (id, nome) values (1, 'ana');
select * from exemplo;