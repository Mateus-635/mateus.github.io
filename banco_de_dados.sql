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
    projetos LONGTEXT,
    codigos LONGTEXT,
    fotos LONGTEXT,
    relatorios LONGTEXT,
    aprendizagens LONGTEXT,
    competencias LONGTEXT,
    autoavaliacao LONGTEXT,
    -- Campos das áreas de formação geral (Linguagens, Humanas, Natureza, Matemática)
    fundamentos_teoricos LONGTEXT,
    participacao_sala_aula LONGTEXT,
    reflexao_critica LONGTEXT,
    conexoes_interdisciplinares LONGTEXT,
    aprendizados_vida LONGTEXT,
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

-- Fundamentos de Back-end e Lógica de Programação
INSERT INTO materias (nome, slug, projetos, codigos, fotos, relatorios, aprendizagens, competencias, autoavaliacao, professor_id)
VALUES (
  'FUNDAMENTOS DE BACK-END E LÓGICA DE PROGRAMAÇÃO',
  'logica-backend',
  '- Simuladores e calculadoras em HTML/CSS/JS: caixa eletrônico, peso ideal, altura x peso, cargo/função, fuso horário, raiz quadrada.
- Listas de compras segmentadas por tipo de estabelecimento: farmácia, lan house e supermercado.
- Simuladores diversos: rendimento mensal, troca de valores, radar de velocidade, par ou ímpar.
- Mini-sistema de consultório odontológico e jogo "descobrir número".
- Desafios de lógica: número perfeito, fábrica de estrelas, repetição de frutas, criação de chinchilas, verificação de números primos e cálculo de conta do mês.
- APIs simples com servidor HTTP nativo do Node.js: cafeteria (cardápio e status) e pedidos (CRUD sobre arquivo JSON, em duas versões/dias de evolução).
- Gerenciador de tarefas via linha de comando, persistido em arquivo JSON (listar, listar concluídas, adicionar).
- Prova prática de ordenação de três números em ordem crescente e decrescente.',
  '- Scripts JavaScript puro manipulando o DOM (getElementById, addEventListener) nos exercícios de simuladores.
- Servidores HTTP nativos em Node.js (módulos http e fs/promises), com roteamento manual por URL e método (GET/POST/PUT) sobre arquivos JSON.
- Exercícios de operadores condicionais e lógicos (==, ===, &&, ||, !) e funções nativas de array (find, filter).
- Exercícios de funções: declaração tradicional, arrow function, parâmetros padrão e validação de tipos (typeof).
- Manipulação de arquivos JSON com fs/promises para CRUD de tarefas (aula07-NodeJS-FS).',
  '["cod_back_1.png", "cod_back_2.png", "cod_back_3.png", "cod_back_4.png", "cod_back_5.png", "cod_back_6.png", "cod_back_7.png", "cod_back_8.png", "cod_back_9.png", 
  "cod_back_10.png", "cod_back_11.png", "cod_back_12.png", "cod_back_13.png", "cod_back_14.png", "cod_back_15.png", "cod_back_16.png", "cod_back_17.png",
  "cod_back_18.png", "cod_back_19.png", "cod_back_20.png", "cod_back_21.png", "cod_back_22.png", "cod_back_23.png", "cod_back_24.png", "cod_back_25.png"]',
  'Objetivo: Registrar a evolução da lógica de programação em JavaScript e a primeira aproximação ao back-end com Node.js: partindo de condicionais e funções simples, passando por pequenos programas que manipulam a página (DOM) e chegando a servidores HTTP que gravam dados em arquivos JSON.

Ferramentas e contexto: JavaScript no navegador e no Node.js, HTML/CSS para as telas dos exercícios e os módulos nativos http e fs/promises. A pasta cod_back reúne 92 arquivos (47 de JavaScript, 27 de HTML e 17 de JSON) em 17 pastas: aulas numeradas, atividades, desafios, reforço, sábado letivo, atividade de revisão de API REST e prova prática.

Desenvolvimento:
- Lógica no navegador: simuladores e calculadoras (caixa eletrônico, peso ideal, altura x peso, fuso horário, raiz quadrada, par ou ímpar, radar de velocidade), listas de compras e desafios (número perfeito, números primos, fábrica de estrelas, conta do mês).
- Servidor HTTP de pedidos (assuntos-08_FS-HTTP/dia02 e atividadeDeRevisao-API_REST): roteamento manual comparando req.url e req.method, com GET, POST, PUT e DELETE em /pedidos, lendo e gravando o arquivo pedidos.json.
- Servidor de reforço (reforco/dia02): GET e POST em /alunos e PUT em /notas, com persistência em escola.json.
- Gerenciador de tarefas em Node.js (aula07-NodeJS-FS): listar, listar concluídas e adicionar, persistindo em JSON com fs/promises.
- Prova prática: ordenação de três números, com opções de ordem crescente, ordem decrescente e maior entre dois números.',
  '- Estruturas condicionais (if/else) e diferença entre comparação solta (==) e estrita (===).
- Funções: parâmetros, valores padrão e validação de tipos de entrada.
- Manipulação básica do DOM e eventos de clique em formulários HTML.
- Fundamentos do módulo http nativo do Node.js e do sistema de arquivos (fs/promises) sem uso de frameworks.
- Diferença entre roteamento manual por URL/método e o uso de um framework como o Express.',
  '- Raciocínio lógico e decomposição de problemas em etapas.
- JavaScript ES6+: arrow functions, template strings, desestruturação.
- Node.js básico: criação de servidores HTTP sem frameworks.
- Uso de arquivos JSON como armazenamento de dados simples.',
  'Esta matéria foi a base de tudo o que veio depois, comecei com condicionais e funções simples, passei a manipular a página com JavaScript e terminei montando servidores HTTP que leem e gravam arquivos JSON. Nos exercícios feitos ao longo das aulas consegui entregar páginas como os servidores de pedidos com GET, POST, PUT e DELETE. A prova prática foi onde eu tive mais dificuldade, junto com a memorização do conteúdo.',
  1
) AS novo_registro
ON DUPLICATE KEY UPDATE
  nome = novo_registro.nome,
  projetos = novo_registro.projetos,
  codigos = novo_registro.codigos,
  fotos = novo_registro.fotos,
  relatorios = novo_registro.relatorios,
  aprendizagens = novo_registro.aprendizagens,
  competencias = novo_registro.competencias,
  autoavaliacao = novo_registro.autoavaliacao,
  professor_id = novo_registro.professor_id;

-- Banco de Dados
INSERT INTO materias (nome, slug, projetos, codigos, fotos, relatorios, aprendizagens, competencias, autoavaliacao, professor_id)
VALUES (
  'BANCO DE DADOS',
  'banco-de-dados',
  '- Modelagem e consultas para uma loja genérica (produtos, clientes, pedidos, vendas).
- Sistema de gestão de biblioteca (livros, empréstimos, categorias, autores).
- Base de dados de funcionários/empresa, incluindo constraint de salário mínimo (CHECK) e campos de auditoria (created_at/updated_at).
- Modelagem de aplicativo de delivery (usuários, restaurantes, produtos, pedidos, entregadores), inspirada em um app real de entregas.
- Bases de academia e de loja de roupas para prática de constraints e relacionamentos.',
  '- Scripts DDL: 15 comandos CREATE DATABASE e 57 CREATE TABLE ao longo da pasta.
- 48 comandos ALTER TABLE (adicionar, remover, renomear e modificar colunas com MODIFY/CHANGE COLUMN).
- 65 comandos INSERT INTO povoando as tabelas com dados de exemplo.
- 125 comandos SELECT, incluindo 24 JOINs (INNER/LEFT/RIGHT), 13 agrupamentos GROUP BY com 2 HAVING, funções de agregação (COUNT, SUM, AVG, MAX, MIN) e 18 usos de LIMIT.
- 33 chaves estrangeiras (FOREIGN KEY), 11 UNIQUE e 3 CHECK constraints aplicadas às tabelas.',
  '["banco_1.png", "banco_1.5.png", "banco_2.png", "banco_2.1.png", "banco_2.5.png", "banco_3.png", "banco_3.1.png", "banco_3.5.png", "banco_4.png", "banco_4.5.png", 
  "banco_5.png", "banco_5.5.png", "banco_6.png", "banco_7.png", "banco_7.5.png", "banco_8.png", "banco_8.5.png", "banco_9.png", "banco_9.5.png", "banco_10.png", 
  "banco_10.1.png", "banco_10.5.png", "banco_11.png", "banco_11.1.png", "banco_11.5.png", "banco_12.png", "banco_12.1.png", "banco_12.5.png", "banco_12.7.png", 
  "banco_13.png", "banco_13.1.png", "banco_13.5.png", "banco_14.png", "banco_14.1.png", "banco_14.5.png", "banco_15.png", "banco_15.5.png"]',
  'Objetivo: Documentar a modelagem relacional e o uso da linguagem SQL (DDL, DML e consultas) em MySQL, desde a criação de tabelas simples até consultas com junções e agregações.

