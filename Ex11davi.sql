create database dbDistribuidora;

use dbDistribuidora;

create table tbbairro(
	BairroId int primary key auto_increment,
    Bairro varchar(200) not null
);

create table tbcidade(
	CidadeId int primary key auto_increment, 
    Cidade varchar(200) not null
);

create table tbestado(
	UfId int primary key auto_increment,
    Uf char(2) not null 
);


create table tbendereco(
	Logadouro varchar (200) not null,
    CEP decimal(8,0) not null primary key,
    BairroId int not null,
    CidadeId int not null,
    UfId int not null,
    constraint fk_tbbairro_tbendereco
    foreign key (BairroId) references tbbairro (BairroId),
    constraint fb_tbcidade_tbendereco
    foreign key (CidadeId) references tbcidade (CidadeId),
	constraint fb_tbestado_tbendereco
    foreign key (UfId) references tbestado (UfId)
); 

create table tbnota_fiscal(
	NF int primary key, 
    TotalNota decimal(8,2) not null,
    DataEmissao date not null
);

create table tbFornecedor(
	Codigo int primary key auto_increment,
    CNPJ decimal(14,0),
    Nome varchar(200) not null,
    Telefone DECIMAL(11,0)
);

create table tbcompra(
	NotaFiscal int primary key, 
    DataCompra Date not null, 
    ValorTotal decimal (8,2) not null,
    QtdTotal int not null,
    Codigo int,
    constraint fk_tbfornecedor_tbcompra
    foreign key (Codigo) references tbfornecedor (Codigo)
);

create table tbproduto(
	CodigoBarras decimal (14,0) primary key,
    Nome varchar (200) not null,
    Valor Decimal (8,2) not null,
    Qtd int 
);

create table tbitemcompra(
	NotaFiscal int,
    CodigoBarras decimal(14,0),
    primary key(NotaFiscal, CodigoBarras),
    ValorItem decimal (8,2) not null,
    Qtd Int not null,
	constraint fk_tbcompra_tbitemcompra
    foreign key (NotaFiscal) references tbcompra (NotaFiscal),
	constraint fk_tbProduto_tbitemcompra
    foreign key (CodigoBarras) references tbproduto(CodigoBarras)
);

CREATE TABLE tbcliente (
    id INT PRIMARY KEY auto_increment,
    NomeCli VARCHAR(200) NOT NULL,
    NumEnd DECIMAL(6,0) NOT NULL,
    CompEnd VARCHAR(50),
    CepCli DECIMAL(8,0),
	constraint fk_tbendereco_tbcliente
    foreign key (CepCli) references tbendereco(CEP)
);

create table tbcliente_pj(
	CNPJ decimal (14,0) primary key,
    IE decimal (11,0),
    Id int,
    constraint fk_tbcliente_tbcliente_pj
    foreign key (Id) references tbcliente(Id)
);

create table tbcliente_pf(
	CPF decimal (11,0) primary key,
    RG decimal (9,0) not null,
    RG_Dig char(1) not null,
    Nasc Date not null,
    id int,
    constraint fk_tbcliente_tbcliente_pf
    foreign key (Id) references tbcliente(Id)
);

create table tbvenda(
	NumeroVenda int primary key,
    DataVenda Date not null,
    TotalVenda decimal (8,2) not null,
    Id_cli int not null,
    NF int,
    constraint fk_tbcliente_tbvenda
    foreign key (Id_cli) references tbcliente(Id),
	constraint fk_tbnota_fiscal_tbvenda
    foreign key (NF) references tbnota_fiscal(NF)
);

create table tbitemvenda(
	NumeroVenda int,
    CodigoBarras decimal(14,0),
    primary key (NumeroVenda, CodigoBarras),
    ValorItem decimal(8,2) not null,
    Qtd int not null,
    constraint fk_tbvenda_tbitemvenda
	foreign key (NumeroVenda) references tbvenda(NumeroVenda),
	constraint fk_tbproduto_tbitemvenda
	foreign key (CodigoBarras) references tbproduto(CodigoBarras)
);

