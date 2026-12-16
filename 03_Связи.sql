USE OUTATIME;
GO

ALTER TABLE Путешествия
ADD FOREIGN KEY (КодПерсонажа) REFERENCES Персонажи(КодПерсонажа);

ALTER TABLE Путешествия
ADD FOREIGN KEY (КодМашины) REFERENCES МашиныВремени(КодМашины);

ALTER TABLE Путешествия
ADD FOREIGN KEY (КодЛокации) REFERENCES Локации(КодЛокации);

ALTER TABLE События
ADD FOREIGN KEY (КодЛокации) REFERENCES Локации(КодЛокации);

ALTER TABLE Предметы
ADD FOREIGN KEY (КодПерсонажа) REFERENCES Персонажи(КодПерсонажа);
