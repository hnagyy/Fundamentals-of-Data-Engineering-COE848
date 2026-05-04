PRAGMA foreign_keys=OFF;
BEGIN TRANSACTION;
CREATE TABLE Users (
    UserID INTEGER PRIMARY KEY AUTOINCREMENT,
    Name VARCHAR(255) NOT NULL,
    Email VARCHAR(255)
);
INSERT INTO Users VALUES(1,'Alex Chen','alex@email.com');
INSERT INTO Users VALUES(2,'Maria Lopez','maria@email.com');
INSERT INTO Users VALUES(3,'David Park','david@email.com');
INSERT INTO Users VALUES(4,'Sara Kim','sara@email.com');
INSERT INTO Users VALUES(5,'James Patel','james@email.com');
INSERT INTO Users VALUES(6,'Emma Brown','emma@email.com');
INSERT INTO Users VALUES(7,'Liam Scott','liam@email.com');
INSERT INTO Users VALUES(8,'Olivia Green','olivia@email.com');
INSERT INTO Users VALUES(9,'Noah White','noah@email.com');
INSERT INTO Users VALUES(10,'Sophia Lee','sophia@email.com');
INSERT INTO Users VALUES(11,'Habiba','test@email.com');
INSERT INTO Users VALUES(14,'Walid Soliman','walidSoliman@hotmail.com');
INSERT INTO Users VALUES(15,'Sebastian Hanks','SebHanks@gmail.com');
CREATE TABLE ReadingResource (
    ResourceID INTEGER PRIMARY KEY AUTOINCREMENT,
    UserID INT NOT NULL,
    Title VARCHAR(255) NOT NULL,
    Author VARCHAR(255),
    PublicationYear INT,
    ResourceType VARCHAR(100),
    PageCount INT,
    AverageRating REAL,
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);
INSERT INTO ReadingResource VALUES(1,1,'Atomic Habits','James Clear',2018,'Book',320,NULL);
INSERT INTO ReadingResource VALUES(2,1,'Deep Work','Cal Newport',2016,'Book',296,NULL);
INSERT INTO ReadingResource VALUES(3,1,'The Hobbit','J.R.R. Tolkien',1937,'Book',310,NULL);
INSERT INTO ReadingResource VALUES(4,1,'Silent Spring','Rachel Carson',1962,'Book',368,NULL);
INSERT INTO ReadingResource VALUES(5,1,'Sherlock Holmes','Arthur Conan Doyle',1892,'Book',350,NULL);
INSERT INTO ReadingResource VALUES(6,1,'Clean Code','Robert Martin',2008,'Book',464,NULL);
INSERT INTO ReadingResource VALUES(7,1,'Sapiens','Yuval Noah Harari',2011,'Book',443,NULL);
INSERT INTO ReadingResource VALUES(8,1,'The Lean Startup','Eric Ries',2011,'Book',336,NULL);
INSERT INTO ReadingResource VALUES(9,1,'Meditations','Marcus Aurelius',180,'Book',254,NULL);
INSERT INTO ReadingResource VALUES(10,1,'Brief History of Time','Stephen Hawking',1988,'Book',212,NULL);
INSERT INTO ReadingResource VALUES(11,1,'Harry Potter and the Philosophers Stone','J. K. Rowling',1997,'Book',100,NULL);
INSERT INTO ReadingResource VALUES(12,1,'Me Before You','Jojo Moyes',2012,'Book',100,NULL);
INSERT INTO ReadingResource VALUES(13,1,'It Ends With Us','Colleen Hoover',2024,'Book',100,NULL);
CREATE TABLE GenreOrTopic (
    GenreID INTEGER PRIMARY KEY AUTOINCREMENT,
    Name VARCHAR(100) NOT NULL UNIQUE
);
INSERT INTO GenreOrTopic VALUES(1,'Productivity');
INSERT INTO GenreOrTopic VALUES(2,'Psychology');
INSERT INTO GenreOrTopic VALUES(3,'Fantasy');
INSERT INTO GenreOrTopic VALUES(4,'Sustainability');
INSERT INTO GenreOrTopic VALUES(5,'Mystery');
INSERT INTO GenreOrTopic VALUES(6,'Technology');
INSERT INTO GenreOrTopic VALUES(7,'History');
INSERT INTO GenreOrTopic VALUES(8,'Business');
INSERT INTO GenreOrTopic VALUES(9,'Philosophy');
INSERT INTO GenreOrTopic VALUES(10,'Science');
CREATE TABLE ResourceGenre (
    ResourceID INT NOT NULL,
    GenreID INT NOT NULL,
    PRIMARY KEY (ResourceID, GenreID),
    FOREIGN KEY (ResourceID) REFERENCES ReadingResource(ResourceID),
    FOREIGN KEY (GenreID) REFERENCES GenreOrTopic(GenreID)
);
INSERT INTO ResourceGenre VALUES(1,1);
INSERT INTO ResourceGenre VALUES(2,8);
INSERT INTO ResourceGenre VALUES(3,3);
INSERT INTO ResourceGenre VALUES(4,4);
INSERT INTO ResourceGenre VALUES(5,5);
INSERT INTO ResourceGenre VALUES(6,6);
INSERT INTO ResourceGenre VALUES(7,7);
INSERT INTO ResourceGenre VALUES(8,8);
INSERT INTO ResourceGenre VALUES(9,9);
INSERT INTO ResourceGenre VALUES(10,10);
CREATE TABLE ReadingSession (
    SessionID INTEGER PRIMARY KEY AUTOINCREMENT,
    UserID INT NOT NULL,
    ResourceID INT NOT NULL,
    Date DATE NOT NULL,
    DurationMinutes INT NOT NULL,
    PagesRead INT,
    FOREIGN KEY (UserID) REFERENCES Users(UserID),
    FOREIGN KEY (ResourceID) REFERENCES ReadingResource(ResourceID)
);
INSERT INTO ReadingSession VALUES(1,1,1,'2025-01-01',60,30);
INSERT INTO ReadingSession VALUES(2,1,2,'2025-01-02',45,25);
INSERT INTO ReadingSession VALUES(3,1,3,'2025-01-05',50,20);
INSERT INTO ReadingSession VALUES(4,1,4,'2025-01-10',70,35);
INSERT INTO ReadingSession VALUES(5,1,5,'2025-02-01',80,40);
INSERT INTO ReadingSession VALUES(6,1,6,'2025-02-10',60,30);
INSERT INTO ReadingSession VALUES(7,1,7,'2025-03-01',75,50);
INSERT INTO ReadingSession VALUES(8,1,8,'2025-03-05',45,20);
INSERT INTO ReadingSession VALUES(9,1,9,'2025-03-10',90,60);
INSERT INTO ReadingSession VALUES(10,1,10,'2025-03-15',50,25);
INSERT INTO ReadingSession VALUES(11,1,1,'2026-03-23',46,24);
INSERT INTO ReadingSession VALUES(12,1,12,'2026-03-23',80,35);
INSERT INTO ReadingSession VALUES(13,1,9,'2026-03-23',87,60);
INSERT INTO ReadingSession VALUES(14,11,8,'2026-03-23',90,100);
INSERT INTO ReadingSession VALUES(15,4,5,'2026-03-23',34,24);
INSERT INTO ReadingSession VALUES(16,11,13,'2026-03-23',45,23);
CREATE TABLE Progress (
    ProgressID INTEGER PRIMARY KEY AUTOINCREMENT,
    ResourceID INT NOT NULL UNIQUE,
    Status VARCHAR(50) NOT NULL,
    CompletionDate DATE,
    FOREIGN KEY (ResourceID) REFERENCES ReadingResource(ResourceID)
);
INSERT INTO Progress VALUES(1,1,'Completed','2025-01-10');
INSERT INTO Progress VALUES(2,2,'Completed','2025-02-12');
INSERT INTO Progress VALUES(3,3,'In Progress',NULL);
INSERT INTO Progress VALUES(4,4,'Completed','2025-02-28');
INSERT INTO Progress VALUES(5,5,'Completed','2025-03-05');
INSERT INTO Progress VALUES(6,6,'In Progress',NULL);
INSERT INTO Progress VALUES(7,7,'Completed','2025-03-10');
INSERT INTO Progress VALUES(8,8,'Not Started',NULL);
INSERT INTO Progress VALUES(9,9,'Completed','2025-03-15');
INSERT INTO Progress VALUES(10,10,'Completed','2025-03-18');
CREATE TABLE Reflection (
    ReflectionID INTEGER PRIMARY KEY AUTOINCREMENT,
    ResourceID INT NOT NULL UNIQUE,
    Summary TEXT,
    EnjoymentRating INT,
    UsefulnessRating INT,
    DifficultyRating INT,
    Highlights TEXT,
    FOREIGN KEY (ResourceID) REFERENCES ReadingResource(ResourceID)
);
INSERT INTO Reflection VALUES(1,1,'Great habits book',5,5,2,'Small changes lead to big results');
DELETE FROM sqlite_sequence;
INSERT INTO sqlite_sequence VALUES('Users',15);
INSERT INTO sqlite_sequence VALUES('GenreOrTopic',10);
INSERT INTO sqlite_sequence VALUES('ReadingResource',13);
INSERT INTO sqlite_sequence VALUES('Progress',10);
INSERT INTO sqlite_sequence VALUES('Reflection',1);
INSERT INTO sqlite_sequence VALUES('ReadingSession',16);
COMMIT;
