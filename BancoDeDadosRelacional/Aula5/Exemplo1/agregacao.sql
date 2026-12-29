select count(*), count(genero) from funcionario;

select sum(salario) from funcionario
where departamento = 1;

select min(salario), max(salario) from funcionario;
select min(salario), nome from funcionario;

select avg(salario), nome from funcionario;

select departamento, cargo, sum(salario) from funcionario
group by departamento, cargo;

select departamento, sum(salario) from funcionario
group by departamento
having sum(salario) > 20000;

select departamento, sum(salario) as 'soma dos salarios' from funcionario
group by departamento
having sum(salario) > 20000
order by 2 desc;

select nome, salario from funcionario
where salario = (select min(salario) from funcionario);

select min(dataNacimento) from funcionario;