Desenvolvimento:
- Modelagem de bases para loja, biblioteca, academia, delivery (inspirada em aplicativo de entregas) e funcionários/empresa, com chaves primárias auto incrementais e chaves estrangeiras (33 ocorrências de FOREIGN KEY).
- Evolução de esquema com ALTER TABLE (48 ocorrências): adicionar, remover, renomear e modificar colunas e tabelas.
- Restrições de integridade: NOT NULL, UNIQUE (11), CHECK (3) e DEFAULT — por exemplo, uma restrição de salário mínimo na base de funcionários.
- Consultas: 125 ocorrências de SELECT, com INNER/LEFT/RIGHT JOIN (24), GROUP BY (13), HAVING (2), ORDER BY, LIMIT (18), filtros BETWEEN/LIKE/IN e funções de agregação (COUNT, SUM, AVG, MIN e MAX).
- População de dados com INSERT INTO (65) e script de revisão com operações de CRUD.',
  '- Diferença entre DDL (estrutura) e DML (dados) em SQL.
- Constraints de integridade: NOT NULL, UNIQUE, PRIMARY KEY, FOREIGN KEY, CHECK, DEFAULT e AUTO_INCREMENT.
- Alteração de esquemas já existentes com ALTER TABLE (adicionar, remover, renomear, modificar colunas e tabelas).
- Junções entre tabelas (INNER/LEFT/RIGHT JOIN) e agregações (GROUP BY, HAVING, funções agregadas).
- Operadores de filtro (BETWEEN, LIKE, IN) e ordenação de resultados (ORDER BY).',
  '- SQL (dialeto MySQL) para definição e manipulação de dados.
- Modelagem relacional e normalização básica de tabelas.
- Escrita de consultas com múltiplas tabelas e agregações.',
  'Comecei com CREATE TABLE e INSERT, avancei para ALTER TABLE e restrições (chave estrangeira, UNIQUE e CHECK) e cheguei a consultas com junções, agrupamentos e funções de agregação. Os comentários espalhados nas tarefas explicaram bem como cada coluna funciona

A dificuldade, mais uma vez, foi a memorização e a prova prática foi mais ou menos. SQL exige lembrar a sintaxe exata e a ordem das cláusulas, e é justamente isso que mais pesou para mim, eu entendia o conceito de relacionar tabelas, mas digitar comandos longos, com várias junções e agrupamentos, depende de um treino que não fiz.',
  1
) AS novo_registro
ON DUPLICATE KEY UPDATE
  nome = novo_registro.nome,
  projetos = novo_registro.projetos,
  codigos = novo_registro.codigos,
  fotos = novo_registro.fotos,
  relatorios = novo_registro.relatorios,
  aprendizagens = novo_registro.aprendizagens,
  competencias = novo_registro.competencias,
  autoavaliacao = novo_registro.autoavaliacao,
  professor_id = novo_registro.professor_id;

-- Desenvolvimento de API
INSERT INTO materias (nome, slug, projetos, codigos, fotos, relatorios, aprendizagens, competencias, autoavaliacao, professor_id)
VALUES (
  'DESENVOLVIMENTO DE API',
  'desenvolvimento-api',
  '- API CRUD básica de tarefas (Task), com Express + Sequelize + SQLite.
- API de livros e autores em arquitetura MVC (Express + Sequelize + MySQL), com relacionamento N:M via tabela associativa livro_autor.
- API de usuários e publicações com autenticação por JWT e senhas protegidas com bcrypt — inclui suíte de testes de integração (subpasta "teste de backend").
- Exercícios isolados de teste unitário: calculadora (soma/subtração/multiplicação/divisão) e asserções sobre um objeto de usuário/pessoa.',
  '- Modelos Sequelize (Task, Livros, Autor, Usuario, Publicacao) com validações declarativas (notEmpty, len, isEmail, isInt).
- Camada MVC completa: rotas, controllers e models separados por responsabilidade (livrosRouter, livroContollers, autoresModel).
- Middleware de autenticação JWT (verifyToken) tratando token ausente, expirado ou inválido com mensagens específicas.
- Utilitários de autenticação: createUserToken, getToken, getUserByToken e tratamento centralizado de erros (errorHandle).
- Testes automatizados com Vitest e Supertest cobrindo cadastro, login, CRUD de publicações e regras de autorização por dono do recurso.',
  '["dev_api_1.png", "dev_api_2.png", "dev_api_3.png", "dev_api_4.png", "dev_api_5.png", "dev_api_6.png", "dev_api_7.png", "dev_api_8.png", "dev_api_9.png",
  "dev_api_10.png", "dev_api_11.png", "dev_api_12.png", "dev_api_13.png", "dev_api_14.png", "dev_api_15.png", "dev_api_16.png", "dev_api_17.png"]',
  'Objetivo: Construir APIs REST com Node.js, Express e Sequelize, aplicando a arquitetura MVC, relacionamentos entre entidades, autenticação com JWT e testes automatizados.

Ferramentas e contexto: A matéria cobre o ciclo completo de uma API: modelagem, rotas, camadas, autenticação e testes. Teve uso de Express, Sequelize (SQLite no CRUD básico e MySQL nos demais projetos), JWT, bcrypt, Vitest e Supertest. No total três APIs e três conjuntos de testes.

Desenvolvimento:
- api-crud-basico: CRUD de tarefas (modelo Task com título obrigatório, descrição opcional e campo concluída com valor padrão falso), com rotas POST e GET em /tasks e GET, PUT e DELETE em /tasks/:id.
- api_03_livros_MVC: livros e autores em MVC (config, models, controllers e routes), com relação N:M pela tabela associativa livro_autor. Rotas: GET e POST em /livros, vínculo de autor ao livro por GET /livros/:livroId/autores/:autorId, e GET, GET por id e POST em /autores.
- teste de backend/02-usuarios: API de usuários e publicações com login por JWT, middleware verifyToken e utilitários de token e de tratamento de erro. A leitura e o cadastro de usuário são públicos; editar/excluir usuário e criar, editar e excluir publicações exigem token.
- Suítes de teste: 01-assertivas (15 testes: calculadora e asserções sobre um objeto usuário), aula2 (16 testes sobre um objeto pessoa) e 02-usuarios (40 testes: 3 de autenticação, 21 de usuários e 16 de publicações).',
  '- Arquitetura MVC (Model-View-Controller) aplicada a uma API REST.
- ORM com Sequelize: definição de modelos, validações e associações 1:N e N:M (belongsToMany / through).
- Autenticação com JSON Web Token (JWT) e hashing de senha com bcrypt.
- Testes automatizados de API com Vitest (unitários) e Supertest (integração HTTP).',
  '- Node.js, Express e Sequelize (ORM).
- Modelagem de autenticação e autorização (verificação de dono do recurso).
- Escrita de testes automatizados de unidade e integração.',
  'Foi a matéria em que mais teve atividades diferentes: um CRUD básico com SQLite, uma API de livros e autores em MVC com relacionamento N:M, uma API de usuários e publicações com login por JWT e três conjuntos de testes automatizados. Consegui montar a estrutura em camadas (rotas, controllers e models), e a suíte de 40 testes da API de usuários, mas entender a ideia foi mais fácil do que lembrar a sintaxe exata do Sequelize e dos testes (describe, it, expect e Supertest) e fechar todos os detalhes, tanto que várias páginas ficaram incompletas ou com erro.',
  1
) AS novo_registro
ON DUPLICATE KEY UPDATE
  nome = novo_registro.nome,
  projetos = novo_registro.projetos,
  codigos = novo_registro.codigos,
  fotos = novo_registro.fotos,
  relatorios = novo_registro.relatorios,
  aprendizagens = novo_registro.aprendizagens,
  competencias = novo_registro.competencias,
  autoavaliacao = novo_registro.autoavaliacao,
  professor_id = novo_registro.professor_id;