INSERT INTO tbfornecedor(Codigo, Nome, Cnpj, Telefone) VALUES
(1, 'Revenda Chico Loco',     12456789371323, 11934567897),
(2, 'José Faz Tudo S/A',      13456789371323, 11934567898),
(3, 'Vadalto Entregas',       14456789371323, 11934567899),
(4, 'Astrogildo das Estrelas', 15456789371323, 11934567800),
(5, 'Amoroso e Doce',         16456789371323, 11934567801),
(6, 'Marcelo Dedal',          17456789371323, 11934567802),
(7, 'Franciscano Cachaça',    18456789371323, 11934567803),
(8, 'Joãozinho Chupeta',      19456789371323, 11934567804);

select * from tbfornecedor;


delimiter $$
create procedure sp_insert_tbcidade (vCidade varchar(200))
begin
insert into tbCidade (Cidade)
				value(vCidade);
end $$

call sp_insert_tbcidade('Rio de Janeiro');
call sp_insert_tbcidade('São Carlos');
call sp_insert_tbcidade('Campinas'); 
call sp_insert_tbcidade('Franco da Rocha');
call sp_insert_tbcidade('Osasco');
call sp_insert_tbcidade('Pirituba');
call sp_insert_tbcidade('Lapa');
call sp_insert_tbcidade('Ponta Grossa');

select * from tbcidade;


delimiter $$
create procedure sp_insert_tbEstado(vUf varchar(200))
begin
insert into tbEstado (Uf)
				value(vUf);
end $$

call sp_insert_tbEstado('SP');
call sp_insert_tbEstado('RJ');
call sp_insert_tbEstado('RS');

select * from tbestado;

delimiter $$
create procedure sp_insert_tbBairro(vBairro varchar(200))
begin
insert into tbBairro (Bairro)
				value(vBairro);
end $$

call sp_insert_tbBairro('Aclimação');
call sp_insert_tbBairro('Capão Redondo');
call sp_insert_tbBairro('Pirituba');
call sp_insert_tbBairro('Liberdade');

select * from tbbairro;

delimiter $$
create procedure sp_insert_tbProduto(vCodigobarras decimal(14,0), vNome varchar(200), vValor decimal(8,2), vQtd int)
begin
insert into tbProduto(CodigoBarras, Nome, Valor, Qtd)
				value(vCodigobarras, vNome, vValor, vQtd);
end $$

call sp_insert_tbProduto(12345678910111, 'Rei de Papel Mache', 54.61, 120);
call sp_insert_tbProduto(12345678910112, 'Bolinha de Sabão', 100.45, 120);
call sp_insert_tbProduto(12345678910113, 'Carro Bate', 44.00, 120);
call sp_insert_tbProduto(12345678910114, 'Bola Furada', 10.00, 120);
call sp_insert_tbProduto(12345678910115, 'Maçã Laranja', 99.44, 120);
call sp_insert_tbProduto(12345678910116, 'Boneco do Hitler', 124.00, 200);
call sp_insert_tbProduto(12345678910117, 'Farinha de Suruí', 50.00, 200);
call sp_insert_tbProduto(12345678910118, 'Zelador de Cemitério', 24.50, 100);

select * from tbProduto; 

delimiter $$ 
create procedure sp_insert_tbEndereco(vLogadouro varchar(200), vBairro varchar(200), vCidade varchar(200), vUf char(2), vCep decimal(8,0))
begin
	if not exists(SELECT BairroId FROM tbBairro WHERE Bairro = vBairro) THEN
		call sp_insert_tbbairro(vBairro);
    end if;
    if not exists(SELECT CidadeId FROM tbCidade WHERE Cidade = vCidade) THEN
		call sp_insert_tbcidade(vCidade);
	end if;
    if not exists(SELECT UfId FROM tbEstado WHERE Uf = vUf) THEN
		call sp_insert_tbestado(vUf);
	end if;
    insert into tbendereco(Logadouro, BairroId, CidadeId, UFId, CEP) VALUES(vLogadouro, (SELECT BairroId FROM tbBairro WHERE Bairro = vBairro), (SELECT CidadeId FROM tbCidade WHERE Cidade = vCidade), (SELECT UFId FROM tbEstado WHERE UF = vUF), vCEP);
