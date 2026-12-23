select nomeFunc as 'Nome do funcionario' from funcionario f
where f.cidadeid = 1;

select * from funcionario limit 3;

select nomeFunc from funcionario
union
select nomeCidade from cidade;

select nomeFuncionario 'Nome do funcionario',
case
	when sexoFunc = 'F' then 'Feminino'
    when sexoFunc = 'M' then 'Masculino'
end as 'Genero'
from funcionario;