-- Revisão de Back-end
INSERT INTO materias (nome, slug, projetos, codigos, fotos, relatorios, aprendizagens, competencias, autoavaliacao, professor_id)
VALUES (
  'REVISÃO DE BACK-END',
  'revisao-backend',
  '- API REST "Time e Jogador": gestão de times de futebol e seus jogadores, com relacionamento 1:N (um time possui vários jogadores).',
  '- Modelos Sequelize timeTabela e jogadorTabela, usando UUID como chave primária e ENUM para o status do jogador (titular/reserva).
- Servidor Express com rotas /times e /jogadores: listagem, busca por id, criação, atualização e remoção (GET, POST, PUT, DELETE).
- Arquivo de revisão (teste.js) reaproveitando o exercício de pedidos com Express + fs/promises, adaptado do módulo de fundamentos de back-end.',
  '["rev_backend_1.png", "rev_backend_2.png", "rev_backend_3.png", "rev_backend_4.png", "rev_backend_5.png"]',
  'Objetivo: Revisar em um novo domínio, o conteúdo de back-end: API REST com Express e Sequelize e relacionamento 1:N entre times e jogadores. Utilizando Node.js, Express, Sequelize e MySQL, com chaves primárias do tipo UUID. Também traz a atividade de revisão de API REST (servidor de pedidos com http e fs/promises).

Desenvolvimento:
- Modelos: time (chave UUID v4 e nome obrigatório) e jogador (UUID, nome de até 100 caracteres obrigatório, posição, status com valores titular/reserva e padrão titular, time_id obrigatório como chave estrangeira e datas de criação e atualização).
- Rotas de times: GET, GET por id, POST, PUT e DELETE em /times.
- Rotas de jogadores: GET, GET por id, POST (com validações que respondem 400 para nome ou posição ausentes, status inválido e time_id ausente), PATCH, PUT e DELETE em /jogadores.
- Anotações de revisão: Express, requisição e resposta, status HTTP, módulo fs, JSON e métodos de array (map, filter, find, forEach e splice).',
  '- Relacionamento 1:N entre tabelas usando Sequelize (hasMany / belongsTo).
- Uso de UUID como chave primária alternativa ao ID numérico incremental.
- Revisão consolidada de status HTTP e verbos REST (GET, POST, PUT, DELETE).',
  '- Express e Sequelize aplicados a um caso de relacionamento entre entidades.
- Organização de um projeto Node.js em camadas (conexão, modelos, servidor).',
  'A revisão deu chance de refazer o que aprendi em um assunto novo (times e jogadores), um arquivo de anotações da pasta lista os tópicos que foram revisados: Express, status HTTP, fs, JSON e métodos de array.

No geral consegui entender o que cada um desses assuntos é, e para que servem (arrays manipulam listas, manipulação de JSON, os status HTTP e a função do Expres), só tive a mesma dificuldade de aplicar na prática sem consulta, e como usar Módulo fs',
  1
) AS novo_registro
ON DUPLICATE KEY UPDATE
  nome = novo_registro.nome,
  projetos = novo_registro.projetos,
  codigos = novo_registro.codigos,
  fotos = novo_registro.fotos,
  relatorios = novo_registro.relatorios,
  aprendizagens = novo_registro.aprendizagens,
  competencias = novo_registro.competencias,
  autoavaliacao = novo_registro.autoavaliacao,
  professor_id = novo_registro.professor_id;

-- Interação com API
INSERT INTO materias (nome, slug, projetos, codigos, fotos, relatorios, aprendizagens, competencias, autoavaliacao, professor_id)
VALUES (
  'INTERAÇÃO COM API',
  'interacao-api',
  '- Catálogo de produtos em React com login de administrador, listagem com busca e filtro por categoria, e tela de detalhe com edição e exclusão de estoque (checkpoint pós-aula 7).
- API do curso (Express + SQLite), fornecida como base dos laboratórios, com produtos, usuários e autenticação por token — incluindo endpoints propositalmente instáveis, lentos e limitados, usados para praticar tratamento de falhas nos front-ends desta pasta.
- RotaFácil: projeto-base de controle de acesso e autenticação em React, usando Context API e rotas protegidas.',
  '- Componentes React: ListaDeProdutos, ProdutoDetalhe, FormularioProduto e LoginAdmin, consumindo a API via fetch com parâmetros de busca (URLSearchParams).
- Envio de cabeçalho Authorization: Bearer nas requisições autenticadas (criação, edição e remoção de produtos).
- AuthContext com Context API (createContext/useState), persistindo a sessão do usuário em localStorage.
- ProtectedRoute com React Router (Navigate), redirecionando usuários não autenticados para a tela de login.',
  '["int_api_1.png", "int_api_2.png", "int_api_3.png", "int_api_4.png", "int_api_5.png", "int_api_6.png", "int_api_7.png", "int_api_8.png", "int_api_9.png", 
  "int_api_10.png", "int_api_11.png", "int_api_12.png", "int_api_13.png", "int_api_13.5.png", "int_api_14.png", "int_api_15.png", "int_api_16.png", 
  "int_api_17.png", "int_api_18.png"]',
  'Objetivo: Consumir uma API REST autenticada a partir de aplicações React, tratando busca, filtros, estados de carregamento e erro, autenticação por token e proteção de rotas no front-end.

Ferramentas e contexto: React com Vite, fetch e Axios, React Router, Context API e localStorage. A API usada nos laboratórios (curso-api: Express, SQLite e JWT) foi fornecida pelo curso.

Desenvolvimento:
- curso-api (fornecida): login em POST /auth/login com papéis de administrador e cliente; produtos com busca e filtros; endpoints propositalmente instáveis (/instavel), lentos (/lento) e com limite de requisições (/limitado) para treinar tratamento de falhas; escrita (POST, PUT, PATCH e DELETE) restrita ao administrador.
- curso-front: lista de produtos com campo de busca e filtro por categoria montados com URLSearchParams e tela de detalhe.
- catalogo-curso-checkpoint-aula07: evolução do catálogo com login de administrador, formulário de cadastro (POST) e, no detalhe do produto, edição de estoque (PATCH), edição completa (PUT) e exclusão (DELETE) com o cabeçalho Authorization: Bearer.
- rotafacil-starter: AuthContext (guarda o usuário no localStorage e expõe login e logout), ProtectedRoute (redireciona para /login quando não há usuário), página de Perfil protegida, login simulado e Home consumindo /posts via Axios.

A matéria demonstra o fluxo completo entre interface e API autenticada: requisição, token, estado global e rota protegida. Com o ajuste do cabeçalho no PUT e do interceptor de respostas, o conjunto fica consistente.',
  '- Consumo de API REST com fetch e tratamento de resposta (resposta.ok, status, JSON).
- Autenticação via Bearer Token enviado em cabeçalhos de requisição.
- Uso de Context API para estado global de autenticação.
- Proteção de rotas no front-end com React Router.',
  '- React (hooks useState, useEffect, useContext).
- React Router e Context API.
- Consumo de API autenticada e tratamento de estados de carregamento/erro.',
  'Aqui consegui ligar o React a uma API de verdade, entendi o fluxo geral (requisição, resposta, estado e tela) e o catálogo funciona na maior parte das operações. Os problemas que tive são de atenção e memorização, como escrever um código com letra maiúscula, consigo entender a estrutura geral, mas o funcionamento de cada ferramenta ainda não estão tão fixados na minha memória.',
  2
) AS novo_registro
ON DUPLICATE KEY UPDATE
  nome = novo_registro.nome,
  projetos = novo_registro.projetos,
  codigos = novo_registro.codigos,
  fotos = novo_registro.fotos,
  relatorios = novo_registro.relatorios,
  aprendizagens = novo_registro.aprendizagens,
  competencias = novo_registro.competencias,
  autoavaliacao = novo_registro.autoavaliacao,
  professor_id = novo_registro.professor_id;