end$$

CALL sp_insert_tbEndereco('Rua da Federal', 'Lapa', 'São Paulo', 'SP', 12345050);
CALL sp_insert_tbEndereco('Av Brasil', 'Lapa', 'Campinas', 'SP', 12345051);
CALL sp_insert_tbEndereco('Rua Liberdade', 'Consolação', 'São Paulo', 'SP', 12345052);
CALL sp_insert_tbEndereco('Av Paulista', 'Penha', 'Rio de Janeiro', 'RJ', 12345053);
CALL sp_insert_tbEndereco('Rua Ximbú', 'Penha', 'Rio de Janeiro', 'RJ', 12345054);
CALL sp_insert_tbEndereco('Rua Piu XI', 'Penha', 'Campinas', 'SP', 12345055);
CALL sp_insert_tbEndereco('Rua Chocolate', 'Aclimação', 'Barra Mansa', 'RJ', 12345056);
CALL sp_insert_tbEndereco('Rua Pão na Chapa', 'Barra Funda', 'Ponta Grossa', 'RS', 12345057);

SELECT tbEndereco.Logadouro, tbBairro.Bairro, tbCidade.Cidade, tbEstado.UF, tbEndereco.CEP FROM tbEndereco
JOIN tbBairro ON tbEndereco.BairroId = tbBairro.BairroId
JOIN tbCidade ON tbEndereco.CidadeId = tbCidade.CidadeId
JOIN tbEstado ON tbEndereco.UFId = tbEstado.UFId;

delimiter $$
create procedure sp_insert_tbcliente(vNomeCli varchar(200), vNumEnd decimal(6,0), vCompEnd varchar(50), vCepCli decimal(8,0))
begin 
	insert into tbCliente(NomeCli, NumEnd, CompEnd, CepCli)
				    values(vNomeCli, vNumEnd, vCompEnd, vCepCli);
end $$

DELIMITER $$
CREATE PROCEDURE sp_insert_clientePF(
vNomeCli VARCHAR(200),
vNumEnd DECIMAL(6,0),
vCompEnd VARCHAR(50),
vLogadouro VARCHAR(200),
vBairro VARCHAR(200),
vCidade VARCHAR(200),
vUf CHAR(2),
vCep DECIMAL(8,0),
vCpf DECIMAL(11,0),
vRg DECIMAL(9,0),
vRg_Dig CHAR(1),
vNasc DATE
)
BEGIN
	IF NOT EXISTS (SELECT CEP FROM tbEndereco WHERE CEP = vCep) THEN
        CALL sp_insert_tbEndereco(vLogadouro, vBairro, vCidade, vUf, vCep);
    END IF;
	CALL sp_insert_tbcliente(vNomeCli, vNumEnd, vCompEnd, vCep); 
	insert into tbCliente_pf (CPF, RG, RG_Dig, Nasc, id)
				values(vCpf, vRg, vRg_Dig, vNasc, LAST_INSERT_ID()); -- LAST_INSERT_ID() pega o último id inserido na base de dados
end $$ 
    
CALL sp_insert_clientePF('Pimpão', 325, NULL,'Av Brasil', 'Lapa', 'Campinas', 'SP', 12345051, 12345678911, 12345678, '0', STR_TO_DATE('12/10/2000','%d/%m/%Y'));

CALL sp_insert_clientePF('Disney Chaplin', 89, 'Ap. 12', 'Av Paulista', 'Penha', 'Rio de Janeiro', 'RJ', 12345053, 12345678912, 12345679, '0', STR_TO_DATE('21/11/2001','%d/%m/%Y'));

