-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Host: sql111.infinityfree.com
-- Tempo de geração: 30/11/2026 às 19:56
-- Versão do servidor: 11.4.14-MariaDB
-- Versão do PHP: 7.2.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `if0_43577992_overtake`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `administrador`
--

CREATE TABLE `administrador` (
  `id_admin` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `data_cadastro` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `administrador`
--

INSERT INTO `administrador` (`id_admin`, `nome`, `email`, `senha`, `data_cadastro`) VALUES
(1, 'Administrador OVERTAKE', 'natanael@gmail.com', '$2y$10$N7ZtTvCH2DRd0x24ZIRmr.OzMfUlUcnXEkGgWXH3SOb.ux0I.qk6q', '2026-11-30 17:08:32'),
(2, 'Administrador OVERTAKE', 'natan@gmail.com', '$2y$12$/zqdjqNhK2JBPOzkUcNtEedksHUVh.NTAcxlbgetaRkX9e/sI0KvG', '2026-11-30 14:13:27');

-- --------------------------------------------------------

--
-- Estrutura para tabela `categoria`
--

CREATE TABLE `categoria` (
  `id_categoria` int(11) NOT NULL,
  `nome_categoria` varchar(100) NOT NULL,
  `descricao` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Despejando dados para a tabela `categoria`
--

INSERT INTO `categoria` (`id_categoria`, `nome_categoria`, `descricao`) VALUES
(1, 'Fórmula 1', 'Produtos de Fórmula 1'),
(2, 'Roupas', 'Roupas e vestuário'),
(3, 'Acessórios', 'Acessórios automotivos'),
(4, 'Colecionáveis', 'Miniaturas e colecionáveis');

-- --------------------------------------------------------

--
-- Estrutura para tabela `cliente`
--

CREATE TABLE `cliente` (
  `id_cliente` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `telefone` varchar(20) NOT NULL,
  `endereco` varchar(255) NOT NULL,
  `data_cadastro` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Despejando dados para a tabela `cliente`
--

INSERT INTO `cliente` (`id_cliente`, `nome`, `email`, `senha`, `telefone`, `endereco`, `data_cadastro`) VALUES
(1, 'Natan', 'natanael@gmail.com', '$2y$10$nPGfyEiQsk9IkXRvLnWMsuPCbuR/b68kTyKtn3rmAYiomW7aR0efS', ' ', ' ', '2026-11-30 20:52:39'),
(2, 'gustavo', 'gustavoemidio99@gmail.com', '$2y$10$2F5jKrNTtrcg1Q85fQ.WU.41uPNRagFpSVNXReeXG7Mrsn9FTExbS', ' ', ' ', '2026-11-30 21:52:25'),
(3, 'Filho do capeta Jr', 'capiroto@gmail.com', '$2y$12$K7/TpqisQKQP7JKQ1NQoaOmm3sK5/JmlWQKA6NANdQNS/7k3Omzpy', ' ', ' ', '2026-11-30 17:22:36'),
(4, 'Filho do capeta Jr', 'berserk@gmail.com', '$2y$12$skpVsQc69lxaszDjUmrmcOmlVAy.5peg42jG60GJ0FPLQhy/AB4.O', ' ', ' ', '2026-11-30 17:23:52');

-- --------------------------------------------------------

--
-- Estrutura para tabela `funcionario`
--

CREATE TABLE `funcionario` (
  `id_funcionario` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `telefone` varchar(20) NOT NULL,
  `cargo` varchar(50) NOT NULL,
  `data_admissao` date NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Ativo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `item_nota_fiscal`
--

CREATE TABLE `item_nota_fiscal` (
  `id_item_nota` bigint(20) NOT NULL,
  `sku` varchar(40) NOT NULL,
  `descricao` varchar(255) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `valor_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `id_nota` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `item_nota_fiscal`
--

INSERT INTO `item_nota_fiscal` (`id_item_nota`, `sku`, `descricao`, `quantidade`, `valor_unitario`, `subtotal`, `id_nota`) VALUES
(1, 'OVT-37A73C6956', 'Jaqueta Mclaren Marlboro Retrô', 1, '259.90', '259.90', 1),
(2, 'OVT-37A73C6956', 'Jaqueta Mclaren Marlboro Retrô', 1, '259.90', '259.90', 2),
(3, 'OVT-BE10887AC7', 'Jaqueta Red Bull Racing Edição Especial Turquia 2021', 1, '215.90', '215.90', 3),
(4, 'OVT-BE10887AC7', 'Jaqueta Red Bull Racing Edição Especial Turquia 2021', 1, '215.90', '215.90', 4);

-- --------------------------------------------------------

--
-- Estrutura para tabela `item_pedido`
--

CREATE TABLE `item_pedido` (
  `id_item` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `id_pedido` int(11) NOT NULL,
  `id_produto` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `item_pedido`
--

INSERT INTO `item_pedido` (`id_item`, `quantidade`, `preco_unitario`, `subtotal`, `id_pedido`, `id_produto`) VALUES
(3, 1, '215.90', '215.90', 3, 6),
(4, 1, '215.90', '215.90', 4, 6);

-- --------------------------------------------------------

--
-- Estrutura para tabela `marca`
--

CREATE TABLE `marca` (
  `id_marca` int(11) NOT NULL,
  `nome_marca` varchar(100) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `nota_fiscal`
--

CREATE TABLE `nota_fiscal` (
  `id_nota` bigint(20) NOT NULL,
  `numero` varchar(40) NOT NULL,
  `data_emissao` datetime NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `frete` decimal(10,2) NOT NULL DEFAULT 0.00,
  `valor_total` decimal(10,2) NOT NULL,
  `id_pedido` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `nota_fiscal`
--

INSERT INTO `nota_fiscal` (`id_nota`, `numero`, `data_emissao`, `subtotal`, `frete`, `valor_total`, `id_pedido`) VALUES
(1, 'OVT-20261130-00000001', '2026-11-30 18:02:19', '259.90', '4.99', '264.89', 1),
(2, 'OVT-20261130-00000002', '2026-11-30 18:04:48', '259.90', '4.99', '264.89', 2),
(3, 'OVT-20261130-00000003', '2026-11-30 14:26:07', '215.90', '4.99', '220.89', 3),
(4, 'OVT-20261130-00000004', '2026-11-30 14:26:26', '215.90', '4.99', '220.89', 4);

-- --------------------------------------------------------

--
-- Estrutura para tabela `pagamento`
--

CREATE TABLE `pagamento` (
  `id_pagamento` int(11) NOT NULL,
  `forma_pagamento` varchar(50) NOT NULL,
  `status_pagamento` varchar(50) NOT NULL,
  `valor_pago` decimal(10,2) NOT NULL,
  `data_pagamento` datetime NOT NULL,
  `id_pedido` int(11) NOT NULL,
  `cartao_numero` varchar(20) DEFAULT NULL,
  `cartao_nome` varchar(100) DEFAULT NULL,
  `cartao_validade` varchar(7) DEFAULT NULL,
  `cartao_cvv` varchar(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `pagamento`
--

INSERT INTO `pagamento` (`id_pagamento`, `forma_pagamento`, `status_pagamento`, `valor_pago`, `data_pagamento`, `id_pedido`, `cartao_numero`, `cartao_nome`, `cartao_validade`, `cartao_cvv`) VALUES
(1, 'CARTAO', 'Pendente', '264.89', '2026-11-30 18:02:19', 1, NULL, NULL, NULL, NULL),
(2, 'PIX', 'Pendente', '264.89', '2026-11-30 18:04:48', 2, NULL, NULL, NULL, NULL),
(3, 'BOLETO', 'Pendente', '220.89', '2026-11-30 14:26:07', 3, NULL, NULL, NULL, NULL),
(4, 'PIX', 'Pendente', '220.89', '2026-11-30 14:26:26', 4, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `pedido`
--

CREATE TABLE `pedido` (
  `id_pedido` int(11) NOT NULL,
  `data_pedido` datetime NOT NULL,
  `valor_total` decimal(10,2) NOT NULL,
  `status` varchar(20) NOT NULL,
  `id_cliente` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `pedido`
--

INSERT INTO `pedido` (`id_pedido`, `data_pedido`, `valor_total`, `status`, `id_cliente`) VALUES
(1, '2026-11-30 18:02:19', '264.89', 'Pendente', 2),
(2, '2026-11-30 18:04:48', '264.89', 'Pendente', 2),
(3, '2026-11-30 14:26:07', '220.89', 'Pendente', 4),
(4, '2026-11-30 14:26:26', '220.89', 'Pendente', 4);

-- --------------------------------------------------------

--
-- Estrutura para tabela `produto`
--

CREATE TABLE `produto` (
  `id_produto` int(11) NOT NULL,
  `nome` varchar(150) NOT NULL DEFAULT '',
  `sku` varchar(40) NOT NULL,
  `descricao` text NOT NULL,
  `preco` decimal(10,2) NOT NULL DEFAULT 0.00,
  `estoque` int(11) NOT NULL,
  `imagem` varchar(255) NOT NULL DEFAULT '',
  `id_categoria` int(11) NOT NULL,
  `id_marca` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `produto`
--

INSERT INTO `produto` (`id_produto`, `nome`, `sku`, `descricao`, `preco`, `estoque`, `imagem`, `id_categoria`, `id_marca`) VALUES
(2, 'Jaqueta Mclaren West Mercedes Retrô', 'OVT-233D9A8F37', 'Moletom 3 cabos, botões de pressão e ribana listrada. Produção própria em Franca/SP.', '215.90', 13, '6450d11540da22fc069d80596f683ec0.jpg', 2, NULL),
(3, 'Jaqueta Red Bull Racing Infiniti Retrô', 'OVT-4464B3942D', 'Moletom 3 cabos, botões de pressão e ribana listrada. Produção própria em Franca/SP.', '215.90', 15, 'cce763ba1d20ec24dc505f9d923b42c1.jpg', 2, NULL),
(4, 'Jaqueta Lótus JPS Retrô', 'OVT-2ABF4E30C9', 'Moletom 3 cabos, botões de pressão e ribana listrada. Produção própria em Franca/SP.', '215.90', 15, 'e02c370129b11d90d0cf89466b50a2ae.png', 2, NULL),
(5, 'Jaqueta McLaren Retrô 1988 - F1 Racing Jacket', 'OVT-B9C4499729', 'Tecido em Moletom 3 Cabos, botões de pressão e ribana listrada. As cores da McLaren de 1988, o ano do MP4/4. Produção própria em Franca/SP.', '215.90', 8, 'f4e4a8ef4d8798286606dec02c901c54.png', 2, NULL),
(6, 'Jaqueta Red Bull Racing Edição Especial Turquia 2021', 'OVT-BE10887AC7', 'Moletom 3 cabos, botões de pressão e ribana listrada. Produção própria em Franca/SP.', '215.90', 3, 'd3684b73c5bcd1ac92f25a40c1888ba6.jpg', 2, NULL),
(7, 'Jaqueta Audi Mônaco Edition 2026', 'OVT-1CD48C8CB4', 'Moletom 3 cabos, botões de pressão e ribana listrada. Produção própria em Franca/SP.', '215.90', 14, 'd4ddd0fc63c222e0dca6ea460ada27d3.jpg', 2, NULL),
(8, 'Boné Audi Gabriel Bortoleto F1 2026 Preto', 'OVT-4479310900', 'Boné Audi Gabriel Bortoleto F1 2026 Preto', '103.90', 15, '3e3269681e011a443a1345996a73c3da.jpg', 3, NULL),
(9, 'Camisa Polo Wlliams Retrô Rothmans Racing Branco', 'OVT-614643B0E6', 'Camisa polo em malha piquê de alta gramatura, gola estruturada com botões e costuras reforçadas. Produção própria em Franca/SP.', '111.93', 4, '1d1fa60496405ee8ec3c9b6c40f4656e.jpg', 2, NULL),
(10, 'Camisa Polo Mclaren West Mercedes Retrô Preta', 'OVT-A4537495A5', 'Camisa polo em malha piquê de alta gramatura, gola estruturada com botões e costuras reforçadas. Produção própria em Franca/SP.', '111.90', 9, '04369a59acfe55a1d87520f8babd0f10.jpg', 2, NULL),
(11, 'Camisa Polo Audi Equipe 2026 Edição Miami Preta', 'OVT-94C5CB14E0', 'Camisa polo em malha piquê de alta gramatura, gola estruturada com botões e costuras reforçadas. Produção própria em Franca/SP.', '111.90', 15, '6bc4adceff36a906158e853d8db3dcb4.jpg', 2, NULL),
(12, 'Camiseta Polo Red Bull Equipe Preto 2025', 'OVT-0BBB4EFF45', 'Camisa polo em malha piquê de alta gramatura, gola estruturada com botões e costuras reforçadas. Produção própria em Franca/SP.', '111.90', 3, 'd49aee67f7a241bd8a775f2cd6e59020.jpg', 2, NULL),
(13, 'Camiseta Oversized Democracia Retrô Off White Algodão', 'OVT-AB74411BD5', 'Camiseta oversized 100% algodão penteado de alta gramatura, caimento amplo. Costuras reforçadas, gola canelada e estampa em silk digital. Produção própria em Franca/SP.', '125.90', 6, '158fdf141e04a28c484ef830ba6f16bd.jpg', 2, NULL),
(14, 'Moletom Canguru Rafael Câmara Haas F1 2027', 'OVT-E204314EAA', 'Moletom canguru 50% algodão e 50% poliéster, 300 g, peluciado por dentro. Capuz forrado e punhos em ribana. Produção própria em Franca/SP.', '139.90', 11, 'ef78f63452cccd3ae92b2df85a43c8b1.jpg', 2, NULL),
(15, 'Moletom Canguru Gabriel Bortoleto Audi Singapura Edition 2026', 'OVT-DE11E5C83E', 'Moletom canguru 50% algodão e 50% poliéster, 300 g, peluciado por dentro. Capuz forrado e punhos em ribana. Produção própria em Franca/SP.', '139.90', 12, '5f66ad5eeb796ec701e65febd95cacb4.jpg', 2, NULL),
(16, 'Moletom Canguru Mercedes AMG 2026 Preto', 'OVT-AB3AC4407E', 'Moletom canguru 50% algodão e 50% poliéster, 300 g, peluciado por dentro. Capuz forrado e punhos em ribana. Produção própria em Franca/SP.', '139.90', 9, '63ca4cec950d46cb65d26516c5c3baba.jpg', 2, NULL),
(17, 'Moletom Canguru Gabriel Bortoleto Audi 2026 Cinza', 'OVT-1E54C73238', 'Moletom canguru 50% algodão e 50% poliéster, 300 g, peluciado por dentro. Capuz forrado e punhos em ribana. Produção própria em Franca/SP.', '129.90', 20, '29855981b52a36b1cd98c650b1cf63a6.jpg', 2, NULL),
(18, 'Capacete Max Verstappen GP de Las Vegas 2026 - Modelo em escala 1:4 - Vencedor', 'OVT-45516FA881', 'Feito para brilhar. Traga o espetáculo de Las Vegas para sua coleção com esta réplica em escala do capacete especial de Max Verstappen para o GP de Las Vegas de 2026. Inspirado nas luzes brilhantes e na atmosfera inconfundível da cidade, o design combina uma base azul profunda com um acabamento reluzente e detalhes prateados marcantes. Ilustrações inspiradas nos cassinos e no entretenimento de Las Vegas convivem com os elementos característicos de Max Verstappen, com gráficos e listras recriados com precisão, dando vida ao design original. Das vitórias em Grandes Prêmios à conquista de seu quarto Campeonato Mundial consecutivo em 2024, Las Vegas tem sido o cenário de momentos inesquecíveis na carreira de Max. Em seu retorno para o fim de semana de corrida de 2026, este capacete celebra essa conexão especial e traz um toque de glamour de Vegas para sua coleção.', '4999.90', 5, 'e8a92f6c1fee06b40a15436c942fd4c5.jpg', 4, NULL),
(19, 'Capacete de Max Verstappen da Red Bull Racing para a temporada de 2026 - Modelo em escala 1:4', 'OVT-9ED0393750', 'Capacete da Temporada de 2026. Inspirado no passado, presente e futuro da carreira de Max, este capacete representa anos de aprimoramento, ajustes e lutas para chegar onde ele está hoje. Criado com grande atenção aos detalhes, esta réplica em escala 1:4 do seu capacete de corrida apresenta uma viseira fumê, acolchoamento interno e quatro estrelas cromadas representando suas vitórias no campeonato mundial. Esta réplica é um momento congelado no tempo, sua carreira e conquistas prestes a atingir o ápice em 2026, uma peça verdadeiramente notável para a coleção de qualquer fã de memorabilia de Verstappen.', '4999.90', 5, '74986cb3ffd2ce85663764a9d2e999a6.jpg', 4, NULL),
(20, 'Scuderia Ferrari Lewis Hamilton 2026 Mônaco GP 1:5 Capacete modelo Looksmart', 'OVT-AA1BF62110', 'Tenha uma lembrança do seu piloto de F1 favorito e mostre seu apoio a Lewis Hamilton com este capacete em escala 1:5. Com todos os detalhes do GP de Mônaco de 2026, é um item de colecionador genuíno para os fãs e uma ótima maneira de recordar a temporada após o seu término.', '4999.90', 5, '7192ee753e5dd39a3898bc34f2825910.jpg', 4, NULL),
(21, 'Capacete McLaren Lando Norris Spark 1:5 para a temporada de 2026', 'OVT-20D4E0D1D2', 'Tenha uma lembrança do seu piloto de F1 favorito e mostre seu apoio a Lando Norris com este capacete em escala 1:5. Com todos os detalhes da temporada de GP de 2026, este é um item de colecionador indispensável para os fãs dedicados e uma ótima maneira de recordar a temporada depois que ela terminar.', '4999.90', 5, 'de57d7556a5b63f2ff2de04ae878bd10.jpg', 4, NULL),
(22, 'Capacete Scuderia Ferrari Charles Leclerc GP de Mônaco 2026, escala 1:5, modelo Looksmart', 'OVT-4C9F40E045', 'Guarde uma lembrança de um momento icônico da experiência da Fórmula 1. Uma recordação brilhante para relembrar momentos clássicos e também uma ótima peça de decoração.', '4999.90', 5, '80c625177a6eed282e1c7bb802b8f200.jpg', 4, NULL),
(23, 'LEGO® Technic Mercedes-AMG F1 W14 E Performance 42171', 'OVT-CB49CDE0C2', 'Pilotos de corrida chamam isso de \"estar no fluxo\". Um estado de superconcentração necessário para atingir velocidades estonteantes. Agora é a sua vez de entrar no fluxo e canalizar esse mesmo foco para construir um modelo LEGO® Technic™ do carro Mercedes-AMG F1 W14 E Performance (42171) da temporada de 2023. Desfrute de uma construção gratificante enquanto monta os detalhes deste modelo em escala 1:8 para adultos. Com detalhes autênticos da pintura, este modelo fica incrível de todos os ângulos, então celebre sua conquista colocando-o em exibição. Os recursos incluem direção que pode ser controlada pelo volante ou pelo botão no topo do carro. Remova a tampa do motor para revelar o diferencial e o motor de 6 cilindros com pistões móveis. Com incrível atenção aos detalhes, o modelo também apresenta uma asa retrátil inspirada no DRS do carro real. Este conjunto de construção do modelo Mercedes F1 para adultos é uma ótima ideia de presente para fãs de corrida que adoram conjuntos LEGO incríveis.', '560.90', 10, '0b851d499bb2cb516d16ffcd2380e0bc.jpg', 1, NULL),
(24, 'Scuderia Ferrari Lego - Technic', 'OVT-A934BA917E', 'Sinta a emoção das pistas enquanto constrói seu próprio modelo de carro de Fórmula 1 com este kit LEGO® Technic™ Ferrari SF-24 F1 para adultos. Este conjunto é uma ótima ideia de presente para fãs de automobilismo, oferecendo um projeto de construção envolvente enquanto você monta as funções realistas deste modelo de carro de F1 em escala 1:8. Desenvolva novas habilidades de engenharia enquanto constrói detalhes como a direção, a caixa de câmbio de 2 velocidades e os pneus impressos. Entre na zona DRS ajustando o aerofólio para cima e para baixo e, em seguida, remova a tampa do motor para examinar o motor V6 com o MGU-H girando. Imagine a emoção de uma disputa na última volta antes de exibir seu modelo como uma homenagem à sua paixão pela F1.', '560.90', 10, '04b0981419b0f8a45e66f214a400d255.png', 1, NULL),
(25, 'Lego Technic da Red Bull Racing', 'OVT-6E8A704A71', 'Imagine o rugido dos motores enquanto você constrói seu próprio kit de modelo LEGO® Technic™ Oracle Red Bull Racing RB20 F1. Desfrute do desafio ao montar os elementos e funções deste modelo de carro de F1 em escala 1:8, com sua pintura exclusiva, pneus impressos e detalhes autênticos. Posicione o carro usando o botão no teto ou o volante no cockpit antes de testar a suspensão dianteira e traseira. Examine a caixa de câmbio de 2 velocidades e o diferencial e remova a tampa do motor para ver o motor V6 com seus pistões móveis. Em seguida, ajuste o aerofólio para simular o DRS antes de exibir seu carro em homenagem à sua paixão pela F1.', '560.90', 10, '3969db30f8b615a1b92b319f929e7150.jpg', 1, NULL),
(26, 'Mochila Fórmula 1 - Preta', 'OVT-0EF13F9230', 'Leve seus pertences do dia a dia com a Mochila Fórmula 1. Uma escolha prática para ir ao trabalho, viajar ou sair para um passeio, ela traz um toque do automobilismo para sua rotina diária.', '100.00', 35, 'c509316b26892fb47f0fb8d66dd98007.jpg', 3, NULL),
(27, 'Bolsa com cordão Fórmula 1', 'OVT-0ADEDCC0AF', 'Mostre sua paixão por corridas com esta mochila de cordão da Fórmula 1. Feita de 100% algodão, ela é leve e resistente, perfeita para levar seus pertences para a pista ou para o dia a dia. O fechamento simples com cordão facilita o acesso aos seus itens essenciais, ao mesmo tempo que demonstra sua paixão inabalável pela Fórmula 1.', '50.90', 30, '5081cc4539227aa20f5b0e078010a5e6.jpg', 3, NULL),
(28, 'Bolsa de transporte Verstappen Racing', 'OVT-763ED461E5', 'Adicione um toque de estilo Verstappen Racing ao seu dia a dia com esta sacola. Com o emblema característico de Max e texto em negrito, é o símbolo perfeito da sua paixão pelos seus esforços e conquistas, que você pode levar para qualquer lugar.', '50.90', 20, 'e029b6b7896e1bbd7c23881e2479fb2f.png', 3, NULL),
(29, 'Chaveiro emborrachado de Fórmula 1', 'OVT-AD3E766ACB', 'Que lembrança mais apropriada poderia haver para um fã de Fórmula 1? Dê um toque do espírito das corridas às suas chaves com esta lembrança incrível e leve seu amor pela categoria para onde quer que você vá.', '9.99', 50, 'a81d7e547a0aa7d666aa002735fcf357.jpg', 3, NULL),
(30, 'Chaveiro Fórmula 1 X Disney Monza 2026 Carros - Multicolorido', 'OVT-03131EFEE6', 'Incorpore a coleção Fórmula 1 X Disney Monza 2026 Cars à sua rotina diária com este chaveiro. Feito de liga de zinco resistente, ele foi projetado para ser usado em chaves, bolsas ou junto com seus outros itens essenciais para o dia da corrida. Com detalhes exclusivos da Fórmula 1 X Disney Monza 2026 Cars, ele une o automobilismo e o filme Carros da Disney Pixar em um acessório colecionável compacto.', '15.99', 35, 'caf52b76d22a1148cad49e922df44f3c.jpg', 3, NULL),
(31, 'Cordão McLaren', 'OVT-B997BCBDF2', 'Mostre seu apoio à equipe McLaren durante toda a temporada de 2026 e além com este produto oficial da equipe. O logotipo e as cores inconfundíveis da McLaren são exibidos com destaque para que você possa sempre escolher um símbolo da sua equipe de corrida favorita para acompanhá-lo aonde quer que vá.', '9.99', 40, 'c72f7373cf3b6a584c64c387f9aef5e7.png', 3, NULL),
(32, 'Cordão da Scuderia Ferrari', 'OVT-5CFC26D9E3', 'Mantenha seus itens essenciais sempre à mão com o cordão da Scuderia Ferrari. Perfeito para dias de corrida ou para o uso diário, ele permite que você leve um pedaço do paddock para onde quer que vá. Feito com uma mistura de materiais duráveis, ele foi projetado para suportar as exigências do estilo de vida da Fórmula 1, enquanto sua construção trançada proporciona um acabamento de alta qualidade e agradável ao toque.', '9.99', 40, '87bb243c36c9bdf8f270ae8bf26e885c.jpg', 3, NULL),
(33, 'Chaveiro com capacete de Ayrton Senna', 'OVT-16FAEC7443', 'Na história da Fórmula 1, Ayrton Senna permanece como o padrão pelo qual todos os outros são medidos. Represente seu legado e seu impacto duradouro no mais alto nível do automobilismo com este chaveiro.', '20.90', 15, '076197d4f5b2f7c7697a7b7e7c5d4c0a.jpg', 3, NULL);

--
-- Índices de tabelas apagadas
--

--
-- Índices de tabela `administrador`
--
ALTER TABLE `administrador`
  ADD PRIMARY KEY (`id_admin`),
  ADD UNIQUE KEY `uk_administrador_email` (`email`);

--
-- Índices de tabela `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`id_categoria`);

--
-- Índices de tabela `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`id_cliente`);

--
-- Índices de tabela `funcionario`
--
ALTER TABLE `funcionario`
  ADD PRIMARY KEY (`id_funcionario`),
  ADD UNIQUE KEY `uk_funcionario_email` (`email`);

--
-- Índices de tabela `item_nota_fiscal`
--
ALTER TABLE `item_nota_fiscal`
  ADD PRIMARY KEY (`id_item_nota`),
  ADD KEY `idx_item_nota` (`id_nota`);

--
-- Índices de tabela `item_pedido`
--
ALTER TABLE `item_pedido`
  ADD PRIMARY KEY (`id_item`),
  ADD KEY `idx_item_pedido` (`id_pedido`),
  ADD KEY `idx_item_produto` (`id_produto`);

--
-- Índices de tabela `marca`
--
ALTER TABLE `marca`
  ADD PRIMARY KEY (`id_marca`);

--
-- Índices de tabela `nota_fiscal`
--
ALTER TABLE `nota_fiscal`
  ADD PRIMARY KEY (`id_nota`),
  ADD UNIQUE KEY `uk_nota_numero` (`numero`),
  ADD UNIQUE KEY `uk_nota_pedido` (`id_pedido`);

--
-- Índices de tabela `pagamento`
--
ALTER TABLE `pagamento`
  ADD PRIMARY KEY (`id_pagamento`),
  ADD KEY `idx_pagamento_pedido` (`id_pedido`);

--
-- Índices de tabela `pedido`
--
ALTER TABLE `pedido`
  ADD PRIMARY KEY (`id_pedido`),
  ADD KEY `idx_pedido_cliente` (`id_cliente`);

--
-- Índices de tabela `produto`
--
ALTER TABLE `produto`
  ADD PRIMARY KEY (`id_produto`),
  ADD UNIQUE KEY `uk_produto_sku` (`sku`),
  ADD KEY `idx_produto_categoria` (`id_categoria`),
  ADD KEY `idx_produto_marca` (`id_marca`);

--
-- AUTO_INCREMENT de tabelas apagadas
--

--
-- AUTO_INCREMENT de tabela `administrador`
--
ALTER TABLE `administrador`
  MODIFY `id_admin` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `cliente`
--
ALTER TABLE `cliente`
  MODIFY `id_cliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `funcionario`
--
ALTER TABLE `funcionario`
  MODIFY `id_funcionario` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `item_nota_fiscal`
--
ALTER TABLE `item_nota_fiscal`
  MODIFY `id_item_nota` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `item_pedido`
--
ALTER TABLE `item_pedido`
  MODIFY `id_item` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `marca`
--
ALTER TABLE `marca`
  MODIFY `id_marca` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `nota_fiscal`
--
ALTER TABLE `nota_fiscal`
  MODIFY `id_nota` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `pagamento`
--
ALTER TABLE `pagamento`
  MODIFY `id_pagamento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `pedido`
--
ALTER TABLE `pedido`
  MODIFY `id_pedido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `produto`
--
ALTER TABLE `produto`
  MODIFY `id_produto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- Restrições para dumps de tabelas
--

--
-- Restrições para tabelas `item_nota_fiscal`
--
ALTER TABLE `item_nota_fiscal`
  ADD CONSTRAINT `fk_item_nota` FOREIGN KEY (`id_nota`) REFERENCES `nota_fiscal` (`id_nota`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `item_pedido`
--
ALTER TABLE `item_pedido`
  ADD CONSTRAINT `fk_item_pedido_pedido` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_item_pedido_produto` FOREIGN KEY (`id_produto`) REFERENCES `produto` (`id_produto`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `nota_fiscal`
--
ALTER TABLE `nota_fiscal`
  ADD CONSTRAINT `fk_nota_pedido` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `pagamento`
--
ALTER TABLE `pagamento`
  ADD CONSTRAINT `fk_pagamento_pedido` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `pedido`
--
ALTER TABLE `pedido`
  ADD CONSTRAINT `fk_pedido_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `produto`
--
ALTER TABLE `produto`
  ADD CONSTRAINT `fk_produto_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id_categoria`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_produto_marca` FOREIGN KEY (`id_marca`) REFERENCES `marca` (`id_marca`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