-- Projeto Front-end
INSERT INTO materias (nome, slug, projetos, codigos, fotos, relatorios, aprendizagens, competencias, autoavaliacao, professor_id)
VALUES (
  'PROJETO FRONT-END',
  'projeto-frontend',
  '- Módulo 1: portfólio pessoal em HTML/CSS/JS e landing page "Cyber Café" (prova prática).
- Formulário HTML de cadastro com diversos tipos de campo (texto, e-mail, data, select, radio, checkbox).
- Pizzaria Freddy Fazbear: site em React com rotas para Home, Sobre, Serviços e Contato.
- Biblioteca Ghibli: catálogo de filmes do Studio Ghibli consumindo API pública, com busca e tratamento de carregamento/erro.
- Portal Rick and Morty: listagem de personagens consumindo API pública, com busca, estado de carregamento e componente de erro com botão de "tentar novamente".
- Rede social fitness "SAEPSaúde": componentes de perfil de usuário (Usuario) e de curtidas com contador (Curtidas).
- Coleção "atividadesLegais": cerca de 15 mini-componentes de prática de React (Contador, Interruptor, Modo Escuro com useEffect, Pokedex e RickMorty com fetch, Senha, Spoiler, Perfil, Post, Produto, Espelho, Caixa, ItemTarefa, entre outros).
- Pokedex de revisão e dois projetos de roteamento (projeto-router e projeto-router-0) com páginas de personagens, favoritos e sobre.',
  '- HTML, CSS e JavaScript puro no módulo 1 (manipulação de DOM, formulários).
- Componentes React funcionais com hooks (useState, useEffect) nos projetos do módulo 2.
- Roteamento client-side com React Router (Routes/Route) em três projetos distintos.
- Consumo de APIs públicas (PokeAPI customizada, Rick and Morty API, Ghibli API) com fetch, estados de carregamento e componente de erro reutilizável (MensagemErro).',
  '["proj_front_1.png", "proj_front_2.png", "proj_front_3.png", "proj_front_4.png", "proj_front_5.png", "proj_front_6.png", "proj_front_7.png", "proj_front_8.png", 
  "proj_front_9.png", "proj_front_10.png", "proj_front_11.png", "proj_front_13.png", "proj_front_14.png", "proj_front_15.png", "proj_front_16.png", 
  "proj_front_17.png", "proj_front_18.png", "proj_front_19.png", "proj_front_20.png", "proj_front_21.png", "proj_front_22.png", "proj_front_23.png", "proj_front_24.png", 
  "proj_front_25.png", "proj_front_26.png", "proj_front_27.png", "proj_front_28.png", "proj_front_29.png", "proj_front_30.png", "proj_front_31.png", "proj_front_32.png", 
  "proj_front_33.png", "proj_front_34.png", "proj_front_35.png", "proj_front_36.png", "proj_front_37.png"]',
  'Objetivo: Registrar a evolução em desenvolvimento front-end: do HTML, CSS e JavaScript puros a aplicações React com componentes, rotas e consumo de APIs públicas.

Ferramentas e contexto: HTML5, CSS3 e JavaScript; React com Vite e React Router; fetch para consumir APIs: Rick and Morty, Studio Ghibli e APIs de Pokémon e de Naruto

Desenvolvimento:
- Módulo 1: portfólio pessoal (index.html de 53 linhas e CSS de 64) e a landing page Cyber Café, feita como prova prática (index.html de 50 linhas e CSS de 92, com header, nav, main, duas sections e footer).
- Formulário HTML de cadastro (pasta FORM) com vários tipos de campo.
- Projetos React com rotas: Pizzaria Freddy Fazbear (9 arquivos .jsx), projeto-router (9) e projeto-router-0 (7), com páginas como Home, Sobre, Serviços, Contato, Personagens e Favoritos.
- Projetos React com consumo de API: Biblioteca Ghibli (7 .jsx), Portal Rick and Morty (7 .jsx, com carregamento, mensagem de erro e botão de nova tentativa) e Pokédex de revisão (4 .jsx).
- SAEPSaúde (meu-projeto, 6 .jsx): componentes de perfil de usuário e de curtidas.
- Coleção atividadesLegais (22 .jsx): exercícios curtos de componentes — Contador, ContadorLimite, Interruptor, ModoEscuro, Delay, Senha, Spoiler, Perfil, Post, Produto, Caixa, Espelho, ItemTarefa, Mudança, Pokedex, Narutodex, RickMorty e os componentes pai/filho — que somam 23 usos de useState e 9 de useEffect.

Resultados e evidências: Os projetos do módulo 2 usam React Router e consomem quatro endereços de API diferentes com fetch. Tivemos prática repetida dos hooks fundamentais em cenários variados (contadores, tema escuro, busca em API e formulários). Mostra a passagem de páginas estáticas para aplicações componentizadas com rotas e dados vindos de APIs.',
  '- Fundamentos de HTML5, CSS3 e JavaScript (módulo 1).
- Componentização de interfaces em React e roteamento client-side (módulo 2).
- Consumo de APIs REST públicas com tratamento de carregamento, erro e nova tentativa (retry).
- Uso prático dos hooks useState e useEffect em cenários variados (contadores, temas, buscas).',
  '- HTML5, CSS3 e JavaScript.
- React e React Router.
- Consumo de API pública com fetch/async-await.',
  'Foi uma das matérias em que tive melhor desempenho e acho que foi a matéria mais divertida de praticar. A coleção atividadesLegais, com cerca de 20 componentes curtos, foi onde pratiquei os hooks de forma repetida, ainda tenho pontos a melhorar, mas nada tão difícil de entender (como tratamento de erro). Nessa matéria, a dificuldade que tive nas outras não pesou do mesmo jeito.',
  2
) AS novo_registro
ON DUPLICATE KEY UPDATE
  nome = novo_registro.nome,
  projetos = novo_registro.projetos,
  codigos = novo_registro.codigos,
  fotos = novo_registro.fotos,
  relatorios = novo_registro.relatorios,
  aprendizagens = novo_registro.aprendizagens,
  competencias = novo_registro.competencias,
  autoavaliacao = novo_registro.autoavaliacao,
  professor_id = novo_registro.professor_id;

-- Projeto Back-end
INSERT INTO materias (nome, slug, projetos, codigos, fotos, relatorios, aprendizagens, competencias, autoavaliacao, professor_id)
VALUES (
  'PROJETO BACK-END',
  'projeto-backend',
  '- "Seu Barriga": front-end de controle financeiro (cabeçalho, resumo, formulário e tabela de transações); a pasta de back-end já foi criada, mas ainda está vazia.
- DevFlix: landing page estilo serviço de streaming, com seção de destaque (hero), carrossel de conteúdos em alta e navegação por categorias — com capturas de tela do resultado final em desktop e mobile.
- Projeto_2: cartão de perfil de jogador (estilo gamer), com estatísticas e lista de membros do clã, com interatividade em JavaScript puro (adicionar amigo, exibir/ocultar lista do clã).
- Article Preview Component: desafio do Frontend Mentor — componente de preview de artigo com menu de compartilhamento social em JavaScript puro.
- projeto-imagem (nova atividade): API REST de publicações com imagem. Recebe título, legenda e um arquivo em multipart/form-data, grava o arquivo na pasta public/ com o Multer e prevê o registro da publicação em um banco MySQL (imagens) por meio do Sequelize; as rotas foram testadas manualmente no Postman.',
  '- Componentes React organizados por pasta com CSS próprio: Header, Summary, TransactionForm e TransactionTable (Seu Barriga); NavBar, Hero, Carrossel, Categorias e Footer (DevFlix); Cards (Projeto_2).
- JavaScript puro manipulando o DOM: alternância do menu de compartilhamento (Article Preview) e criação dinâmica de elementos para a lista de membros do clã (Projeto_2).
- Layout responsivo com media queries no DevFlix (ajustes de navbar, hero e botões para telas menores).
- projeto-imagem (Express 5 + Sequelize + Multer): server.js e app.js (CORS, leitura de JSON e de formulários, rota /api/publicacoes e resposta 404 em JSON), config/conn.js (conexão MySQL), config/multer.js (diskStorage com nome único), model publicacoes com validações de tamanho, rota POST com upload.single(“imagem”) e controller createPublication (responde 400 quando falta a imagem).',
  '["proj_back_1.png", "proj_back_2.png", "proj_back_2.2.png", "proj_back_2.5.png", "proj_back_6.png", "proj_back_7.png", "proj_back_8.png", "proj_back_9.png", "proj_back_10.png", 
  "proj_back_11.png", "proj_back_12.png", "proj_back_13.png", "proj_back_14.png", "proj_back_15.png", "proj_back_16.png", "proj_back_17.png", "proj_back_18.png"]',
  'Ferramentas e contexto: No projeto-imagem: Node.js, Express 5, Multer 2, Sequelize 6, MySQL, CORS e testes manuais pelo Postman. Nos demais projetos: React com Vite e HTML, CSS e JavaScript puros.

Desenvolvimento do projeto-imagem:
- Estrutura em camadas: server.js sobe o servidor na porta 3333 e executa conn.sync() para criar a tabela; app.js configura CORS, leitura de JSON e de formulários, a rota /api/publicacoes e uma resposta 404 em JSON para rotas inexistentes; config/ guarda a conexão (conn.js) e o Multer (multer.js); models, routes e controllers completam o MVC.
- Model publicacoes: título (3 a 200 caracteres), legenda (10 a 200) e imagem (nome do arquivo), todos obrigatórios e sem timestamps.
- Upload com Multer: o diskStorage grava o arquivo na pasta public/ com nome no formato campo-timestamp-aleatório.extensão; a rota POST /api/publicacoes usa upload.single(“imagem”) antes do controller.
- Controller createPublication: lê titulo e legenda do corpo da requisição, obtém o nome do arquivo em req.file, responde 400 quando não há imagem e prevê 201 com a publicação criada.

