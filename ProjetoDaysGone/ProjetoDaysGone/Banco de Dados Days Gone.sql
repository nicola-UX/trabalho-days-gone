Create Database daysgonebd CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

Use daysgonebd;

CREATE TABLE Sobrevivente (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(50) NOT NULL,
  email VARCHAR(55) NOT NULL,
  R1 INT NOT NULL,
  R2 INT NOT NULL,
  R3 INT NOT NULL,
  R4 INT NOT NULL,
  R5 INT NOT NULL,
  R6 INT NOT NULL,
  R7 INT NOT NULL,
  R8 INT NOT NULL
);

Select *
From Sobrevivente;
