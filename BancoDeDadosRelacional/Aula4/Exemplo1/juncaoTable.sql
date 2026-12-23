select * from estado;
select * from cidade;
select * from pergunta;
select * from funcionario;

select nomeCidade, nomeEstado
from cidade
inner join estado
on cidade.estadoId = estado.id;

select nomeCidade, nomeEstado
from cidade, estado
where cidade.estadoId = estado.id;

select nomeCidade, nomeEstado
from cidade
left join estado
on cidade.estadoId = estado.id;

select nomeCidade, nomeEstado
from cidade
right join estado
on cidade.estadoId = estado.id;

select * from cidade;

select * from estado;

-- cross join
select nomeCidade, nomeEstado
from cidade, estado
order by nomeCidade;

-- self join
select nomeFuncionario, gerente.nomeFunc
from funcionario
inner join funcionario gerente
on funcionario.gerente = gerente.matricula;