Conclusão: O projeto-imagem reúne o fluxo completo de upload (multipart, Multer, validação no model e persistência), os demais projetos documentam o lado de interface das atividades',
  '- Componentização de interfaces com múltiplas telas/seções (financeira, streaming e perfil de jogador).
- Layout responsivo com media queries.
- Manipulação de DOM para interações sociais (compartilhar, adicionar amigo).
- Upload de arquivos em APIs: requisição multipart/form-data, Multer (diskStorage, destination e filename) e upload.single como middleware da rota.
- Validação de dados no model (len) e resposta 400 para entrada inválida no controller.
- Teste manual de APIs com o Postman, enviando form-data com campos de texto e de arquivo.',
  '- React e CSS responsivo.
- JavaScript para manipulação de DOM.
- Organização de projeto front-end por componentes, com estilos isolados por pasta.
- Multer e upload de imagens em Node.js/Express.
- Teste manual de rotas com o Postman.',
  'Foi outra matéria em que tive um desempenho melhor. No projeto-imagem trabalhei o fluxo completo de upload de imagem, a configuração do Multer para gravar o arquivo na pasta public com nome único. Os projetos de interface foram úteis para praticar o lado visual. As atividades ficaram com alguns erros, mas são detalhes de finalização e de fixação da sintaxe',
  1
) AS novo_registro
ON DUPLICATE KEY UPDATE
  nome = novo_registro.nome,
  projetos = novo_registro.projetos,
  codigos = novo_registro.codigos,
  fotos = novo_registro.fotos,
  relatorios = novo_registro.relatorios,
  aprendizagens = novo_registro.aprendizagens,
  competencias = novo_registro.competencias,
  autoavaliacao = novo_registro.autoavaliacao,
  professor_id = novo_registro.professor_id;

-- Teste de Front-end
INSERT INTO materias (nome, slug, projetos, codigos, fotos, relatorios, aprendizagens, competencias, autoavaliacao, professor_id)
VALUES (
  'TESTE DE FRONT-END',
  'teste-frontend',
  '- Suíte de testes unitários com Vitest sobre a aplicação-base de carrinho de compras (React + API de cupons em Express) fornecida pelo curso.',
  '- Testes unitários com Vitest: carrinho.test.js (um teste de calcularSubtotal e dois de calcularTotal) e validacao.test.js (teste de verificação do ambiente), além do vitest.config.js e dos scripts test e test:watch.
- Código-base usado nos testes (fornecido pelo curso): funções puras em src/utils/carrinho.js — calcularSubtotal, calcularTotal, validarQuantidade, aplicarDesconto, calcularFrete, adicionarItem, removerItem e atualizarQuantidade.
- Também faz parte da base: componentes React (CardProduto, FormularioCupom, ItemCarrinho, ListaCarrinho e ResumoCompra) e a cupons-api em memória, que valida os códigos BEMVINDO10, FRETE20, MEGA50 e EXPIRADO5.',
  '["test_front_1.png"]',
  'Objetivo: Introduzir testes automatizados no front-end com Vitest, começando por funções puras de um carrinho de compras em React.

Ferramentas e contexto: Vitest, Testing Library (react, jest-dom e user-event) e jsdom, já instalados no projeto. A aplicação-base (React com API de cupons em Express) foi fornecida pelo curso e é igual nas pastas Carrinho/ e projeto-carrinho/; o que diferencia projeto-carrinho é o trabalho de teste.

Desenvolvimento:
- Configuração do Vitest (vitest.config.js) e scripts test (vitest run) e test:watch no package.json.
- validacao.test.js: teste de verificação do ambiente (1 + 1 = 2).
- carrinho.test.js: um teste de calcularSubtotal ({ preco: 10, quantidade: 3 } resulta em 30) e dois testes de calcularTotal.
- Funções disponíveis para teste em carrinho.js: oito (calcularSubtotal, calcularTotal, validarQuantidade, aplicarDesconto, calcularFrete, adicionarItem, removerItem e atualizarQuantidade).

Resultados e evidências: Execução do Vitest (vitest run): 4 testes, 2 aprovados e 2 reprovados. Aprovados: calcularSubtotal e o teste de ambiente. Reprovados: os dois testes de calcularTotal, com o erro “carrinho.reduce is not a function”. A causa é que calcularTotal espera uma lista de itens ({ preco, quantidade }) e os testes passam objetos soltos ({ total: 0 } e { item: 50 })',
  '- Testes unitários de funções puras com Vitest (describe/it/expect).
- Separação da lógica de negócio (utils) da camada de apresentação (components) para facilitar os testes.
- Preparação para mock de chamadas a uma API externa (cupons), prevista para uma aula futura do curso.',
  '- Vitest para testes unitários em JavaScript/React.
- Testing Library (já instalada, ainda não utilizada nos testes revisados).
- Escrita de funções puras e testáveis.',
  'Este foi meu primeiro contato com testes automatizados no front-end. Consegui configurar o Vitest, rodar a suíte e escrever os primeiros testes de funções puras do carrinho, mas preciso lembrar como escrever a sintaxe e os detalhes, que é o mais difícil para mim.',
  2
) AS novo_registro
ON DUPLICATE KEY UPDATE
  nome = novo_registro.nome,
  projetos = novo_registro.projetos,
  codigos = novo_registro.codigos,
  fotos = novo_registro.fotos,
  relatorios = novo_registro.relatorios,
  aprendizagens = novo_registro.aprendizagens,
  competencias = novo_registro.competencias,
  autoavaliacao = novo_registro.autoavaliacao,
  professor_id = novo_registro.professor_id;

INSERT INTO materias (nome, slug, fundamentos_teoricos, participacao_sala_aula, fotos, reflexao_critica, conexoes_interdisciplinares, aprendizados_vida)
VALUES (
  "CIÊNCIAS DA NATUREZA",
  "ciencias-natureza",
  "1° Bimestre:
  •	Elementos Fundamentais (CHONP)
  •	O DNA e a Radioatividade
  •	Princípios da Eletrostática
  •	DNA e funções dos RNAs
  •	Ligações, Lei de Coulomb
  •	Campo Elétrico
  •	Do DNA á síntese de proteínas
  •	A mecânica da Divisão Celular
  •	Energia Potencial Elétrica 

2° Bimestre:
  •	Mitose e Meiose
  •	Trabalho da força elétrica
  •	Capacitância
  •	Intensidade da corrente elétrica
  •	O código da hereditariedade

3° Bimestre:
  •	1° e 2° Lei de Ohm
  •	Combustíveis Fósseis
  •	Sistema ABO
  •	Potência elétrica
  •	Gerador ideal
  •	Magnetosfera e a vida na Terra
  •	Campo magnético da Terra

4° Bimestre:
  •	Impactos ambientais causados pelas instalações de usinas hidrelétricas
  •	Indução Eletromagnética (Fluxo magnético através de uma espira,	Lei de Lenz, Transformador)
  •	Ecologia (Fatores Bióticos e Abióticos, Radiação,	Evapotranspiração, Fusão)
  •	Biotecnologia e engenharia genética",
  "Jeanyne Leite: 
•	Pesquisar 5 justificativas científicas do porquê a água consegue dissolver sais, mas mantém a estrutura do DNA estável (29/01) 
•	Pesquisar sobre Ligação Covalente, Ion-Dipolo, Ligação de Hidrogênio e Dipolo-Dipolo (12/02) 
•	Lista Radioatividade: resolver 10 questões sobre radioatividade e explicar as respostas para a professora (19/03)
•	Pesquisar sobre o consumo invisível de água na produção de itens (30/04)
•	Fazer uma mapa mental + resumo dos combustíveis fósseis (11/06) 
•	Escrever uma revisão dos assuntos pelo módulo (30/07) 
•	A Química Veste o Futuro – Grupos criarem peças de roupa com materiais reaproveitados (01/10) 

Marcos César: 
•	Síntese de Mitose e Meiose (07/04) 
•	Módulo 9 páginas 29 e 30 (05/05) 
•	Síntese do capítulo 2 do módulo 9 (23/05) 
•	Síntese do capítulo 4 do módulo 9 (24/05)
•	Módulo 9 páginas 56, 47, 52 e 53 (26/05) 
•	Módulo 9 páginas 69, 70 (02/06)
•	Criar 5 questões de sistema ABO e síntese do Fator RH (21/07) 
•	Fazer uma revisão sobre o campo magnético da Terra pelo módulo (28/07)
•	Criar um mapa conceitual dos impactos ambientais causados pelas instalações de usinas hidrelétricas (18/08) 
•	Fazer uma pesquisa sobre CRISPR-Cas9 (03/10) 
•	Módulo 12 páginas 14, 15 e 16 (06/10) 
•	Síntese de clonagem e células-tronco (13/10) 
•	Síntese de aquecimento global do módulo 11 página 73 (20/10) 
•	Módulo 11 páginas 74 e 75 (20/10)

Marcos Alves: 
•	Atividade Complementar sobre natureza elétrica da matéria, com 20 questões sobre elétrons (26/02) 
•	Atividade Complementar de revisão para a AVB, com 15 questões de diferentes ramos: astronomia, mecânica, acústica, óptica, termologia, calorimetria, ondulatória, eletricidade, magnetismo e física moderna e nuclear  (21/03)
•	Módulo 10 páginas 40, 41, 42, 49 e 50 (04/06)
•	Módulo 10 páginas 18, 19 e 20 (08/06) 
•	Fazer um mapa mental das páginas 104 a 108 do Módulo 10 – Eletricidade, corpo humano e proteção (07/07)
•	Módulo 11 páginas 14, 15 e 16 (11/08) 
•	Montar um braço articulado com eletroimã na sala Maker (06/10)",
'["nat_1.jpeg", "nat_2.jpeg", "nat_3.jpeg", "nat_4.jpeg", "nat_5.jpeg", "nat_6.jpeg", "nat_7.jpeg", "nat_8.jpeg", "nat_9.jpeg", "nat_10.jpeg", "nat_11.jpeg",
  "nat_12.jpeg", "nat_13.jpeg", "nat_14.jpeg", "nat_15.jpeg", "nat_16.jpeg", "nat_17.jpeg", "nat_18.jpeg", "nat_19.jpeg", "nat_20.jpeg"]',
  "Os conteúdos de Química, Biologia e Física exigiram bastante atenção e prática. Alguns assuntos foram mais fáceis de compreender, enquanto outros precisaram de mais exercícios e revisões para que eu conseguisse entender melhor 
