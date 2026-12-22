use aula;
select * from cidade;

select * from cliente
where cidadeid = 1;

select * from cliente
where cidadeid = 1
and salario > 8000;

select * from cliente
where cidadeid = 1
or cidadeid = 3
or cidadeid = 5;

select nome, salario from cliente
where cidadeid = 1
and salario > 8000;

select nome, salario from cliente
where cidadeid in (1, 3, 5);

select nome, salario from cliente
where salario >= 5000
and salario <= 10000;

select nome, salario from cliente
where salario between 5000 and 10000;

select nome, salario from cliente
order by nome;

select nome, salario from cliente
where salario between 5000 and 10000
order by 2;

