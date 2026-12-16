USE OUTATIME;
GO

CREATE TABLE Персонажи (
    КодПерсонажа INT IDENTITY(1,1) PRIMARY KEY,
    Имя NVARCHAR(50) NOT NULL,
    Фамилия NVARCHAR(50) NOT NULL,
    ГодРождения INT NULL
);

CREATE TABLE МашиныВремени (
    КодМашины INT IDENTITY(1,1) PRIMARY KEY,
    Название NVARCHAR(100) NOT NULL,
    ИсточникЭнергии NVARCHAR(100) NULL
);

CREATE TABLE Локации (
    КодЛокации INT IDENTITY(1,1) PRIMARY KEY,
    Название NVARCHAR(100) NOT NULL,
    Город NVARCHAR(50) NULL
);

CREATE TABLE Путешествия (
    КодПутешествия INT IDENTITY(1,1) PRIMARY KEY,
    КодПерсонажа INT NOT NULL,
    КодМашины INT NOT NULL,
    КодЛокации INT NOT NULL,
    ДатаОтправления DATE NOT NULL,
    ДатаПрибытия DATE NOT NULL
);

CREATE TABLE События (
    КодСобытия INT IDENTITY(1,1) PRIMARY KEY,
    Название NVARCHAR(150) NOT NULL,
    ДатаСобытия DATE NULL,
    КодЛокации INT NOT NULL
);

CREATE TABLE Предметы (
    КодПредмета INT IDENTITY(1,1) PRIMARY KEY,
    Название NVARCHAR(100) NOT NULL,
    ГодПроисхождения INT NULL,
    КодПерсонажа INT NOT NULL
);