Em Química, conteúdos como os elementos fundamentais, ligações químicas, radioatividade e combustíveis fósseis exigiram que eu entendesse diferentes conceitos e suas relações. A atividade de resolver 10 questões sobre radioatividade e explicar as respostas para a professora foi uma boa forma de perceber se eu realmente tinha entendido o conteúdo 
Em Biologia, conteúdos como DNA, RNA, síntese de proteínas, mitose, meiose, sistema ABO e biotecnologia mostraram processos que acontecem no organismo e que muitas vezes não conseguimos perceber diretamente. A síntese de mitose e meiose e a criação de questões sobre o sistema ABO e o fator RH ajudaram a revisar esses assuntos de uma maneira mais prática 
Já em Física, precisei desenvolver bastante meu raciocínio para lembrar as fórmulas de conteúdos como eletrostática, Lei de Coulomb, campo elétrico, energia potencial elétrica, corrente elétrica e Leis de Ohm. As atividades com questões sobre a natureza elétrica da matéria e as revisões envolvendo eletricidade, magnetismo e outros ramos da Física ajudaram a perceber que a resolução dos exercícios depende muito da interpretação e da organização do raciocínio 
Um ponto que ainda preciso melhorar é a minha constância nos estudos, principalmente em conteúdos que possuem muitos conceitos e fórmulas. Percebi que fazer mapas mentais, sínteses e revisões facilita bastante a organização das informações e ajuda a identificar quais assuntos ainda preciso focar mais",
  "Conteúdos como DNA, síntese de proteínas e ligações das moléculas me ajudaram a entender melhor como a vida funciona. A relação entre Química e Biologia ficou evidente quando estudamos a estrutura do DNA, as funções dos RNAs e o processo de síntese de proteínas, já que esses processos dependem de moléculas e interações químicas 
Em Física, conteúdos como eletrostática, Lei de Coulomb e campo elétrico também podem ser relacionados à Biologia, principalmente quando estudamos eletricidade no corpo humano e a importância das cargas elétricas para determinados processos 
Também foi possível relacionar as Ciências da Natureza com questões ambientais. O estudo dos combustíveis fósseis, do consumo invisível de água e dos impactos ambientais causados pelas instalações de usinas hidrelétricas mostrou como conhecimentos científicos podem ser utilizados para compreender problemas ambientais e suas consequências",
  "Um dos principais aprendizados que levarei das aulas de Ciências da Natureza é entender melhor os fenômenos que acontecem ao meu redor. Conteúdos como DNA, síntese de proteínas, ligações químicas, eletricidade e magnetismo mostraram que muitos processos presentes no nosso corpo e no ambiente possuem explicações 
Também aprendi a importância de pesquisar e buscar entender o motivo das coisas. A atividade sobre por que a água consegue dissolver sais, mas mantém a estrutura do DNA, mostrou que uma situação aparentemente simples pode envolver diferentes conceitos científicos. As pesquisas sobre o consumo invisível de água e os combustíveis fósseis também ajudaram a relacionar o conteúdo com problemas presentes no cotidiano 
Outro aprendizado importante foi desenvolver mais meu raciocínio lógico para lembrar das fórmulas de Física, principalmente nos conteúdos de eletrostática, Lei de Coulomb, campo elétrico, corrente elétrica e Leis de Ohm. As atividades de mapas mentais, sínteses, revisões e listas de questões também me facilitaram bastante a compreensão e a revisão 
Por fim, os conteúdos relacionados ao meio ambiente me fizeram perceber melhor a relação entre nossas ações e as consequências para o planeta"
) AS novo_registro
ON DUPLICATE KEY UPDATE
  nome = novo_registro.nome,
  fundamentos_teoricos = novo_registro.fundamentos_teoricos,
  participacao_sala_aula = novo_registro.participacao_sala_aula,
  fotos = novo_registro.fotos,
  reflexao_critica = novo_registro.reflexao_critica,
  conexoes_interdisciplinares = novo_registro.conexoes_interdisciplinares,
  aprendizados_vida = novo_registro.aprendizados_vida;

INSERT INTO materias (nome, slug, fundamentos_teoricos, participacao_sala_aula, fotos, reflexao_critica, conexoes_interdisciplinares, aprendizados_vida)
VALUES (
  "CIÊNCIAS HUMANAS",
  "ciencias-humanas",
  "Guerra Fria (Características, Plano Marshall, Comecon, OTAN, Pacto de Varsóvia)
Nova Ordem Mundial e Globalização)
Relação entre economia e meio ambiente 
Evolução Industrial: 
•	1° Revolução (século XVIII)
•	2° Revolução (fim do século XIX e início do XX)

3° Bimestre:
Ditadura Civil-Militar:
•	Cultura e resistência (Bossa Nova e Tropicália) 
•	Propaganda e crescimento econômico (Milagre Econômico e Copa de 1970) 
•	Repressão e direitos humanos (AI-5 e opositores) 
•	ARENA (Aliança Renovadora Nacional) 
•	MDB (Movimento Democrático Brasileiro)",
  "Wilson Jamerson: 
•	Revisão da AV1 com 8 questões (19/02) 
•	Criar um Zine ligado ás temáticas presentes nos capítulos 3 e 4 sobre Construção social, divisão social do trabalho, gênero, Mulheres e o Mundo do Trabalho (26/03)
•	Módulo 10 página 14 e 15 (16/04) 
•	Exercício de 10 questões sobre Veganismo (17/05) 
•	10 Questões de retomada do Passe (21/05)
•	Módulo 11 páginas 13 e 14 (09/07) 
•	Escrever um resumo da Ditadura Civil-Militar para revisão (30/07) 
•	Preencher um mapa do tempo do período entre 1974 e 2016 (20/08) 
 
Paulo Nobre: 
•	Módulo 9 páginas 25, 27 e 33 (19/02) 
•	Resumo do capítulo 1 do módulo 9 (22/02) 
•	Resumo do capítulo 2 do módulo 9 (26/02) 
•	Resumo do capítulo 3 do módulo 9 (21/03) 
•	Resumo do capítulo 4 do módulo 9 (22/03) 
•	Módulo 9 páginas 102 e 105 (26/03)
•	Resumo do capítulo 1 do módulo 10 (27/04) 
•	Resumo do capítulo 2 do módulo 10 (28/04) 
•	Módulo 10 página 40 (06/05) 
•	Módulo 10 páginas 70 e 71 (11/05) 
•	Módulo 11 página 20 (09/07) 
•	Módulo 11 páginas 67, 68, 73, 74 e 85 (20/08) 
•	Módulo 12 páginas 74 e 75 (22/10)",
'["hum_1.jpeg", "hum_2.jpeg", "hum_3.jpeg", "hum_4.jpeg", "hum_5.jpeg", "hum_6.jpeg", "hum_7.jpeg", "hum_8.jpeg", "hum_9.jpeg", "hum_10.jpeg", "hum_11.jpeg", 
  "hum_12.jpeg", "hum_13.jpeg", "hum_14.jpeg", "hum_15.jpeg", "hum_16.jpeg", "hum_17.jpeg", "hum_18.jpeg"]',
  "Nas aulas de Ciências Humanas, não tive muita dificuldade com os conteúdos relacionados à História, os estudos sobre a Segunda Guerra Mundial, a Guerra Fria, a Nova Ordem Mundial, a Globalização e a Ditadura Civil-Militar foram interessantes e divertidos de aprender 
