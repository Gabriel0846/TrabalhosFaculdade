-- simples
select * from cliente where cidadeId = (select id from cidade where nomeCidade = 'Bage');

select * from cliente
where cidadeId in (select id from cidade
	where nomeCidade = 'Bage' or nomeCidade = 'Curitiba');
    
select nome, salario
from cliente
where salario < 7000
and exists (select * from cliente where salario > 11000);

-- aby / all
select * from cliente
where id > any (select distinct clienteId from vendas);

select * from cliente
where id > all (select distinct clienteId from vendas);

select cidadeId from cliente
intersect
select id from cidade;

select cidadeId from cliente
inner join cidade
on cidade.id = cliente.cidadeId;