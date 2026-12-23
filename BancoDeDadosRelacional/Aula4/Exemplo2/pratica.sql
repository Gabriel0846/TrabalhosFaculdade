use aulapratica;
set SQL_SAFE_UPDATES = 0;

select * from estado;
select * from cidade;
select * from cliente;
select * from funcionario;
select * from pergunta;

update funcionario
set cidadeId = (select id from cidade where nome = 'Imperatriz')
where matricula = 2;

update funcionario 
set nome = 'Joao da Silva',
departamento = 3
where matricula = 2;

insert into cidade (id, nome, idEstado) values (7, 'Londrina', 1);

delete from cliente where id = 5;
delete from cliente where nome = 'Helena Magalhaes';

delete from funcionario
where departamento = 1
and genero = 'M';

delete from cidade where id = 6;

delete from cliente where cidadeId in
(select id from cidade where nome = 'Curitiba');

delete from cliente;

truncate table cliente;

select nome, nascimento from cliente where genero = 'F';

select * from cliente
where salario >= 5000
and salario <=8000;

select * from cidade where uf is not null;

select * from cidade where nome like '%Silva%';
select * from cidade where nome like '%Silva';
select * from cidade where nome like 'Silva%';

select * from cliente where cidadeId in (1, 2, 4);
select * from funcionario where cidadeId = 1 or cidadeId = 2 or cidade = 4;

select * from funcionario where cidadeId between 1 and 4;

select * from funcionario where cidadeId >= 1 and cidadeId <= 4;
select * from funcionario order by nome desc, salario asc;
select * from funcionario order by 3 asc;

select * from funcionario LIMIT 3;

select name,
	case
		when genero = 'M' then 'Masculino'
        when genero = 'F' then 'Feminino'
        ELSE 'Outros'
	end as 'Genero'
from funcionario;

select nome 'Nome do funcionario',
salario as 'Salario atual',
salario * 1.10 as 'Novo salario'
from funcionario;

select nome 'Nome do funcionario', nome 'Nome da ciade'
from funcionario f
inner join cidade c
on f.cidade = c.id;

select nome, nascimento from cliente
union
select nome, nascimento from funcionario;

select nome, nascimento, 'cliente' from cliente
union all
select nome, nascimento, 'funcionario' from funcionario
order by 1;

select nome from cliente order by nome;
select distinct nome from cliente order by nome;

select nome, email from cliente order by nome;
select distinct nome, email from cliente order by nome;

select nome, nome, sigla
from cidade
inner join estado
on cidade.EstadoID = estado.id;

select e.nome, c.nome, sigla
from cidade c, estado e
where c.EstadoID = e.id;

select nome, nome, sigla
from cidade
left join estado
on ciade.EstadoID = estado.id;

select nome, nome, sigla
from cidade
right join estado
on ciade.EstadoID = estado.id;

select nome, nome, sigla
from cidade
full join estado
on cidade.EstadoID = estado.id;

select nome, nome, sigla
from cidade
left join estado
on cidade.EstadoID = estado.id
union
select nome, nome, sigla
from cidade
right join estado
on cidade.EstadoID = estado.id
where cidade.EstadoID is null;

select nome, pergunta
from pergunta
cross join
funcionario;

select funcionaro.nome, gerente.nome as 'gerente'
from funcionario
inner join funcionario as gerente
on funcionario.gerente = gerente.matricula
order by funcionario.nome;

select funcionario. nome, gerente.nome
from funcionario
inner join cidade
on funcionario.cidadeID = cidade.id
inner join estado
on cidade.estadoID = estado.id
where ciade. EstadoID is null
or estado.id is null;