Outros assuntos atuais e sociais, como a geração nem-nem, a queda da fecundidade, as pirâmides etárias, a desigualdade de gênero e a relação entre economia e meio ambiente, foram importantes porque ajudaram a entender situações que fazem parte da sociedade atual. As aulas sobre esses temas me ajudaram a interpretar melhor diferentes problemas sociais 
Aprendi que memorizar datas ou conceitos não é a única coisa importante, mas é necessário entender as relações entre os acontecimentos para conseguir interpretar melhor os assuntos",
  "Os estudos sobre demografia podem ser relacionados à Matemática e à Estatística, principalmente quando analisamos dados sobre população, fecundidade e pirâmides etárias. A interpretação desses dados ajuda a compreender melhor as mudanças que acontecem na sociedade 
A relação entre economia e meio ambiente também mostrou uma conexão entre Geografia, Ciências da Natureza e questões sociais. O desenvolvimento econômico pode provocar mudanças no ambiente, e entender essa relação é importante para analisar os impactos das atividades humanas 
Ao estudar a Ditadura Civil-Militar, foi possível perceber a relação entre política, sociedade, economia e cultura. A Bossa Nova e a Tropicália mostraram como a produção artística também pode estar relacionada ao contexto histórico. Da mesma forma, o Milagre Econômico e a Copa de 1970 podem relacionar economia, política, propaganda e sociedade 
A Guerra Fria também envolveu diferentes áreas, já que não foi apenas uma disputa política entre Estados Unidos e União Soviética. O Plano Marshall, o Comecon, a OTAN e o Pacto de Varsóvia mostram como questões econômicas, militares e políticas estavam conectadas",
  "Um dos principais aprendizados que levarei das aulas de Humanas é a importância de compreender o contexto antes de formar uma opinião sobre um assunto. Acontecimentos históricos e problemas sociais possuem diferentes causas e consequências, e é necessário analisar essas relações para entendê-los melhor 
Como é importante conhecer o passado para compreender situações do presente. Estudar a Segunda Guerra Mundial, a Guerra Fria, a Ditadura Civil-Militar e as transformações causadas pela industrialização ajudou a perceber como acontecimentos de diferentes épocas influenciaram a sociedade atual 
As atividades de resumos, revisões, questões e mapas do tempo também me ajudaram a desenvolver organização e capacidade de selecionar as informações mais importantes 
Por fim, acho que os conteúdos de Humanas me ajudaram a desenvolver uma visão mais crítica sobre a sociedade. Aprendi que é importante buscar entender os acontecimentos, os diferentes aspectos de uma situação e não aceitar uma informação sem antes procurar compreender seu contexto"
) AS novo_registro
ON DUPLICATE KEY UPDATE
  nome = novo_registro.nome,
  fundamentos_teoricos = novo_registro.fundamentos_teoricos,
  participacao_sala_aula = novo_registro.participacao_sala_aula,
  fotos = novo_registro.fotos,
  reflexao_critica = novo_registro.reflexao_critica,
  conexoes_interdisciplinares = novo_registro.conexoes_interdisciplinares,
  aprendizados_vida = novo_registro.aprendizados_vida;

INSERT INTO materias (nome, slug, fundamentos_teoricos, participacao_sala_aula, fotos, reflexao_critica, conexoes_interdisciplinares, aprendizados_vida)
VALUES (
  "LINGUAGENS",
  "linguagens",
  "A Tipologia Textual do Enem
•	As partes da redação (Introdução, Desenvolvimento I e II, Conclusão) 
Redação 
•	Elementos composicionais da introdução 
•	Definição da palavra-chave 
•	Repertório sociocultural 
•	Elementos da conclusão (Agente, Detalhamento, Ação, Meio/Modo, Conector e Finalidade) 
•	Uso dos porquês 
•	Palavras direcionadoras do tema e a introdução (Desafios -> Causas, Impactos -> Consequências) 
•	Regras do uso da crase 
•	Desenvolvimento (Tópico frasal) 
•	Possiblidades de Introdução (Definição da palavra-chave e repertório sociocultural) 
•	Concordância verbal 
•	Concordância nominal",
  "Islane Rafaelle: 
•	Atividade de 9 questões sobre o Barroco e Poesia Contemporânea (02/03) 
•	Redijir uma introdução sobre o tema Impactos do consumismo na sociedade brasileira
•	Folha com 9 questões sobre concordância nominal 
•	Folha com 10 questões sobre concordância verbal 
•	Responder 9 questões sobre o autor de Capitães da Areia e a representação da mulher na obra, em folha branca (05/05) 
•	Escrever um tópico frasal com base nas teses de uma redação (05/05) 
•	Pesquisar um repertório que envolve negligência estatal e escrever o Desenvolvimento I de uma redação (07/07) 
•	Inserir a crase em 27 frases quando ela for necessária 
•	10 questões para inserir o 'porque' correto 
•	Fazer um planejamento textual para escrever a conclusão de uma redação com o tema 'Desafios para a valorização da arte no Brasil'

Millena Dominique: 
•	Módulo 9 páginas 23, 25, 26 e 36 (08/02)
•	Hyperlink do Módulo 9 página 51 (12/02)
•	Módulo 9 página 68 (26/03)
•	Criar um texto debatendo se 'Drowning Girl' de Roy Lichtensteion não tem nenhum significado social (12/04) 
•	Criar um conto e traduzi-lo para inglês (30/04)
•	Módulo 9 páginas 83 e 84, e Módulo 10 página 83 (07/05)
•	Módulo 10 páginas 83, 93 e 94 (14/05) 
•	Módulo 10 página 102 (11/06) 
•	Identificar a crítica e qual figura de linguagem está sendo usada em O Pobre e a Medicina de Jorge Calheiros (21/07) 
•	Explicar o que é uma lenda popular como 'palavra viva' (06/08) 
•	Folha com 6 Questões sobre a parte da Larva em Alice no País das Maravilhas (08/09) 
•	Módulo 11 páginas 95 e 96 (17/09) 
•	Desenhar como eramos na infância comparado com hoje em dia (09/10) 
•	Revisão de 10 quesões de inglês (24/10)",
'["ling_1.jpeg", "ling_2.jpeg", "ling_3.jpeg", "ling_4.jpeg", "ling_5.jpeg", "ling_6.jpeg", "ling_7.jpeg", "ling_8.jpeg", "ling_9.jpeg", "ling_10.jpeg", 
  "ling_11.jpeg", "ling_12.jpeg", "ling_13.jpeg", "ling_14.jpeg", "ling_15.jpeg", "ling_16.jpeg", "ling_17.jpeg", "ling_18.jpeg", "ling_19.jpeg"]',
  "Alguns conteúdos foram mais desafiadores para mim, principalmente aqueles que envolviam construção da redação. Assuntos como o uso dos porquês exigiam mais atenção aos detalhes, porque uma pequena mudança na frase já poderia alterar a forma correta de escrevê-la. As atividades com questões e redações ajudaram a perceber melhor esses erros e a prestar atenção ao contexto 
A redação também foi um ponto em que precisei desenvolver mais paciência e organização. Trabalhar com a introdução, o tópico frasal, as teses e o desenvolvimento fez com que eu percebesse que escrever bem exige planejamento, coisa que me falta as vezes. Nas atividades em que precisei produzir uma introdução e escrever um desenvolvimento, tive que aprender a organizar minhas ideias de forma mais clara e relacioná-las diretamente ao tema 
Ao longo dessas atividades, percebi que ainda preciso melhorar principalmente minha capacidade de desenvolver argumentos e revisar meus textos antes de considerá-los prontos. Mesmo tendo algumas dificuldades, essas atividades me ajudaram a ter mais segurança para identificar meus erros e procurar maneiras de corrigi-los",
  "Nas atividades sobre Barroco e Poesia Contemporânea, por exemplo, foi possível perceber como a literatura está ligada ao contexto histórico e às mudanças da sociedade. Capitães da Areia e a representação da mulher na obra também mostrou essa relação, já que a literatura pode ser usada para analisar questões sociais e diferentes formas de representação 
