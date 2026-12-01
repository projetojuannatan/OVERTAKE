
-- =====================================================
-- BANCO DE DADOS: OVERTAKE
-- MariaDB 10.4
-- Projeto OVERTAKE
-- =====================================================

CREATE DATABASE IF NOT EXISTS `overtake`;
USE `overtake`;

SET FOREIGN_KEY_CHECKS = 0;

-- =====================================================
-- 1. CATEGORIA (ESTRUTURA ORIGINAL)
-- =====================================================

CREATE TABLE IF NOT EXISTS `categoria` (
    `id_categoria` INT(11) NOT NULL,
    `nome_categoria` VARCHAR(100) NOT NULL,
    `descricao` TEXT NOT NULL,
    PRIMARY KEY (`id_categoria`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- =====================================================
-- 2. CLIENTE (ESTRUTURA ORIGINAL)
-- =====================================================

CREATE TABLE IF NOT EXISTS `cliente` (
    `id_cliente` INT(11) NOT NULL AUTO_INCREMENT,
    `nome` VARCHAR(100) NOT NULL,
    `email` VARCHAR(100) NOT NULL,
    `senha` VARCHAR(255) NOT NULL,
    `telefone` VARCHAR(20) NOT NULL,
    `endereco` VARCHAR(255) NOT NULL,
    `data_cadastro` DATETIME NOT NULL,
    PRIMARY KEY (`id_cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- =====================================================
-- 3. MARCA
-- =====================================================

CREATE TABLE IF NOT EXISTS `marca` (
    `id_marca` INT(11) NOT NULL AUTO_INCREMENT,
    `nome_marca` VARCHAR(100) NOT NULL DEFAULT '',
    PRIMARY KEY (`id_marca`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================
-- 4. ADMINISTRADOR
-- =====================================================
CREATE TABLE IF NOT EXISTS `administrador` (
    `id_admin` INT(11) NOT NULL AUTO_INCREMENT,
    `nome` VARCHAR(100) NOT NULL,
    `email` VARCHAR(100) NOT NULL,
    `senha` VARCHAR(255) NOT NULL,
    `data_cadastro` DATETIME NOT NULL,
    PRIMARY KEY (`id_admin`),
    UNIQUE KEY `uk_administrador_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================
-- 5. FUNCIONARIO
-- =====================================================

CREATE TABLE IF NOT EXISTS `funcionario` (
    `id_funcionario` INT(11) NOT NULL AUTO_INCREMENT,
    `nome` VARCHAR(100) NOT NULL,
    `email` VARCHAR(100) NOT NULL,
    `senha` VARCHAR(255) NOT NULL,
    `telefone` VARCHAR(20) NOT NULL,
    `cargo` VARCHAR(50) NOT NULL,
    `data_admissao` DATE NOT NULL,
    `status` VARCHAR(20) NOT NULL DEFAULT 'Ativo',
    PRIMARY KEY (`id_funcionario`),
    UNIQUE KEY `uk_funcionario_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================
-- 5. PRODUTO
-- =====================================================

CREATE TABLE IF NOT EXISTS `produto` (
    `id_produto` INT(11) NOT NULL AUTO_INCREMENT,
    `nome` VARCHAR(150) NOT NULL DEFAULT '',
    `sku` VARCHAR(40) NOT NULL,
    `descricao` TEXT NOT NULL,
    `preco` DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    `estoque` INT(11) NOT NULL,
    `imagem` VARCHAR(255) NOT NULL DEFAULT '',
    `id_categoria` INT(11) NOT NULL,
    `id_marca` INT(11) NULL,
    PRIMARY KEY (`id_produto`),
    UNIQUE KEY `uk_produto_sku` (`sku`),
    KEY `idx_produto_categoria` (`id_categoria`),
    KEY `idx_produto_marca` (`id_marca`),
    CONSTRAINT `fk_produto_categoria`
        FOREIGN KEY (`id_categoria`)
        REFERENCES `categoria` (`id_categoria`)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT `fk_produto_marca`
        FOREIGN KEY (`id_marca`)
        REFERENCES `marca` (`id_marca`)
        ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================
-- 6. PEDIDO
-- =====================================================

CREATE TABLE IF NOT EXISTS `pedido` (
    `id_pedido` INT(11) NOT NULL AUTO_INCREMENT,
    `data_pedido` DATETIME NOT NULL,
    `valor_total` DECIMAL(10,2) NOT NULL,
    `status` VARCHAR(20) NOT NULL,
    `id_cliente` INT(11) NOT NULL,
    PRIMARY KEY (`id_pedido`),
    KEY `idx_pedido_cliente` (`id_cliente`),
    CONSTRAINT `fk_pedido_cliente`
        FOREIGN KEY (`id_cliente`)
        REFERENCES `cliente` (`id_cliente`)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================
-- 7. ITEM_PEDIDO
-- =====================================================

CREATE TABLE IF NOT EXISTS `item_pedido` (
    `id_item` INT(11) NOT NULL AUTO_INCREMENT,
    `quantidade` INT(11) NOT NULL,
    `preco_unitario` DECIMAL(10,2) NOT NULL,
    `subtotal` DECIMAL(10,2) NOT NULL,
    `id_pedido` INT(11) NOT NULL,
    `id_produto` INT(11) NOT NULL,
    PRIMARY KEY (`id_item`),
    KEY `idx_item_pedido` (`id_pedido`),
    KEY `idx_item_produto` (`id_produto`),
    CONSTRAINT `fk_item_pedido_pedido`
        FOREIGN KEY (`id_pedido`)
        REFERENCES `pedido` (`id_pedido`)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT `fk_item_pedido_produto`
        FOREIGN KEY (`id_produto`)
        REFERENCES `produto` (`id_produto`)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================
-- 8. PAGAMENTO
-- =====================================================

CREATE TABLE IF NOT EXISTS `pagamento` (
    `id_pagamento` INT(11) NOT NULL AUTO_INCREMENT,
    `forma_pagamento` VARCHAR(50) NOT NULL,
    `status_pagamento` VARCHAR(50) NOT NULL,
    `valor_pago` DECIMAL(10,2) NOT NULL,
    `data_pagamento` DATETIME NOT NULL,
    `id_pedido` INT(11) NOT NULL,
    `cartao_numero` VARCHAR(20) DEFAULT NULL,
    `cartao_nome` VARCHAR(100) DEFAULT NULL,
    `cartao_validade` VARCHAR(7) DEFAULT NULL,
    `cartao_cvv` VARCHAR(4) DEFAULT NULL,
    PRIMARY KEY (`id_pagamento`),
    KEY `idx_pagamento_pedido` (`id_pedido`),
    CONSTRAINT `fk_pagamento_pedido`
        FOREIGN KEY (`id_pedido`)
        REFERENCES `pedido` (`id_pedido`)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================
-- 9. NOTA FISCAL / RECIBO DO PEDIDO (documento interno)
-- =====================================================
CREATE TABLE IF NOT EXISTS `nota_fiscal` (
    `id_nota` BIGINT NOT NULL AUTO_INCREMENT,
    `numero` VARCHAR(40) NOT NULL,
    `data_emissao` DATETIME NOT NULL,
    `subtotal` DECIMAL(10,2) NOT NULL,
    `frete` DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    `valor_total` DECIMAL(10,2) NOT NULL,
    `id_pedido` INT(11) NOT NULL,
    PRIMARY KEY (`id_nota`),
    UNIQUE KEY `uk_nota_numero` (`numero`),
    UNIQUE KEY `uk_nota_pedido` (`id_pedido`),
    CONSTRAINT `fk_nota_pedido` FOREIGN KEY (`id_pedido`)
        REFERENCES `pedido` (`id_pedido`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `item_nota_fiscal` (
    `id_item_nota` BIGINT NOT NULL AUTO_INCREMENT,
    `sku` VARCHAR(40) NOT NULL,
    `descricao` VARCHAR(255) NOT NULL,
    `quantidade` INT NOT NULL,
    `valor_unitario` DECIMAL(10,2) NOT NULL,
    `subtotal` DECIMAL(10,2) NOT NULL,
    `id_nota` BIGINT NOT NULL,
    PRIMARY KEY (`id_item_nota`),
    KEY `idx_item_nota` (`id_nota`),
    CONSTRAINT `fk_item_nota` FOREIGN KEY (`id_nota`)
        REFERENCES `nota_fiscal` (`id_nota`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================
-- FINALIZAÇÃO
-- =====================================================

SET FOREIGN_KEY_CHECKS = 1;

-- VERIFICAR TABELAS CRIADAS
USE `overtake`;

SHOW TABLES;

-- =====================================================
-- MIGRAÇÃO PARA BANCO JÁ EXISTENTE (execute uma única vez,
-- somente se a coluna sku ainda não existir):
-- ALTER TABLE produto ADD COLUMN sku VARCHAR(40) NULL AFTER nome;
-- UPDATE produto SET sku = CONCAT('OVT-', LPAD(id_produto, 6, '0')) WHERE sku IS NULL OR sku = '';
-- ALTER TABLE produto MODIFY sku VARCHAR(40) NOT NULL;
-- ALTER TABLE produto ADD UNIQUE KEY uk_produto_sku (sku);
-- Execute também os CREATE TABLE nota_fiscal e item_nota_fiscal acima.
-- =====================================================
