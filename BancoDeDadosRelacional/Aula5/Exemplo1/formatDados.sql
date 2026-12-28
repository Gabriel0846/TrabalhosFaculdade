select * from cliente;

select nome, length(nome), length(dataNascimento) from cliente;

select upper(nome), lower(nome) from cliente;

select ltrim(nome), rtrim(nome) from cliente;

select trim(both from nome), nome from cliente;

select substring(nome, 5) nome from cliente;
select substring(placaveiculo, 1, 3), placaveiculo from cliente;
select substring(placaveiculo, -5), placaveiculo from cliente;

select email, replace(email, '#', '@') from cliente;

select cast('2029-12-31' as date), cast('1000.99' as float);