use aulapratica;

-- mod e div
select mod(4, 2) as 'resto divisão',
mod(5,2) as 'resto divisão',
4 div 2 as 'quociente',
5 div 2 as 'quociente';

-- round, truncate, mod e div
select salario, round(salario), round(salario, 2),
round(salario, 1), truncate(salario,0), truncate(salario,1),
truncate(salario,2) from funcionario;

-- formatacao texto
select nome, upper(nome), lower(nome),
length(nome), ltrim(nome), rtrim(nome),
substring(nome, 5), substring(nome, 1, 3),
dataNascimento, length(dataNascimento),
email, replace(email, '#', '@')
from cliente;

-- funcoes de agregacao
-- count * e count null
select count(*), count(genero) from funcionario;

-- conversao de valores
select cast('2000-01-01' as date),
cast('1000.00' as decimal), cast('20:15' as time);

select curdate(),curdate(),now(),
date(curdate()), date(now());

-- sum salario
select sum(salario) from funcionario;
-- min
select min(salario), min(nascimento) from funcionario;
-- max
select max(salario), max(nascimento) from funcionario;
-- media
select avg(salario) from funcionario;

-- group by contar funcionario depto
select departamento, count(*) from funcionario
group by departamento
order by departamento;

-- having
select departamento, count(*) from funcionario
group by departamento
having count(departamento) > 2;

select departamento, genero, count(*) from funcionario
group by departamento, genero;

-- group by por genero
select genero, avg(salario) from funcionario
group by genero;

-- funcoes referentes ao dia
select curdate(), day(curdate()), dayname(curdate()),
dayofweek(curdate()), dayofyear(curdate()), last_day(curdate());
select month(curdate()), monthname(curdate()), year(curdate());
select curdate(), now(), week(curdate()), weekday(now()), weekday(curdate());
select curdate(), adddate(curdate(), interval 31 day), adddate(curdate(), interval 1 month);
select curdate(), datediff('2022-01-01', curdate()), datediff(curdate(), '2022-01-01');
select curdate(), date_format(curdate(), '%w %m %y'), date_format('2022-01-01 20:15:00', '%h %i %s');

-- funcoes de hora
select curtime(), time(curtime()), hour(curtime()),
	minute(curtime()), second(curtime()), microsecond(curtime());
select addtime('01:00:00.999999', '02:00:00.999998');
select timestamp('2003-12-31'),
	timestamp('2003-12-31 12:00:00', '12:00:09');
select curdate(), curtime(), timestampadd(minute, 30, curdate());
select time_format('20:30:00', '%h %n');

-- subconsultas
select nome, salario from funcionario
where salario = (select max(salario) from funcionario);

select nome, cidadeID
from cliente
where cidadeID =
(select id from cidade where nomeCidade = 'Bagé');

-- usando o IN
select nome, cidadeID from cliente
where cidadeID in (select id from cidade where nomecidade = 'Curitiba' or  nomeCidade = 'Imperatriz');

-- noa curitiba e nao imperatriz
select nome, cidadeID from cliente
where cidadeID not in (select id from cidade where nomecidade = 'Curitiba' or  nomeCidade = 'Imperatriz');

-- exists
-- < 7000 > 11000
select nome, genero, salario from cliente
where salario < 7000
and exists (select * from cliente where salario > 11000);

-- any
-- id cliente > id cliente venda
select id, nome, genero from cliente
where id > any (select distinct clienteId from vendas);

-- all
select id, nome, genero from cliente
where id > all (select distinct clienteId from vendas);

-- subconsulta correlacionada
-- salario > any salario do mesmo genero
select id, nome, genero, salario
from cliente c
where salario > any
(select salario from cliente where genero = c.genero);

-- controle de acesso
-- criando usuario aluno
create user 'aluno'@'localhost' identified by '123';

-- atualizar os privilegios
flush privileges;

-- mostrar os usuarios existentes
select user, Host from mysql.user;

-- mostrando privilegios para o usuario aluno
show grants for aluno@localhost;

revoke all, grant option from aluno@localhost;
flush privileges;
show grants for aluno@localhost;

-- atribuir algumas permissoes
grant select, insert,
delete on aula.* to aluno@localhost;
flush privileges;
show grants for aluno@localhost;
show grants for aluno;

-- alterando os privilegios do usuario aluno
grant all privileges on *.* to aluno@localhost;
flush privileges;

-- testando as permissoes
update funcionario set genero = 'M' where matricula = 7;
select * from funcionario where matricula = 7;

-- retirar a permissao de update
revoke update on aula.* from aluno@localhost;
flush privileges;
show grants for aluno@localhost;

-- tentando alterar funcionario
use aula;
update funcionario
set genero = 'F' where matricula = 9;

-- excluir aluno
drop user aluno@localhost;