CALL sp_insert_clientePF('Marciano', 744, NULL, 'Rua Ximbú', 'Penha', 'Rio de Janeiro', 'RJ', 12345054, 12345678913, 12345680, '0', STR_TO_DATE('01/06/2001','%d/%m/%Y'));

CALL sp_insert_clientePF('Lança Perfume', 128, NULL, 'Rua Veia', 'Jardim Santa Isabel', 'Cuiabá', 'MT', 12345059, 12345678914, 12345681, 'X', STR_TO_DATE('05/04/2004','%d/%m/%Y'));

CALL sp_insert_clientePF('Remédio Amargo', 2585, NULL, 'Av Nova', 'Jardim Santa Isabel', 'Cuiabá', 'MT', 12345058, 12345678915, 12345682, '0', STR_TO_DATE('15/07/2002','%d/%m/%Y'));

SELECT tbCliente.Id, tbCliente.NomeCli, tbCliente.NumEnd, tbCliente.CompEnd, tbEndereco.CEP, tbCliente_PF.CPF, tbCliente_PF.RG, tbCliente_PF.RG_Dig, tbCliente_PF.Nasc, tbEndereco.Logadouro, tbBairro.Bairro, tbCidade.Cidade, tbEstado.UF
FROM tbCliente
JOIN tbCliente_PF ON tbCliente.Id = tbCliente_PF.Id
JOIN tbEndereco ON tbCliente.CepCli = tbEndereco.CEP
JOIN tbBairro ON tbEndereco.BairroId = tbBairro.BairroId
JOIN tbCidade ON tbEndereco.CidadeId = tbCidade.CidadeId
JOIN tbEstado ON tbEndereco.UFId = tbEstado.UfId
order by tbCliente.Id;

DELIMITER $$
CREATE PROCEDURE sp_insert_clientePJ(
vNomeCli VARCHAR(200),
vCnpj decimal (14, 0),
vIe decimal (11, 0),
vCep DECIMAL(8,0),
vLogadouro VARCHAR(200),
vNumEnd DECIMAL(6,0),
vCompEnd VARCHAR(50),
vBairro VARCHAR(200),
vCidade VARCHAR(200),
vUf CHAR(2)
)
BEGIN
	IF NOT EXISTS (SELECT CEP FROM tbEndereco WHERE CEP = vCep) THEN
        CALL sp_insert_tbEndereco(vLogadouro, vBairro, vCidade, vUf, vCep);
    END IF;
	CALL sp_insert_tbcliente(vNomeCli, vNumEnd, vCompEnd, vCep); 
	insert into tbCliente_pj(Cnpj, Ie, id)
				values(vCnpj, vIE, LAST_INSERT_ID()); -- LAST_INSERT_ID() pega o último id inserido na base de dados
end $$ 

CALL sp_insert_clientePJ('Paganada', 12345678912345, 98765432198, 12345051, 'Av Brasil', 159, NULL, 'Lapa', 'Campinas', 'SP');

CALL sp_insert_clientePJ('Caloteando', 12345678912346, 98765432199, 12345053, 'Av Paulista', 69, NULL, 'Penha', 'Rio de Janeiro', 'RJ');

CALL sp_insert_clientePJ('Semgrana', 12345678912347, 98765432100, 12345060, 'Rua dos Amores', 189, NULL, 'Sei Lá', 'Recife', 'PE');

CALL sp_insert_clientePJ('Cemreais', 12345678912348, 98765432101, 12345060, 'Rua dos Amores', 5024, 'Sala 23', 'Sei Lá', 'Recife', 'PE');

CALL sp_insert_clientePJ('Durango', 12345678912349, 98765432102, 12345060, 'Rua dos Amores', 1254, NULL, 'Sei Lá', 'Recife', 'PE');

