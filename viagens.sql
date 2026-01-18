-- Banco de dados criado a partir das anotações (arquivo 'Anotações DB')


-- phpMyAdmin SQL Dump
-- version 4.9.1
-- https://www.phpmyadmin.net/
--
-- Host: mariadb-206839-db.mariadb-206839:10110
-- Tempo de geração: 13-Jan-2026 às 13:55
-- Versão do servidor: 11.1.2-MariaDB-1:11.1.2+maria~ubu2004
-- versão do PHP: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `viagens`
--

-- --------------------------------------------------------

--
-- Estrutura da tabela `destinos`
--

CREATE TABLE `destinos` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL COMMENT 'nome do destino',
  `descricao` varchar(255) NOT NULL COMMENT 'descrição do destino'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `destinos`
--

INSERT INTO `destinos` (`id`, `nome`, `descricao`) VALUES
(2, 'Praia branca', 'Águas cristalinas'),
(3, 'Praia de São Vicente', 'Boa localização'),
(4, 'Praia de Santos', 'Cachoeira próxima');

-- --------------------------------------------------------

--
-- Estrutura da tabela `reservas`
--

CREATE TABLE `reservas` (
  `id` int(11) NOT NULL,
  `id_usuario` int(11) DEFAULT NULL COMMENT 'referência ao id do usuário que fez a reserva',
  `id_destino` int(11) DEFAULT NULL COMMENT 'referÊncia ao id do distino da reserva',
  `data` date DEFAULT NULL COMMENT 'data da reserva',
  `status` varchar(255) DEFAULT 'pendente' COMMENT 'status da reserva (confirmada, pendente, cancelada, etc)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `reservas`
--

INSERT INTO `reservas` (`id`, `id_usuario`, `id_destino`, `data`, `status`) VALUES
(1, 1, 1, '2026-01-12', 'pendente'),
(2, 2, 2, '2026-01-16', 'cancelada'),
(3, 3, 3, '2026-01-10', 'confirmada'),
(4, 4, 4, '2026-01-28', 'cancelada');

-- --------------------------------------------------------

--
-- Estrutura da tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL COMMENT 'nome do usuário',
  `email` varchar(100) NOT NULL COMMENT 'e-mail do usuário',
  `data_nascimento` date NOT NULL COMMENT 'dsata de nascimento de usuário',
  `rua` varchar(100) DEFAULT NULL,
  `numero` varchar(50) DEFAULT NULL,
  `cidade` varchar(50) DEFAULT NULL,
  `estado` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `usuarios`
--

INSERT INTO `usuarios` (`id`, `nome`, `email`, `data_nascimento`, `rua`, `numero`, `cidade`, `estado`) VALUES
(1, 'Agatha', 'agatha@agatha.com', '2007-01-28', 'Rua Estevão Gascon - Jaragua', 'Rua Estevão Gascon - Jaragua', 'Rua Estevão Gascon - Jaragua', 'Rua Estevão Gascon - Jaragua'),
(2, 'Afonso', 'afonso@afonso.com', '2000-09-29', 'Rua das Flores - Vila Clarice', 'Rua das Flores - Vila Clarice', 'Rua das Flores - Vila Clarice', 'Rua das Flores - Vila Clarice'),
(3, 'Claúdia', 'claudia@claudia.com', '2004-03-19', 'Rua Tito - Lapa', 'Rua Tito - Lapa', 'Rua Tito - Lapa', 'Rua Tito - Lapa'),
(4, 'Roberto', 'roberto@roberto.com', '1999-12-05', 'Rua Americana - Barra Funda', 'Rua Americana - Barra Funda', 'Rua Americana - Barra Funda', 'Rua Americana - Barra Funda');

--
-- Índices para tabelas despejadas
--

--
-- Índices para tabela `destinos`
--
ALTER TABLE `destinos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nome` (`nome`);

--
-- Índices para tabela `reservas`
--
ALTER TABLE `reservas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_usuarios` (`id_usuario`),
  ADD KEY `fk_reservas_destinos` (`id_destino`);

--
-- Índices para tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_nome` (`nome`);

--
-- AUTO_INCREMENT de tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `destinos`
--
ALTER TABLE `destinos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `reservas`
--
ALTER TABLE `reservas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Restrições para despejos de tabelas
--

--
-- Limitadores para a tabela `reservas`
--
ALTER TABLE `reservas`
  ADD CONSTRAINT `fk_desrinos` FOREIGN KEY (`id_destino`) REFERENCES `reservas` (`id`),
  ADD CONSTRAINT `fk_reservas_destinos` FOREIGN KEY (`id_destino`) REFERENCES `reservas` (`id`),
  ADD CONSTRAINT `fk_reservas_usuarios` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id`),
  ADD CONSTRAINT `fk_usuarios` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
