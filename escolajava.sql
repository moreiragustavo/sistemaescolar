use escolajava;

CREATE TABLE tb_alunos (
    pk_aluno_id INT PRIMARY KEY AUTO_INCREMENT,
    rgm VARCHAR(20) UNIQUE,
    nome VARCHAR(60) NOT NULL,
    cpf CHAR(11) UNIQUE NOT NULL,
    data_nascimento DATE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    endereco VARCHAR(150) NOT NULL,
    municipio VARCHAR(80) NOT NULL,
    uf CHAR(2) NOT NULL,
    celular VARCHAR(15) NOT NULL,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tb_rgm_sequencial (
    ultimo_id INT DEFAULT 0
);

INSERT INTO tb_rgm_sequencial VALUES (0);
INSERT INTO tb_alunos (nome, cpf, data_nascimento, email, endereco, municipio, uf, celular)
VALUES
    ('Gustavo',       '2422424444', '2005-12-20', 'gusta@email.com',     'Rua das Flores, 123',        'São Paulo',       'SP', '(11) 91234-3445');
SELECT * FROM tb_alunos;

DROP TRIGGER IF EXISTS gerar_rgm;

DELIMITER $$

CREATE TRIGGER gerar_rgm
BEFORE INSERT ON tb_alunos
FOR EACH ROW
BEGIN
    DECLARE novo_rgm VARCHAR(20);
    DECLARE existe INT;

    REPEAT
        SET novo_rgm = FLOOR(10000000 + (RAND() * 90000000));
        SELECT COUNT(*) INTO existe FROM tb_alunos WHERE rgm = novo_rgm;
    UNTIL existe = 0 END REPEAT;

    SET NEW.rgm = novo_rgm;
END$$

DELIMITER ;

INSERT INTO tb_alunos (nome, cpf, data_nascimento, email, endereco, municipio, uf, celular)
VALUES
    ('negot',       '325456634', '2006-05-21', 'negot@email.com',     'Rua das Flores, 123',        'São Paulo',       'SP', '(11) 91234-6576');