SELECT tbCliente.Id, tbCliente.NomeCli, tbCliente_pj.CNPJ, tbCliente_pj.IE, tbEndereco.CEP, tbEndereco.Logadouro, tbCliente.NumEnd, tbCliente.CompEnd, tbBairro.Bairro, tbCidade.Cidade, tbEstado.UF
FROM tbCliente
JOIN tbCliente_pj ON tbCliente.Id = tbCliente_pj.Id
JOIN tbEndereco ON tbCliente.CepCli = tbEndereco.CEP
JOIN tbBairro ON tbEndereco.BairroId = tbBairro.BairroId
JOIN tbCidade ON tbEndereco.CidadeId = tbCidade.CidadeId
JOIN tbEstado ON tbEndereco.UfId = tbEstado.UfId
ORDER BY tbCliente.Id;

-- EXERCICIO 9


DELIMITER $$
CREATE PROCEDURE sp_insert_compra(vNF int , vNome varchar(200), vDataCompra varchar(10), vCodBarras decimal(14,0), vValorItem decimal(8,2), vQtd int, vQtdTotal int, vValorTotal decimal(8,2))
BEGIN
	--  verifica se o codigo e o produto já foram cadastrados
	IF EXISTS(SELECT Codigo FROM tbFornecedor Where nome = vNome) AND (select CodigoBarras from tbProduto WHERE CodigoBarras = vCodBarras) THEN
		-- Verifica se o registro já existe o registro na nf
		IF NOT EXISTS(SELECT NotaFiscal from tbCompra Where NotaFiscal = vNF) THEN
			INSERT INTO tbCompra VALUES (vNF, STR_TO_DATE(vDataCompra, '%d/%m/%Y'), vValorTotal, vQtdTotal, (select Codigo from tbfornecedor WHERE Nome = vNome));
		END IF;
        -- Verifica se existe o registro no itemCompra(como já foi verificado se existe o registro da compra )
        IF NOT EXISTS(SELECT CodigoBarras from tbitemcompra Where CodigoBarras = vCodBarras and NotaFiscal = vNF) THEN
			INSERT INTO tbItemCompra VALUES (vNF, vCodBarras, vValorItem, vQtd);
        END IF;
    END IF;
END $$

CALL sp_insert_Compra(8459, 'Amoroso e Doce', '01/05/2018', 12345678910111, 22.22, 200, 700, 21944.00);
CALL sp_insert_Compra(2482, 'Revenda Chico Loco', '22/04/2020', 12345678910112, 40.50, 180, 180, 7290.00);
CALL sp_insert_Compra(21563, 'Marcelo Dedal', '12/07/2020', 12345678910113, 3.00, 300, 300, 900.00);
CALL sp_insert_Compra(8459, 'Amoroso e Doce', '01/05/2018', 12345678910114, 35.00, 500, 700, 21944.00);
CALL sp_insert_Compra(156354, 'Revenda Chico Loco', '23/11/2021', 12345678910115, 54.00, 350, 350, 18900.00);

select tbCompra.NotaFiscal, tbFornecedor.Nome AS Fornecedor, DATE_FORMAT(tbCompra.DataCompra, '%d/%m/%Y') AS DataCompra, tbItemCompra.CodigoBarras, tbItemCompra.ValorItem, tbItemCompra.Qtd, tbCompra.QtdTotal, tbCompra.ValorTotal FROM tbCompra
INNER JOIN tbFornecedor ON tbCompra.Codigo	= tbFornecedor.Codigo
INNER JOIN tbItemCompra ON tbCompra.NotaFiscal = tbItemCompra.NotaFiscal
ORDER BY tbItemCompra.CodigoBarras;