Outro exemplo foi a atividade sobre a obra “Drowning Girl”, de Roy Lichtenstein. Ao discutir se a obra tinha ou não um significado social, foi necessário observar não apenas a imagem, mas também pensar sobre o contexto da arte e sobre as mensagens que uma obra pode transmitir. Isso aproxima Linguagens das Artes e também de temas sociais. 
Na redação sobre o consumismo e no desenvolvimento sobre negligência estatal, foi necessário utilizar conhecimentos sobre sociedade, política e problemas contemporâneos para construir argumentos",
  "As experiências em Linguagens me ensinaram que saber se comunicar bem é importante em praticamente qualquer situação da vida. Os assuntos de redação, interpretação e produção de textos mostraram que não basta ter uma ideia: também é necessário saber organizá-la e explicá-la de maneira que outras pessoas consigam entendê-la 
Também vou levar para a vida a importância de prestar atenção aos detalhes, pequenos erros podem mudar a qualidade de um texto. Isso pode ser útil não só na escola, mas também em situações futuras, como escrever mensagens mais formais, fazer trabalhos, preparar documentos ou me comunicar em qualquer ambiente 
Aprendi que uma mesma obra ou situação pode ter interpretações diferentes e que é importante analisar antes de tirar conclusões. 
Por fim, vou levar para a vida a frase 'de tudo fica um pouco' do poema 'Resíduo', pelas poucas boas memórias que tive na turma, e que vão continuar mesmo diante do tempo"
) AS novo_registro
ON DUPLICATE KEY UPDATE
  nome = novo_registro.nome,
  fundamentos_teoricos = novo_registro.fundamentos_teoricos,
  participacao_sala_aula = novo_registro.participacao_sala_aula,
  fotos = novo_registro.fotos,
  reflexao_critica = novo_registro.reflexao_critica,
  conexoes_interdisciplinares = novo_registro.conexoes_interdisciplinares,
  aprendizados_vida = novo_registro.aprendizados_vida;

INSERT INTO materias (nome, slug, fundamentos_teoricos, participacao_sala_aula, fotos, reflexao_critica, conexoes_interdisciplinares, aprendizados_vida)
VALUES (
  "MATEMÁTICA",
  "matematica",
  "1° Bimestre:
Princípio Fundamental da Contagem
•	Aditivo(E)
•	Multiplicativo(OU)
 
Fatorial
Permutação
•	Simples
•	Com Repetição
•	Circular
 
Arranjo e Permutação 
Combinação

2° Bimestre:
Estatística
•	Média
•	Moda
•	Mediana
•	Amplitude
•	Variância
•	Desvio padrão

3° Bimestre:
Geometria Analítica
•	Distância entre dois pontos
•	Ponto Médio
•	Barricentro
•	Área do triângulo
•	Condição de alinhamento
 
Estudo da Reta
•	Coeficiente angular
•	Equação da reta

4° Bimestre:
Circunferência
•	Conjunto de pontos que possuem a mesma distância ao centro
 
Matrizes 
•	Operações com matrizes
•	Matriz inversa
•	Determinantes e sistemas de equações",
  "Roumel Deiwisson:
5 Questões de Contagem (29/01) 
3 Perguntas de Fatorial e 1 questão de criação de senhas (03/02) 
Atividade com 3 questões de Arranjo(10/02) 
Criar uma revisão com os assuntos da AV1 (10/02) 
Revisão de 15 questões sobre Contagem, Permutação e Arranjo (12/02)
3 Questões de Arranjo e Combinação (19/02) 
Lista de atividades com 18 questões (19/03) 
Mapa mental de Estatística (31/03)
Módulo 10 páginas 36, 37, 43 e 44 (07/04) 
3 Questões de Saúde e Estatística, e questões estatísticas de 16 questões (14/04) 
Módulo 10 páginas 50 e 51 (16/04) 
Mapa mental de Quartis, Decis e Percentis (12/05) 
Lista com 45 questões de estatística (19/05) 
Módulo 10 páginas 67 e 68 (02/06)
3 Questões de coordenadas cartesianas (09/06) 
4 Questões de Geometria Analítica (07/07) 
Módulo 11 página 43 (09/07) 
Módulo 11 páginas 14 e 15 (14/07) 
Fazer um mapa conceitual de algorítmo, descrição narrativa, pseudocódigo, linguagem de programação e fluxogramas (14/07) 
3 Questões de estudo da reta (21/07) 
Revisão analítica com 11 questões (04/08) 
Módulo 11 páginas 49 e 56 (11/08) 
3 Questões de revisão sobre reta (20/08)
Resolver 2 exemplos de circunferência (01/09) 
Criar um mapa conceitual de Matrizes (10/09) 
Resolver 6 questões de Matrizes (15/09) 
Módulo 12 páginas 42 e 43 (17/09) 
15 questões da Atividade de fixação (29/09) 
Questões de revisão do passe e Enem (06/10) 
Fazer um mapa conceitual sobre Determinantes e Sistemas (22/10)",
'["mat_1.jpeg", "mat_2.jpeg", "mat_3.jpeg", "mat_4.jpeg", "mat_5.jpeg", "mat_6.jpeg", "mat_7.jpeg", "mat_8.jpeg", "mat_9.jpeg", "mat_10.jpeg", "mat_11.jpeg",
  "mat_12.jpeg", "mat_13.jpeg", "mat_14.jpeg", "mat_15.jpeg", "mat_16.jpeg", "mat_17.jpeg", "mat_18.jpeg", "mat_19.jpeg", "mat_20.jpeg", "mat_21.jpeg",
  "mat_22.jpeg", "mat_23.jpeg", "mat_24.jpeg", "mat_25.jpeg", "mat_26.jpeg", "mat_27.jpeg", "mat_28.jpeg"]',
  "Alguns conteúdos exigiram mais atenção e prática da minha parte, principalmente os que envolviam várias etapas de cálculo e fórmulas diferentes. As listas e revisões ajudaram a entender melhor a diferença entre cada método e em quais situações eles deveriam ser utilizados 
A parte de Estatística também exigiu bastante prática, principalmente por envolver vários conceitos 
Na Geometria Analítica, precisei ter bastante atenção às fórmulas e às coordenadas. As revisões e listas de questões foram importantes para praticar esses conteúdos e perceber o que eu precisava revisar 
As atividades de matrizes, como o mapa conceitual, ajudaram a organizar os conceitos de operações, matriz inversa, determinantes e sistemas de equações 
Percebi que ainda preciso melhorar minha atenção durante a resolução das questões e praticar mais os conteúdos que envolvem várias etapas. Mesmo quando uma questão parece difícil no começo, depois de entende e resolver alguns exemplos, fica mais fácil encontrar uma forma de chegar à resposta",
  "A Estatística é relacionada à saúde e à análise de dados. Conceitos como média, mediana, moda, variância e desvio padrão podem ser utilizados para interpretar informações e entender melhor pesquisas e dados apresentados em diferentes áreas 
A Geometria Analítica também pode ser relacionada a outras áreas porque utiliza coordenadas e representações no plano cartesiano para estudar posições, distâncias e formas. Os conteúdos de reta e circunferência mostram como a Matemática pode representar situações geometricamente por meio de equações 
Algoritmos, descrição narrativa, pseudocódigo, linguagem de programação e fluxogramas mostrou uma ligação entre a Matemática e a área de tecnologia, já que os algoritmos utilizam uma sequência organizada de passos para resolver problemas 
Além disso, os conteúdos de contagem, arranjo, permutação e combinação podem ser utilizados em situações que envolvem possibilidades e organização de elementos",
  "Um dos principais aprendizados que levarei dessa matéria é a importância de organizar o raciocínio antes de tentar resolver um problema, entender o que a questão está pedindo e escolher o método adequado 
Os conteúdos de Estatística mostraram como representar situações e que é necessário saber interpretá-los corretamente. Isso pode ser útil no cotidiano para entender gráficos, pesquisas, informações sobre saúde e diferentes tipos de dados 
Resolver questões envolvendo coordenadas, retas, circunferências, determinantes e sistemas de equações exigiu atenção e organização, também ajudaram a desenvolver meu raciocínio lógico 
Outro aprendizado importante foi perceber que errar faz parte do processo, nem sempre vou conseguir resolver uma questão de primeira. Quando isso acontece, preciso identificar onde errei, revisar o conteúdo e tentar novamente"
) AS novo_registro
ON DUPLICATE KEY UPDATE
  nome = novo_registro.nome,
  fundamentos_teoricos = novo_registro.fundamentos_teoricos,
  participacao_sala_aula = novo_registro.participacao_sala_aula,
  fotos = novo_registro.fotos,
  reflexao_critica = novo_registro.reflexao_critica,
  conexoes_interdisciplinares = novo_registro.conexoes_interdisciplinares,
  aprendizados_vida = novo_registro.aprendizados_vida;