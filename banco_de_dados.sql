SET NAMES utf8mb4;

CREATE DATABASE banco_de_dados;
USE banco_de_dados;

CREATE TABLE professores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE materias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    slug VARCHAR(100) NOT NULL UNIQUE,
    sprite_icon VARCHAR(255) NOT NULL DEFAULT 'Mega_Man_Mugshot.png',
    descricao_introducao TEXT,
    projetos LONGTEXT,
    codigos LONGTEXT,
    fotos LONGTEXT,
    relatorios LONGTEXT,
    aprendizagens LONGTEXT,
    competencias LONGTEXT,
    autoavaliacao LONGTEXT,
    professor_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

	CONSTRAINT fk_materia_professor
		FOREIGN KEY (professor_id)
		REFERENCES professores(id)
		ON DELETE SET NULL
		ON UPDATE CASCADE
) ENGINE=InnoDB;

INSERT INTO professores (nome) VALUES ('Carlos Wilton'), ('Kleber Galvao');