-- EXERCICIO 10
DESCRIBE tbVenda;
DESCRIBE tbitemVenda;
DESCRIBE tbCliente;
DESCRIBE tbProduto;
DELIMITER $$
CREATE PROCEDURE sp_insert_venda(vNumeroVenda int, vNomeCli varchar(200), vCodigoBarras decimal(14,0), vQtd int, vTotalVenda decimal(8,2))
BEGIN
	IF EXISTS(SELECT id FROM tbCliente Where NomeCli = vNomeCli ) AND (SELECT CodigoBarras FROM tbProduto WHERE CodigoBarras = vCodigoBarras) THEN
		IF NOT EXISTS(SELECT NumeroVenda FROM tbVenda WHERE NumeroVenda = vNumeroVenda) THEN
			INSERT INTO tbVenda(NumeroVenda, DataVenda, id_Cli, totalVenda) 
            VALUES (vNumeroVenda, current_date(), (SELECT id from tbCliente WHERE NomeCli = vNomeCli), vTotalVenda);
        END IF;
        IF NOT EXISTS(SELECT CodigoBarras FROM tbItemVenda WHERE CodigoBarras = vCodigoBarras AND NumeroVenda = vNumeroVenda) THEN
			INSERT INTO tbItemVenda(NumeroVenda, CodigoBarras, ValorItem, Qtd) VALUES (vNumeroVenda, vCodigoBarras, (SELECT Valor FROM tbProduto WHERE CodigoBarras = vCodigoBarras), vQtd);
        END IF;
	END IF;
END $$

call sp_insert_venda(1, 'Pimpão', 12345678910111, 1, 54.61);
call sp_insert_venda(2, 'Lança Perfume', 12345678910112, 2, 200.90);
CALL sp_insert_venda(3, 'Pimpão', 12345678910113, 1, 44.0);

SELECT tbVenda.NumeroVenda, tbCliente.NomeCli, tbVenda.DataVenda, tbItemVenda.CodigoBarras, tbProduto.Valor, tbItemVenda.Qtd, tbVenda.TotalVenda FROM tbVenda
INNER JOIN tbCliente ON tbVenda.id_Cli = tbCliente.id
INNER JOIN tbItemVenda ON tbVenda.NumeroVenda = tbItemVenda.NumeroVenda
INNER JOIN tbProduto ON tbItemVenda.CodigoBarras = tbProduto.CodigoBarras;
-- EX 11
DELIMITER $$
CREATE PROCEDURE sp_insert_nf(vNF int, vCliente varchar(200))
BEGIN
	IF EXISTS(SELECT NumeroVenda FROM tbVenda WHERE id_cli = (SELECT id FROM tbCliente WHERE NomeCli = vCliente)) THEN
		 INSERT INTO tbNota_Fiscal(NF, TotalNota, DataEmissao) VALUES (vNF, (SELECT SUM(totalVenda) FROM tbVenda WHERE id_cli = (SELECT id FROM tbCliente WHERE NomeCli = vCliente)), current_date());
         
         UPDATE tbVenda SET NF = vNF WHERE id_cli = (SELECT id FROM tbCliente WHERE NomeCli = vCliente);
    END IF;
END $$

CALL sp_insert_nf(359, 'Pimpão');
CALL sp_insert_nf('360', 'Lança Perfume');

SELECT tbNota_fiscal.NF, tbCliente.NomeCli ,DATE_FORMAT(tbNota_fiscal.DataEmissao, '%d/%m/%Y') AS DataEmissao ,tbNota_Fiscal.TotalNota FROM tbNota_Fiscal
INNER JOIN tbVenda on tbNota_Fiscal.nf = tbVenda.nf
INNER JOIN tbCliente on tbVenda.id_cli = tbcliente.id
GROUP BY tbNota_Fiscal.NF, tbCliente.NomeCli, tbNota_Fiscal.DataEmissao, tbNota_Fiscal.TotalNota;

-- EX 12

call sp_insert_tbProduto(12345678910130, 'Camiseta de Poliéster', 35.61, 100);
call sp_insert_tbProduto(12345678910131, 'Blusa Frio Moletom', 200.00, 100);
call sp_insert_tbProduto(12345678910132, 'Vestido Decote Redondo', 144.00, 50);

-- EX 13

DELIMITER $$
CREATE PROCEDURE sp_delete_produto(vCodigoBarras decimal (14,0))
BEGIN
	DELETE FROM tbProduto WHERE vCodigoBarras = CodigoBarras;
END $$

CALL sp_delete_Produto(12345678910116);
CALL sp_delete_Produto(12345678910117);


