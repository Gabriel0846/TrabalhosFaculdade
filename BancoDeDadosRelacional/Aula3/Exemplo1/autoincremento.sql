use aula;
create table cidade2 (
	id int primary key auto_increment,
    nome varchar(120) not null,
    cepgeral int unsigned zerofill);

select * from cidade2;

alter table cidade2
add dddd char(05);
describe cidade2;

alter table cidade2
change dddd ddd char(05);

alter table cidade2
modify ddd char(03);

insert into cidade2 (nome, cepgeral, ddd)
values ('salvador', 76599, 045);

select * from cidade2;

insert into cidade2 (nome, cepgeral, ddd)
values ('rio de janeiro', -76599, 999);

insert into cidade2 (nome, cepgeral, ddd)
values ('rio de janeiro', 76599, 999);

alter table cidade2
drop cepgeral;

describe cidade;