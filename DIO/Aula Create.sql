CREATE TABLE "DIO- Eng. de Dados e ML".usuarios (
    id INT,
    nome VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    endereco VARCHAR(50) NOT NULL,
    data_nascimento DATE NOT NULL
);

COMMENT ON COLUMN usuarios.nome IS 'Nome do usuário';
COMMENT ON COLUMN usuarios.email IS 'Email do usuário';
COMMENT ON COLUMN usuarios.endereco IS 'Endereço do usuário';
COMMENT ON COLUMN usuarios.data_nascimento IS 'Data de nascimento do usuário';

--------------------------------------------------------------------------------

create table "DIO- Eng. de Dados e ML".destinos(
	id int,
	nome varchar(255) not null unique,
	descricao varchar(255) not null unique
);

comment on column "DIO- Eng. de Dados e ML".destinos.nome is 'Nome do destino';
comment on column "DIO- Eng. de Dados e ML".destinos.descricao is 'Descricao do destino';

-------------------------------------------------------------------------------

create table "DIO- Eng. de Dados e ML".reservas(
	id int,
	id_usuario int,
	id_destino int,
	data date,
	status varchar(255) default 'pendente'
);

comment on column "DIO- Eng. de Dados e ML".reservas.id_usuario is 'Referencia ao ID do usuario que fez a reserva';
comment on column "DIO- Eng. de Dados e ML".reservas.id_destino is 'Referencia ao ID do destino da reserva';
comment on column "DIO- Eng. de Dados e ML".reservas.id_destino is 'Data da reserva';
comment on column "DIO- Eng. de Dados e ML".reservas.id_destino is 'Status da reserva(confirmada, pendente, cancelada, etc.)'