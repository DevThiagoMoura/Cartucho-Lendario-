-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: cartucho_lendario
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Dumping data for table `fornecedores`
--

LOCK TABLES `fornecedores` WRITE;
/*!40000 ALTER TABLE `fornecedores` DISABLE KEYS */;
INSERT INTO `fornecedores` (`Id`, `Nome`, `Cnpj`, `Email`, `Telefone`, `Cidade`) VALUES (1,'Retro Games Distribuidora','12.345.678/0001-90','contato@retrogames.com.br','(11) 98765-4321','São Paulo');
INSERT INTO `fornecedores` (`Id`, `Nome`, `Cnpj`, `Email`, `Telefone`, `Cidade`) VALUES (2,'Pixel Import','98.765.432/0001-10','vendas@pixelimport.com.br','(21) 3333-4444','Rio de Janeiro');
/*!40000 ALTER TABLE `fornecedores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `videogames`
--

LOCK TABLES `videogames` WRITE;
/*!40000 ALTER TABLE `videogames` DISABLE KEYS */;
INSERT INTO `videogames` (`Id`, `Nome`, `Fabricante`, `AnoLancamento`, `Preco`, `Estoque`, `Condicao`, `Raro`, `ImagemUrl`) VALUES (1,'PlayStation','Sony',1994,899.90,2,'Usado',1,'/imagens/playstation.png');
INSERT INTO `videogames` (`Id`, `Nome`, `Fabricante`, `AnoLancamento`, `Preco`, `Estoque`, `Condicao`, `Raro`, `ImagemUrl`) VALUES (2,'PlayStation 2','Sony',2000,799.90,3,'Seminovo',0,'/imagens/playstation-2.png');
INSERT INTO `videogames` (`Id`, `Nome`, `Fabricante`, `AnoLancamento`, `Preco`, `Estoque`, `Condicao`, `Raro`, `ImagemUrl`) VALUES (3,'PlayStation 3','Sony',2006,1199.00,4,'Seminovo',0,'/imagens/playstation-3.png');
INSERT INTO `videogames` (`Id`, `Nome`, `Fabricante`, `AnoLancamento`, `Preco`, `Estoque`, `Condicao`, `Raro`, `ImagemUrl`) VALUES (4,'PlayStation 4','Sony',2013,2199.00,5,'Seminovo',0,'/imagens/playstation-4.png');
INSERT INTO `videogames` (`Id`, `Nome`, `Fabricante`, `AnoLancamento`, `Preco`, `Estoque`, `Condicao`, `Raro`, `ImagemUrl`) VALUES (5,'Super Nintendo','Nintendo',1990,999.90,1,'Usado',1,'/imagens/super-nintendo.png');
INSERT INTO `videogames` (`Id`, `Nome`, `Fabricante`, `AnoLancamento`, `Preco`, `Estoque`, `Condicao`, `Raro`, `ImagemUrl`) VALUES (6,'Nintendo 64','Nintendo',1996,1299.90,1,'Usado',1,'/imagens/nintendo-64.png');
INSERT INTO `videogames` (`Id`, `Nome`, `Fabricante`, `AnoLancamento`, `Preco`, `Estoque`, `Condicao`, `Raro`, `ImagemUrl`) VALUES (7,'Xbox','Microsoft',2001,699.90,2,'Usado',0,'/imagens/xbox.png');
/*!40000 ALTER TABLE `videogames` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `jogos`
--

LOCK TABLES `jogos` WRITE;
/*!40000 ALTER TABLE `jogos` DISABLE KEYS */;
INSERT INTO `jogos` (`Id`, `Titulo`, `Genero`, `AnoLancamento`, `Preco`, `Estoque`, `Condicao`, `Raro`, `Descricao`, `ImagemUrl`, `VideogameId`, `FornecedorId`) VALUES (1,'Grand Theft Auto: San Andreas','Ação',2004,349.90,2,'Seminovo',1,NULL,'/imagens/gta-san-andreas.jpg',2,1);
INSERT INTO `jogos` (`Id`, `Titulo`, `Genero`, `AnoLancamento`, `Preco`, `Estoque`, `Condicao`, `Raro`, `Descricao`, `ImagemUrl`, `VideogameId`, `FornecedorId`) VALUES (2,'Mortal Kombat','Luta',1993,289.90,1,'Usado',1,NULL,'/imagens/mortal-kombat.jpg',5,1);
INSERT INTO `jogos` (`Id`, `Titulo`, `Genero`, `AnoLancamento`, `Preco`, `Estoque`, `Condicao`, `Raro`, `Descricao`, `ImagemUrl`, `VideogameId`, `FornecedorId`) VALUES (3,'Batman: Arkham Knight','Ação',2015,79.90,8,'Novo',0,NULL,'/imagens/batman-arkham-knight.jpg',4,2);
INSERT INTO `jogos` (`Id`, `Titulo`, `Genero`, `AnoLancamento`, `Preco`, `Estoque`, `Condicao`, `Raro`, `Descricao`, `ImagemUrl`, `VideogameId`, `FornecedorId`) VALUES (4,'The Legend of Zelda: Ocarina of Time','Aventura',1998,499.90,1,'Usado',1,NULL,'/imagens/zelda-ocarina-of-time.jpg',6,1);
INSERT INTO `jogos` (`Id`, `Titulo`, `Genero`, `AnoLancamento`, `Preco`, `Estoque`, `Condicao`, `Raro`, `Descricao`, `ImagemUrl`, `VideogameId`, `FornecedorId`) VALUES (5,'Super Mario 64','Plataforma',1996,389.90,0,'Usado',1,NULL,'/imagens/super-mario-64.png',6,1);
INSERT INTO `jogos` (`Id`, `Titulo`, `Genero`, `AnoLancamento`, `Preco`, `Estoque`, `Condicao`, `Raro`, `Descricao`, `ImagemUrl`, `VideogameId`, `FornecedorId`) VALUES (6,'The Last of Us','Ação',2013,99.90,4,'Seminovo',0,NULL,'/imagens/the-last-of-us.jpg',3,2);
INSERT INTO `jogos` (`Id`, `Titulo`, `Genero`, `AnoLancamento`, `Preco`, `Estoque`, `Condicao`, `Raro`, `Descricao`, `ImagemUrl`, `VideogameId`, `FornecedorId`) VALUES (7,'God of War','Ação',2018,119.90,6,'Novo',0,NULL,'/imagens/god-of-war.jpg',4,2);
INSERT INTO `jogos` (`Id`, `Titulo`, `Genero`, `AnoLancamento`, `Preco`, `Estoque`, `Condicao`, `Raro`, `Descricao`, `ImagemUrl`, `VideogameId`, `FornecedorId`) VALUES (8,'Red Dead Redemption 2','Aventura',2018,129.90,6,'Novo',0,NULL,'/imagens/red-dead-redemption-2.jpg',4,2);
INSERT INTO `jogos` (`Id`, `Titulo`, `Genero`, `AnoLancamento`, `Preco`, `Estoque`, `Condicao`, `Raro`, `Descricao`, `ImagemUrl`, `VideogameId`, `FornecedorId`) VALUES (9,'Final Fantasy VII','RPG',1997,599.90,1,'Usado',1,NULL,'/imagens/final-fantasy-vii.jpg',1,1);
INSERT INTO `jogos` (`Id`, `Titulo`, `Genero`, `AnoLancamento`, `Preco`, `Estoque`, `Condicao`, `Raro`, `Descricao`, `ImagemUrl`, `VideogameId`, `FornecedorId`) VALUES (10,'Halo: Combat Evolved','Tiro',2001,199.90,2,'Usado',1,NULL,'/imagens/halo-combat-evolved.jpg',7,1);
/*!40000 ALTER TABLE `jogos` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-01 18:39:54
